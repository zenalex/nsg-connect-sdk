import 'dart:async';
import 'dart:io' show File, Platform;

import 'package:flutter/foundation.dart'
    show
        TargetPlatform,
        Uint8List,
        defaultTargetPlatform,
        kDebugMode,
        kIsWeb,
        visibleForTesting;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nsg_connect_client/nsg_connect_client.dart'
    show BotCommand, RoomBotCommands, RoomParticipant, Sticker;
import 'package:pasteboard/pasteboard.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';
// ignore: unnecessary_import
import 'package:uuid/uuid.dart';

import '../runtime/active_room.dart';
import '../i18n/generated/nsg_l10n.dart';
import '../messenger_runtime.dart';
import '../theme/highlight_surface.dart';
import '../theme/nsg_messenger_theme.dart';
import '../widgets/nsg_avatar_image.dart';
import 'attachments/attachment_drop_target.dart';
import 'attachments/attachment_picker.dart';
import '../screens/photo_edit_screen.dart' show showPhotoEditor;
import 'attachments/clipboard_image.dart';
import 'attachments/pasted_image.dart';
import 'attachments/mxc_image_provider.dart';
import 'chat_message.dart';
import 'code_paste_detector.dart';
import 'composer_album_edit.dart';
import '../stickers/sticker_picker_panel.dart' show StickerPacksLoader;
import 'insert_picker.dart';
import 'message_splitter.dart' show splitMessageBody;
import 'voice_recording_blob.dart';
import 'voice_recording_format.dart';
import '../theme/glass_ink.dart';

/// True на mobile-платформах (iOS/Android). На desktop / web Enter
/// обрабатываем через `HardwareKeyboard.addHandler` + Shortcuts, и
/// `onSubmitted` (callback от soft-keyboard Send-кнопки) не нужен —
/// больше того, на macOS он триггерится и для Shift+Enter, что
/// ломает desktop UX «Shift+Enter = newline». Detection один раз
/// при загрузке файла.
final bool _kIsMobile = !kIsWeb && (Platform.isIOS || Platform.isAndroid);

/// Нужна ли композеру СВОЯ кнопка эмодзи (issue #85).
///
/// **Почему не везде.** На телефоне и планшете эмодзи уже лежат в системной
/// экранной клавиатуре — отдельной клавишей, в одном тапе от поля ввода, с
/// поиском, «недавними» и выбором тона кожи. Наша панель — модальный лист:
/// открытие уводит фокус и убирает клавиатуру, после выбора её приходится
/// поднимать заново, а набор в ней курированный, то есть беднее системного.
/// Кнопка там была бы лишним шагом к худшему инструменту.
///
/// Telegram/WhatsApp кнопку на мобильном показывают, но у них это не лист, а
/// панель РОВНО в рост клавиатуры, которая её подменяет: фокус не теряется,
/// эмодзи ставятся подряд. Появится такая панель — сюда вернётся и мобильный;
/// копировать одну иконку без её механики смысла нет.
///
/// Платформу берём через `defaultTargetPlatform`, а не через `dart:io`: так
/// в мобильном БРАУЗЕРЕ (там системная клавиатура тоже есть) кнопки не будет,
/// а на десктопном вебе — будет (`defaultTargetPlatform` на вебе отдаёт ОС
/// хоста).
///
/// Перечисляем именно десктопы, а не «всё кроме iOS/Android»: любая
/// незнакомая нам платформа — скорее ещё одно устройство с экранной
/// клавиатурой, чем ещё один десктоп.
bool get _needsEmojiButton => switch (defaultTargetPlatform) {
  TargetPlatform.windows ||
  TargetPlatform.macOS ||
  TargetPlatform.linux => true,
  _ => false,
};

/// Ключ кнопки «эмодзи» в композере (issue #85).
///
/// Иконок в строке композера несколько и все они `IconButton`; тест должен
/// целиться в конкретную, иначе «кнопка эмодзи пропала» пройдёт незамеченной,
/// пока в строке есть хоть одна другая кнопка.
const Key kComposerEmojiButtonKey = ValueKey('composer-emoji-button');

/// Telegram-style лимит длины тела одного сообщения. Совпадает с
/// серверным `MessengerEndpoint.kMessageBodyMaxChars`. Composer
/// прокидывает в `TextField.maxLength` — counter «N/4096» под полем
/// показывает оставшийся объём, paste выше лимита truncated.
///
/// Сервер тоже валидирует и кидает `MessageBodyTooLargeException`
/// (anti-abuse + защита от malformed клиентов).
const int kMessageBodyMaxChars = 4096;

/// Со скольких частей спрашиваем подтверждение перед отправкой (issue #57).
/// До трёх включительно шлём молча: столько получается при обычной вставке.
const int kSplitConfirmThreshold = 3;

/// Ключ подложки попапа @-подсказок (issue #43).
///
/// Попап живёт в `Overlay`, а не в поддереве композера, поэтому добраться
/// до него в тесте «через родителя» нельзя — нужен якорь. Держим его
/// рядом с виджетом, чтобы регрессия «фон снова прозрачный» ловилась
/// тестом, а не глазами на скриншоте.
const Key kMentionTypeaheadPopupKey = ValueKey('mention-typeahead-popup');

/// Ключ подложки попапа подсказок slash-команд ботов (**TASK77 итер.1**).
///
/// Отдельный ключ от [kMentionTypeaheadPopupKey], хотя оверлей и механика
/// общие: тесты должны различать «открылся @-typeahead» и «открылся
/// /-typeahead» — иначе регрессия «не тот триггер» прошла бы незамеченной.
const Key kCommandTypeaheadPopupKey = ValueKey('command-typeahead-popup');

/// Bottom-bar композер для ChatScreen (TASK15 Chunk 2).
///
/// Контракт:
///   * `onSend(body, mentionedMessengerUserIds)` зовётся при нажатии
///     send-button или enter-key в TextField; field очищается **до**
///     await-а на send (UX: композер свободен для следующего сообщения
///     сразу же).
///   * `enabled = false` отключает send-button + TextField.
///     ChatScreen передаёт `false` пока [MessagesController] state
///     ≠ Ready (см. контракт sendMessage в controller doc).
///
/// **TASK19 Chunk 3**: paperclip attach button → bottom-sheet с camera/
/// gallery (image_picker). file_picker (arbitrary файлы) — Phase2.
/// `onSendAttachment(picked)` зовётся после успешного pick — host-app
/// (через MessagesController) делает upload + sendMessage. Composer
/// показывает upload-spinner пока future не resolve-ится; cancellation
/// — через убирание spinner-а после dispose.
///
/// **TASK16-A**: replies + mentions.
///   * `replyTarget` — ChatMessage, на который отвечаем; non-null
///     рендерит quote chip над TextField с close-X. Когда onSend
///     вызывается — composer резолвит chip-target в caller-side state
///     для clearing (через ChatScreen).
///   * `participants` — список из `RoomDetails.participants` (TASK13
///     30-cap). `@`-typeahead overlay фильтрует через displayName
///     prefix-match; tap по item-у вставляет `@<displayName> ` в
///     TextField + добавляет messengerUserId в `_pendingMentions`,
///     отправляется при send.
/// Место вложения — фотомозаика альбома или отдельное сообщение.
///
/// Условие совпадает с тем, по которому мозаика решает рисовать плитку
/// картинкой, а галерея — листать кадр (`collectChatImages`). Разъедутся —
/// снова получим документ в сетке фотографий.
bool belongsInAlbum(PickedAttachment p) => p.mimeType.startsWith('image/');

/// Нужен ли пачке общий `albumId`.
///
/// Считаем только картинки: раньше условие было «в пачке больше одного
/// вложения ИЛИ есть подпись», и общий id получал в том числе PDF,
/// выбранный вместе с фото, — он становился плиткой фотомозаики.
///
/// Одна картинка без подписи альбома не образует (обычное сообщение);
/// одна картинка с подписью — образует, иначе подпись потеряет привязку
/// к кадру.
bool albumNeeded(List<PickedAttachment> pending, {required bool hasText}) {
  final photos = pending.where(belongsInAlbum).length;
  return photos > 1 || (photos == 1 && hasText);
}

/// Вставить [emoji] в [value] на место каретки (issue #85).
///
/// Смайлик ставят не только в конец фразы, поэтому опорная точка — каретка, а
/// не длина текста. Выделение эмодзи ЗАМЕНЯЕТ: пользователь выделил слово и
/// ткнул в панель — он хотел вместо слова смайлик, а не смайлик рядом с ним.
///
/// **Про суррогатные пары.** Смещение каретки в Dart/Flutter считается в
/// кодовых единицах UTF-16, и `String.length` — ровно в них же. Поэтому
/// `start + emoji.length` попадает точно ЗА вставленный символ: «😀» — это 2
/// единицы, «❤️» — 2 (символ + variation selector), «😮‍💨» — 5 (ZWJ-
/// последовательность). Любой «посимвольный» счёт (`+1`, `runes.length`,
/// `characters.length`) поставил бы каретку ВНУТРЬ пары, и следующий ввод или
/// Backspace разорвал бы символ на половинки — в поле остался бы мусор.
///
/// Функция чистая и вынесена наружу намеренно: разрыв суррогатной пары не
/// виден в widget-тесте (текст «выглядит нормально»), его ловят проверкой
/// смещений.
@visibleForTesting
TextEditingValue insertEmojiAtCaret(TextEditingValue value, String emoji) {
  final text = value.text;
  final sel = value.selection;
  // Каретки может не быть вовсе (в поле ни разу не ставили курсор — selection
  // с offset -1). Тогда дописываем в конец: «вставка в никуда» иначе уехала бы
  // в нулевое смещение, то есть в начало уже набранной фразы.
  //
  // Границы подрезаем по длине текста: снимок каретки берут ДО открытия
  // панели, и если текст успел смениться (композер переключили в правку или в
  // альбом), сырые смещения дали бы RangeError вместо смайлика.
  final start = sel.isValid ? sel.start.clamp(0, text.length) : text.length;
  final end = sel.isValid ? sel.end.clamp(0, text.length) : text.length;
  return TextEditingValue(
    text: text.replaceRange(start, end, emoji),
    selection: TextSelection.collapsed(offset: start + emoji.length),
    // Незавершённая IME-композиция после подмены текста указывает в никуда —
    // держать её нельзя.
    composing: TextRange.empty,
  );
}

/// Чем закончилась попытка достать вложение из системного буфера (Ctrl+V).
///
/// **Зачем отдельный тип (issue #83).** Раньше исход был один — «ничего не
/// вышло», и композер молчал во всех случаях сразу. Из-за этого вставка
/// скриншота выглядела как «мессенджер требует комментарий к фото»: поле
/// оставалось пустым, миниатюра не появлялась, вместо «Отправить» висел
/// микрофон. Пользователь придумал себе несуществующее правило вместо того,
/// чтобы узнать правду — картинка не прикрепилась.
///
/// Но и шуметь на каждый Ctrl+V нельзя: обычная вставка ТЕКСТА идёт по тому
/// же коду. Поэтому исходов четыре:
///   * [nothing] — в буфере нечего брать (текст, пусто) → тишина;
///   * [image] — байты картинки получены (снимок экрана, «Ножницы»);
///   * [files] — в буфере были ссылки на файлы (копия из проводника);
///     вложения уже собраны, а не влезшие по размеру перечислены в
///     [oversizeNames] — их называют человеку поимённо;
///   * [failed] — брать было что, а достать не вышло → сказать человеку.
@immutable
class _ClipboardPaste {
  const _ClipboardPaste._({
    this.bytes,
    this.files = const [],
    this.failed = false,
    this.oversizeNames = const [],
  });

  const _ClipboardPaste.nothing() : this._();

  /// Картинка лежала в буфере КАК ИЗОБРАЖЕНИЕ (снимок экрана, «Ножницы»):
  /// имени у неё нет, тип придётся определять по байтам.
  const _ClipboardPaste.image(Uint8List bytes) : this._(bytes: bytes);

  /// В буфере лежали ССЫЛКИ НА ФАЙЛЫ (копирование в проводнике/Finder) —
  /// вложения уже собраны, с настоящими именами и типами.
  const _ClipboardPaste.files(
    List<PickedAttachment> files, {
    List<String> oversizeNames = const [],
  }) : this._(files: files, oversizeNames: oversizeNames);

  const _ClipboardPaste.failed() : this._(failed: true);

  final Uint8List? bytes;
  final List<PickedAttachment> files;
  final bool failed;
  final List<String> oversizeNames;
}

/// Имя файла из пути — для текста ошибки. Отдельная функция, потому что
/// разделитель зависит от платформы, а путь к нам приходит из системного
/// буфера, то есть в «родном» для ОС виде.
String _basename(String filePath) {
  final cut = filePath.lastIndexOf(RegExp(r'[\\/]'));
  return cut < 0 ? filePath : filePath.substring(cut + 1);
}

class MessageComposer extends StatefulWidget {
  const MessageComposer({
    super.key,
    required this.onSend,
    this.enabled = true,
    this.initialText,
    this.onSendAttachment,
    this.dropSink,
    this.onSendAlbum,
    this.replyTarget,
    this.onCancelReply,
    this.participants,
    this.totalParticipants,
    this.replyTargetSenderName,
    this.editTarget,
    this.onEdit,
    this.onCancelEdit,
    this.onRequestEditLast,
    this.onTyping,
    this.albumEdit,
    this.onEditAlbum,
    this.onCancelAlbumEdit,
    this.albumThumbnailRpc,
    this.albumFullSizeRpc,
    this.loadStickerPacks,
    this.onSendSticker,
    this.onManageStickers,
    this.mentionInsertRequests,
    this.botCommands,
    this.roomId,
  });

  /// **TASK16-A**: signature расширена `mentionedMessengerUserIds`.
  /// `null`/`[]` — no mentions; non-empty — server передаст по mention
  /// flow (см. server-side `MentionResolver.resolveOutgoing`).
  final Future<void> Function(
    String body, {
    List<int>? mentionedMessengerUserIds,
    String? albumId,
  })
  onSend;
  final bool enabled;

  /// **TASK57 фаза 0**: начальный текст (шаблон обращения в поддержку).
  /// Сидируется в поле ввода ОДНОКРАТНО в `initState`; далее это обычный
  /// редактируемый draft. `null`/пусто → поле стартует пустым (дефолт).
  final String? initialText;

  /// **TASK19 Chunk 3**: attachment send. Если null — paperclip скрыт
  /// (host-app не интегрировал media flow). Future должен complete
  /// после server-confirm-а; spinner крутится до тех пор. Errors
  /// внутрь composer не пробрасываются — host-app показывает snackbar
  /// на свой стороне.
  final Future<void> Function(PickedAttachment picked, {String? albumId})?
  onSendAttachment;

  /// Перетаскивание файлов в чат (просьба пользователей, 2026-08-03). Цель
  /// броска стоит вокруг ВСЕГО экрана (человек тащит файл в окно, а не
  /// целится в полоску композера), поэтому она живёт в `ChatScreen`, а
  /// композер лишь подписывается: только он знает, сколько ещё влезет в
  /// черновик и куда показать отказ. `null` — перетаскивания нет
  /// (мобильные, встраивание без цели).
  final AttachmentDropSink? dropSink;

  /// **Оптимистичный альбом**: отправить пачку картинок (+опц. подпись)
  /// одним альбомом с мгновенной мозаикой и фоновым аплоадом. В отличие
  /// от [onSendAttachment] — НЕ awaited и НЕ морозит поле: композер
  /// освобождается сразу, аплоад идёт фоном в контроллере. Если null —
  /// fallback на последовательный [onSendAttachment] (старое поведение).
  /// Голос/одиночное/вставка по-прежнему идут через [onSendAttachment].
  final void Function(
    List<PickedAttachment> images, {
    String caption,
    List<int>? mentions,
  })?
  onSendAlbum;

  /// **TASK16-A**: reply target — non-null рендерит quote chip над
  /// TextField. ChatScreen passes `MessagesController.replyTarget`
  /// через ValueListenableBuilder.
  final ChatMessage? replyTarget;

  /// **TASK16-A**: tap close-X → controller.clearReplyTarget. Если
  /// null (и replyTarget non-null), close-X скрыт (display-only).
  final VoidCallback? onCancelReply;

  /// **TASK16-A**: список участников комнаты (TASK13 30-cap). Используется
  /// `@`-typeahead для filter+select. Empty/null → typeahead disabled.
  final List<RoomParticipant>? participants;

  /// **TASK16-A**: total room members — для header «Showing 30 of N»
  /// когда `totalParticipants > participants.length`. Per Q2 sign-off.
  final int? totalParticipants;

  /// **TASK16-A**: displayName sender-а replyTarget — резолвится в
  /// ChatScreen через participants map (composer не должен делать
  /// O(N) lookup на каждый build). Fallback на matrixUserId если
  /// participant отсутствует.
  final String? replyTargetSenderName;

  /// **B12 (BACKLOG)**: ChatMessage в режиме редактирования. Non-null
  /// переключает composer в edit-mode:
  ///   * вместо reply-chip — желтый indicator «Редактирование» с
  ///     close-X (= onCancelEdit);
  ///   * tap по send-button (Icons.check вместо .send) → onEdit(...)
  ///     вместо onSend(...);
  ///   * Esc отменяет edit (и reply, если приоритет reply выше — но
  ///     edit и reply не могут быть активны одновременно);
  ///   * pre-populate `_ctl.text` происходит автоматически в
  ///     didUpdateWidget при transition `null → ChatMessage`.
  final ChatMessage? editTarget;

  /// **B12**: callback для commit-а edit-а. Если null И editTarget
  /// non-null — composer rendering edit-режим, но send-button no-op
  /// (контракт нарушен — host-app забыл прокинуть).
  final Future<void> Function(
    String matrixEventId,
    String newBody, {
    List<int>? mentionedMessengerUserIds,
  })?
  onEdit;

  /// **B12**: tap close-X в edit-indicator. Также Esc.
  final VoidCallback? onCancelEdit;

  /// **B12**: пользователь нажал ↑-arrow в **пустом** composer-е.
  /// Host-app должен через MessagesController.lastOwnSentMessage
  /// найти last own sent message и передать его обратно через
  /// `editTarget`. Если null — shortcut disabled.
  final VoidCallback? onRequestEditLast;

  /// **B9 typing indicator**: вызывается composer-ом с debounce:
  ///   * первый keystroke → `onTyping(true)`;
  ///   * renew каждые ~15с пока юзер печатает (Matrix server-side
  ///     timeout 30s, держим safety margin);
  ///   * 5 сек без новых keystrokes → `onTyping(false)`;
  ///   * успешный send → immediate `onTyping(false)`.
  ///
  /// Composer сам делает throttle/debounce — host-app просто passes
  /// callback в `controller.sendTyping`. Если null — typing-нотификации
  /// disabled (например, embedded read-only режим).
  final Future<void> Function(bool typing)? onTyping;

  /// **Редактирование альбома**: non-null переключает composer в album-edit-
  /// mode. Композер показывает существующие картинки альбома (миниатюрами
  /// из mxc), даёт удалить/добавить картинки и правит подпись; на сохранении
  /// собирает дифф и вызывает [onEditAlbum]. Взаимоисключающе с [editTarget]
  /// (host-app не активирует оба одновременно).
  final ComposerAlbumEdit? albumEdit;

  /// **Редактирование альбома**: commit диффа альбома. Если null И
  /// [albumEdit] non-null — save-кнопка no-op (host-app не прокинул).
  final Future<void> Function(ComposerAlbumEditResult result)? onEditAlbum;

  /// **Редактирование альбома**: tap close-X в album-edit-indicator. Также Esc.
  final VoidCallback? onCancelAlbumEdit;

  /// **Редактирование альбома**: RPC для рендера миниатюр существующих
  /// картинок из `mxc://` (см. [MxcImageProvider]). Обязателен при
  /// [albumEdit] != null (иначе миниатюры не отрисуются).
  final DownloadAttachmentThumbnailRpc? albumThumbnailRpc;

  /// **Редактирование альбома**: RPC для full-size (fallback у
  /// [MxcImageProvider], если thumbnail недоступен).
  final DownloadAttachmentRpc? albumFullSizeRpc;

  /// **issue #151**: откуда взять наборы стикеров. `null` — стикеры хостом не
  /// подключены, и вкладки в панели вставки нет.
  ///
  /// Картинки стикеров грузятся теми же [albumThumbnailRpc]/
  /// [albumFullSizeRpc]: это обычная загрузка по `mxc`, заводить ради стикеров
  /// вторую пару параметров с тем же телом смысла нет. Без них вкладка тоже не
  /// появится — рисовать её нечем.
  final StickerPacksLoader? loadStickerPacks;

  /// Отправить выбранный стикер. Отдельным сообщением, а не вставкой в текст:
  /// стикер это и есть сообщение.
  final Future<void> Function(Sticker sticker)? onSendSticker;

  /// Открыть управление наборами. `null` — строки «Мои стикеры» в панели не
  /// будет: переход делает хост, композер не знает про навигацию.
  final VoidCallback? onManageStickers;

  /// **TASK69 2C**: внешний источник «упоминаний из контекста». Каждое
  /// событие — участник, которого надо упомянуть: композер вставляет
  /// `@имя ` в позицию курсора и добавляет его messengerUserId в
  /// mention-flow. ChatScreen эмитит сюда на «Ответить с упоминанием»
  /// (action-sheet) и на тап по аватару собеседника. `null` → фича off.
  final Stream<RoomParticipant>? mentionInsertRequests;

  /// Комната этого композера. Нужна ровно для одного решения — чья это
  /// вставка из буфера (issue #129); `null` — хост её не сообщил, и тогда
  /// вставка принимается как раньше.
  final int? roomId;

  /// **TASK77 итер.1**: команды ботов этой комнаты (`messenger
  /// .listRoomBotCommands`) — источник данных для «/»-typeahead. `null`,
  /// пустой список или боты без команд → подсказка не появляется вообще
  /// (пустой попап хуже отсутствия попапа).
  final List<RoomBotCommands>? botCommands;

  @override
  State<MessageComposer> createState() => _MessageComposerState();
}

class _MessageComposerState extends State<MessageComposer> {
  final TextEditingController _ctl = TextEditingController();
  final FocusNode _focus = FocusNode();
  final LayerLink _typeaheadAnchor = LayerLink();
  final _hasTextVN = ValueNotifier<bool>(false);
  Timer? _typeaheadDebounce;
  bool _uploading = false;
  OverlayEntry? _typeaheadOverlay;

  /// **Issue #54 п.3**: идёт чтение картинки из системного буфера (Ctrl+V).
  /// Чтение и декод крупного скриншота заметно долгие, а до появления
  /// миниатюры в ленте не рисовалось НИЧЕГО — выглядело как зависание.
  /// Показываем ту же индикацию, что и у `_uploading` (спиннер вместо
  /// скрепки), чтобы не изобретать второй вид «идёт работа».
  bool _pasting = false;

  /// Таймер отложенного показа [_pasting]. ПОЧЕМУ отложенно: если в буфере
  /// текст (или буфер пуст), `Pasteboard.image` возвращает null почти
  /// мгновенно — мгновенный показ-скрытие спиннера дал бы мигание на
  /// каждом Ctrl+V. Индикацию зажигаем, только если чтение реально
  /// затянулось дольше [_pasteIndicatorDelay].
  Timer? _pasteIndicatorTimer;

  /// Порог «пользователь заметил задержку». 150 мс — обычная граница,
  /// ниже которой отклик воспринимается как мгновенный.
  static const Duration _pasteIndicatorDelay = Duration(milliseconds: 150);

  /// **TASK69 2C**: подписка на внешние «упоминания из контекста»
  /// ([MessageComposer.mentionInsertRequests]).
  StreamSubscription<RoomParticipant>? _mentionInsertSub;

  /// **Отложенная отправка вложений**: pick/paste складывает картинки сюда
  /// (миниатюры над полем ввода), а не отправляет сразу. Пользователь может
  /// добавить ещё и/или написать текст; всё уходит по кнопке «Отправить».
  /// Голос (long-press mic) в этот буфер НЕ попадает — он отправляется сразу.
  final List<PickedAttachment> _pending = <PickedAttachment>[];

  /// **Редактирование альбома**: оставшиеся существующие картинки альбома
  /// (изначально = `albumEdit.images`, минус помеченные на удаление). Рисуются
  /// миниатюрами из mxc ПЕРЕД `_pending`. Пусто вне album-edit-mode.
  final List<ComposerAlbumImage> _existingImages = <ComposerAlbumImage>[];

  /// **Редактирование альбома**: `matrixEventId` существующих картинок,
  /// помеченных на удаление (крестик на миниатюре). Уходит в дифф.
  final List<String> _removedExistingIds = <String>[];

  /// Мягкий потолок числа вложений в одном черновике (anti-abuse / UI).
  static const int _maxPending = 10;

  /// Web: вставка картинки из буфера (Ctrl+V). На не-web — no-op заглушка.
  final ClipboardImageListener _clipboardPaste = ClipboardImageListener();

  /// **B12**: текущий отфильтрованный список mention-typeahead. Хранится на
  /// уровне state, чтобы `_globalKeyHandler` (Tab-autocomplete) мог выбрать
  /// первый вариант — у него нет доступа к локальному `filtered` из
  /// `_showTypeahead`. Сбрасывается в `_hideTypeahead`.
  List<RoomParticipant> _typeaheadFiltered = const [];

  /// **TASK77 итер.1**: текущий отфильтрованный список команд ботов. Роль
  /// та же, что у [_typeaheadFiltered] у упоминаний (в т.ч. Tab-
  /// автодополнение из `_globalKeyHandler`). Непусто ⟺ открыт именно
  /// /-typeahead: оверлей один, режимы взаимоисключающи.
  List<_BotCommandEntry> _commandTypeaheadFiltered = const [];

  /// **TASK16-A**: накопленные mentions в текущем drafte. Каждый раз когда
  /// user выбирает item из typeahead — добавляем messengerUserId сюда.
  /// На submit — отправляем серверу. На clear/submit — обнуляем.
  /// **Note**: если user удалил `@<name>` token из текста, mention
  /// остаётся в array — server игнорирует mismatch (renders плоским
  /// если в body нет matching token). Phase2 — sync через body parse.
  final Set<int> _pendingMentions = <int>{};

  // **B-voice**: voice-recording state.
  //
  // Press-and-hold mic button → `_startRecording` (запрашивает permission +
  // создаёт tmp file + record.start). Release → `_stopRecording` (полная
  // запись + send как m.audio attachment если duration >= 1s, иначе
  // cancel со snackbar).
  //
  // `_recording` true → composer показывает overlay вместо text-field
  // (animation + mm:ss timer). На повторных rebuild-ах состояние
  // персистент через State.
  AudioRecorder? _recorder;
  bool _recording = false;
  DateTime? _recordStartedAt;
  Timer? _recordTickTimer;
  String? _recordPath;
  // #4182: `_startRecording` асинхронный (разрешение, tmp-каталог, старт
  // плагина). Палец могут отпустить раньше, чем он закончится, — в первый
  // раз это происходит всегда: системный запрос доступа к микрофону
  // уводит касание. Без флагов `_stopRecording` останавливал ещё не
  // начатую запись и освобождал рекордер, а затем старт продолжался на
  // освобождённом — и запись висела без пальца на кнопке.
  bool _recordStartInFlight = false;
  bool _recordReleasedDuringStart = false;
  // Минимальная длина записи. Press мгновенный (UX «жмётся-сразу-
  // отпустил») считается accidental tap — cancel со snackbar.
  static const Duration _kMinRecordDuration = Duration(seconds: 1);
  // #11: mention-query regex — статические, чтобы не пересоздавать (компилить)
  // на КАЖДЫЙ keystroke в _currentMentionQuery (давало лаг на длинном тексте
  // при быстром вводе).
  static final RegExp _kWhitespaceRe = RegExp(r'\s');
  static final RegExp _kMentionQueryRe = RegExp(
    r'^[\p{L}\p{N}_.\-]+$',
    unicode: true,
  );

  @override
  void initState() {
    super.initState();
    // **TASK57**: сидируем draft-шаблоном однократно. Notifier выставляем
    // напрямую (НЕ через _syncHasText — тот дёрнул бы typing-нотификацию до
    // ввода пользователя).
    final seed = widget.initialText;
    if (seed != null && seed.isNotEmpty) {
      // Курсор ставим явно: голое `text = …` оставляет селекцию невалидной
      // (`offset: -1`), и поле в этом состоянии ведёт себя непредсказуемо —
      // например, Backspace до первого клика сносит не символ, а больше.
      _ctl.value = TextEditingValue(
        text: seed,
        selection: TextSelection.collapsed(offset: seed.length),
      );
      _hasTextVN.value = true;
    }
    // **Редактирование альбома**: если композер смонтирован сразу в album-
    // edit-mode (без транзиции null→value через didUpdateWidget) — сидируем
    // существующие картинки + подпись здесь же.
    final album = widget.albumEdit;
    if (album != null) {
      _existingImages.addAll(album.images);
      if (album.captionBody.isNotEmpty) {
        _ctl.value = TextEditingValue(
          text: album.captionBody,
          selection: TextSelection.collapsed(offset: album.captionBody.length),
        );
        _hasTextVN.value = true;
      }
    }
    _ctl.addListener(_syncHasText);
    _ctl.addListener(_syncTypeahead);
    _focus.addListener(_syncTypeahead);
    _focus.addListener(_resetHeldModifiers);
    // Global hardware-keyboard handler — единственный надёжный способ
    // перехватить Enter ДО того как EditableText вставит \n. Shortcuts
    // widget (выше по дереву) и FocusNode.onKeyEvent оба проигрывают
    // встроенным Shortcuts-ам EditableText-а, который находится ближе
    // к primaryFocus. См. doc у `_globalKeyHandler`.
    HardwareKeyboard.instance.addHandler(_globalKeyHandler);
    // Web: paste картинки из буфера прямо в чат (на mobile/desktop no-op).
    _clipboardPaste.start(_onPastedImage);
    widget.dropSink?.onFiles = _onDroppedFiles;
    // **TASK69 2C**: слушаем «упоминания из контекста» от ChatScreen.
    _mentionInsertSub = widget.mentionInsertRequests?.listen(
      _insertContextMention,
    );
  }

  @override
  void didUpdateWidget(covariant MessageComposer oldWidget) {
    super.didUpdateWidget(oldWidget);

    // **TASK69 2C**: источник упоминаний мог смениться (host пересоздал
    // Stream) — переподписываемся.
    if (!identical(
      widget.mentionInsertRequests,
      oldWidget.mentionInsertRequests,
    )) {
      _mentionInsertSub?.cancel();
      _mentionInsertSub = widget.mentionInsertRequests?.listen(
        _insertContextMention,
      );
    }

    // **Редактирование альбома**: transition в album-edit-mode.
    final newAlbum = widget.albumEdit;
    final oldAlbum = oldWidget.albumEdit;
    if (newAlbum != null && newAlbum.albumId != oldAlbum?.albumId) {
      // Entering album-edit OR switching to another album — загружаем
      // существующие картинки, чистим накопленные удаления/черновик,
      // префилим подпись, фокус.
      _existingImages
        ..clear()
        ..addAll(newAlbum.images);
      _removedExistingIds.clear();
      setState(() => _pending.clear());
      _ctl.text = newAlbum.captionBody;
      _ctl.selection = TextSelection.collapsed(offset: _ctl.text.length);
      _hasTextVN.value = _ctl.text.trim().isNotEmpty;
      if (!_focus.hasFocus) {
        _focus.requestFocus();
      }
    } else if (oldAlbum != null && newAlbum == null) {
      // Exiting album-edit — очистка (double-clear безопасен, save тоже
      // чистит).
      _existingImages.clear();
      _removedExistingIds.clear();
      setState(() => _pending.clear());
      _ctl.clear();
      _hasTextVN.value = false;
    }

    // **B12**: transition в edit-mode — pre-populate body и focus поля.
    final newTarget = widget.editTarget;
    final oldTarget = oldWidget.editTarget;
    if (newTarget != null &&
        newTarget.matrixEventId != oldTarget?.matrixEventId) {
      // Entering edit-mode OR switching to different message.
      _ctl.text = newTarget.body;
      _ctl.selection = TextSelection.collapsed(offset: _ctl.text.length);
      // Mentions переносим из target — иначе при send-back edit потеряет
      // существующие @mentions.
      _pendingMentions
        ..clear()
        ..addAll(newTarget.mentionedMessengerUserIds ?? const <int>[]);
      if (!_focus.hasFocus) {
        _focus.requestFocus();
      }
    } else if (oldTarget != null && newTarget == null) {
      // Exiting edit-mode — очищаем поле (если не вышли через успешный
      // commit, который тоже очищает; double-clear безопасен).
      _ctl.clear();
      _pendingMentions.clear();
    }

    // **Issue #21**: вход в reply-режим — сразу фокус в поле ввода, чтобы
    // пользователь печатал ответ без дополнительного тапа (в т.ч. на
    // desktop). Раньше фокус ставился только для album-edit/edit (блоки
    // выше) и для «Ответить с упоминанием» (_insertContextMention), а
    // обычное «Ответить» лишь выставляло replyTarget — фокус не запрашивался.
    // Album-edit/edit/reply взаимоисключающи, поэтому блоки не конфликтуют;
    // повторный requestFocus защищён проверкой hasFocus (идемпотентно с
    // mention-путём).
    final newReply = widget.replyTarget;
    final oldReply = oldWidget.replyTarget;
    // Идентичность цели — matrixEventId (sent) / clientTxnId (optimistic);
    // по инварианту ChatMessage хотя бы один заполнен.
    final newReplyId = newReply?.matrixEventId ?? newReply?.clientTxnId;
    final oldReplyId = oldReply?.matrixEventId ?? oldReply?.clientTxnId;
    if (newReply != null && newReplyId != oldReplyId) {
      if (!_focus.hasFocus) _focus.requestFocus();
    }
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_globalKeyHandler);
    _mentionInsertSub?.cancel();
    _clipboardPaste.stop();
    // Снимаем подписку ТОЛЬКО если она всё ещё наша: композер пересоздаётся
    // при перестройке ленты, и новый успевает подписаться раньше, чем старый
    // размонтируется. Слепое обнуление убило бы живую подписку — и
    // перетаскивание переставало бы работать после любой перерисовки.
    // Сравниваем через `==`, а не `identical`: Dart гарантирует равенство
    // tear-off одного и того же метода одного объекта, но НЕ их
    // идентичность. С `identical` условие не выполнялось никогда, и
    // подписка не снималась вовсе.
    if (widget.dropSink?.onFiles == _onDroppedFiles) {
      widget.dropSink?.onFiles = null;
    }
    // Issue #54 п.3: отложенный показ индикации вставки мог не успеть
    // сработать — иначе setState после dispose.
    _pasteIndicatorTimer?.cancel();
    _pasteIndicatorTimer = null;
    // B-voice: abort любую активную запись (без upload) + cleanup.
    _recordTickTimer?.cancel();
    _recordTickTimer = null;
    final rec = _recorder;
    if (rec != null) {
      // Best-effort: stop + dispose. Ignore errors на shutdown path.
      if (kIsWeb) {
        unawaited(
          rec
              .stop()
              .then((url) {
                if (url != null) releaseVoiceRecordingBlob(url);
              })
              .catchError((_) {})
              .whenComplete(() => rec.dispose()),
        );
      } else {
        unawaited(
          rec.stop().catchError((_) => null).whenComplete(() => rec.dispose()),
        );
      }
      _recorder = null;
    }
    final path = _recordPath;
    if (path != null) {
      _discardVoiceRecording(path);
      _recordPath = null;
    }
    _typingIdleTimer?.cancel();
    _typingIdleTimer = null;
    // Best-effort fire typing=false на закрытии composer-а — peer
    // увидит «перестал печатать» сразу, не ждёт 30s Matrix timeout.
    // Если onTyping null — no-op.
    if (_typingActive) {
      _typingActive = false;
      final cb = widget.onTyping;
      if (cb != null) unawaited(cb(false));
    }
    _typeaheadDebounce?.cancel();
    _typeaheadOverlay?.remove();
    _typeaheadOverlay = null;
    _ctl.removeListener(_syncHasText);
    _ctl.removeListener(_syncTypeahead);
    _focus.removeListener(_syncTypeahead);
    _ctl.dispose();
    _focus.dispose();
    _hasTextVN.dispose();
    super.dispose();
  }

  void _syncHasText() {
    final has = _ctl.text.trim().isNotEmpty;
    if (has != _hasTextVN.value) _hasTextVN.value = has;
    _maybeTriggerTyping(has);
  }

  // **B9 typing debounce**.
  //
  // Strategy (Telegram/Slack-style):
  //   * При first keystroke (`hasText` стал true ИЛИ просто новый
  //     keystroke в уже-непустом поле) → ensure typing=true sent
  //     не чаще раза в `_typingRenewInterval`.
  //   * Через `_typingIdleTimeout` после последнего keystroke без
  //     активности → typing=false.
  //   * После send (`_submit`) → typing=false мгновенно.
  //   * При editTarget = null (выход из edit-mode) → typing=false.
  //   * Composer disposed → cancel timers, last typing=false fire-and-
  //     forget.
  static const Duration _typingRenewInterval = Duration(seconds: 15);
  static const Duration _typingIdleTimeout = Duration(seconds: 5);

  Timer? _typingIdleTimer;
  DateTime? _lastTypingTrueAt;
  bool _typingActive = false;

  void _maybeTriggerTyping(bool hasText) {
    final cb = widget.onTyping;
    if (cb == null) {
      if (kDebugMode) {
        debugPrint(
          // Штатный случай — комната «Избранное» (ChatScreen намеренно не
          // передаёт onTyping: показывать «печатает…» самому себе некому).
          // Прежняя формулировка «host-app не прокинул» обвиняла хост и
          // читалась как дефект интеграции — мак-агент так и завёл её в
          // отчёт как баг (2026-07-22).
          '[MessageComposer] _maybeTriggerTyping(hasText=$hasText) '
          '→ onTyping не задан (комната без индикатора «печатает», '
          'напр. «Избранное») — пропускаем',
        );
      }
      return;
    }
    if (hasText) {
      // First keystroke OR renew если прошло >= renew interval.
      final now = DateTime.now();
      final shouldRenew =
          !_typingActive ||
          _lastTypingTrueAt == null ||
          now.difference(_lastTypingTrueAt!) >= _typingRenewInterval;
      if (shouldRenew) {
        final wasActive = _typingActive;
        _typingActive = true;
        _lastTypingTrueAt = now;
        // Fire-and-forget — каждая typing call best-effort на сервере.
        if (kDebugMode) {
          debugPrint(
            '[MessageComposer] typing=true '
            '(wasActive=$wasActive renew=true)',
          );
        }
        unawaited(cb(true));
      }
      // Restart idle timer.
      _typingIdleTimer?.cancel();
      _typingIdleTimer = Timer(_typingIdleTimeout, () {
        if (!mounted) return;
        _stopTyping();
      });
    } else {
      // Поле очищено — стопаем typing immediately.
      _stopTyping();
    }
  }

  void _stopTyping() {
    _typingIdleTimer?.cancel();
    _typingIdleTimer = null;
    if (!_typingActive) return;
    _typingActive = false;
    _lastTypingTrueAt = null;
    final cb = widget.onTyping;
    if (cb != null) unawaited(cb(false));
  }

  /// Извлекает текущий `@<query>` token immediately перед caret-ом.
  /// Returns query (без `@`) ИЛИ `null` если caret не в mention-context-е.
  String? _currentMentionQuery() {
    final selection = _ctl.selection;
    if (!selection.isValid || !selection.isCollapsed) return null;
    final caret = selection.start;
    if (caret <= 0) return null;
    final text = _ctl.text;
    // #11: ищем последний `@` ДО каретки без копии всего префикса —
    // substring(0, caret) был O(n) на каждый символ и тормозил длинный текст.
    // lastIndexOf с offset ищет от каретки назад (эквивалент поиска в
    // upToCaret, но без аллокации). Между `@` и caret — query (только
    // letters/digits/_-., без whitespace).
    final atIdx = text.lastIndexOf('@', caret - 1);
    if (atIdx < 0) return null;
    final query = text.substring(atIdx + 1, caret);
    if (_kWhitespaceRe.hasMatch(query)) return null;
    if (query.contains('@')) return null;
    // Permitted chars only — иначе exit (пользователь typed `@` в email
    // и пошло по тексту дальше, e.g. `foo@bar.com`). Unicode property
    // classes для non-ASCII displaynames (cyrillic + other scripts).
    if (query.isNotEmpty && !_kMentionQueryRe.hasMatch(query)) {
      return null;
    }
    // Boundary: `@` должен быть либо в начале, либо после whitespace —
    // защита от false-trigger в email.
    if (atIdx > 0) {
      final before = text[atIdx - 1];
      if (!_kWhitespaceRe.hasMatch(before)) return null;
    }
    return query;
  }

  /// **TASK77 итер.1**: текущий `/<query>` — префикс команды перед кареткой,
  /// либо `null`, если каретка не в command-контексте.
  ///
  /// Триггер намеренно узкий: «/» ТОЛЬКО в самом начале ввода и каретка
  /// внутри первого слова. Команда — это первое слово сообщения, а «/»
  /// в середине текста встречается в обычной переписке постоянно («а/б»,
  /// «км/ч», ссылки) — оверлей там мешал бы писать.
  String? _currentSlashQuery() {
    final selection = _ctl.selection;
    if (!selection.isValid || !selection.isCollapsed) return null;
    final caret = selection.start;
    if (caret < 1) return null; // каретка перед «/» — подсказывать нечего.
    final text = _ctl.text;
    if (!text.startsWith('/')) return null;
    final query = text.substring(1, caret);
    // Пробел означает, что первое слово уже дописано и пошли аргументы —
    // подсказка команды больше не нужна.
    if (_kWhitespaceRe.hasMatch(query)) return null;
    return query;
  }

  /// Команды всех ботов комнаты, отфильтрованные по префиксу [query]
  /// (регистронезависимо). Именно префикс, а не подстрока как у
  /// упоминаний: команду набирают с начала, и «lo» не должно вытаскивать
  /// `/reload`.
  List<_BotCommandEntry> _filterCommands(String query) {
    final source = widget.botCommands;
    if (source == null || source.isEmpty) return const [];
    final ql = query.toLowerCase();
    final result = <_BotCommandEntry>[];
    for (final bot in source) {
      for (final command in bot.commands) {
        if (ql.isEmpty || command.command.toLowerCase().startsWith(ql)) {
          result.add(_BotCommandEntry(botName: bot.botName, command: command));
        }
      }
    }
    return result;
  }

  void _syncTypeahead() {
    _typeaheadDebounce?.cancel();
    _typeaheadDebounce = Timer(const Duration(milliseconds: 100), () {
      if (!_focus.hasFocus) {
        _hideTypeahead();
        return;
      }
      // Приоритет у упоминаний: их триггер (`@`) и command-триггер (`/`
      // в начале) взаимоисключающи по тексту, порядок здесь — защита от
      // экзотики вроде «/@».
      final mentionQuery = _currentMentionQuery();
      final participants = widget.participants;
      if (mentionQuery != null &&
          participants != null &&
          participants.isNotEmpty) {
        _showTypeahead(mentionQuery, participants);
        return;
      }
      // **TASK77 итер.1**: «/» в начале ввода → команды ботов комнаты.
      // Ни одного совпадения (в комнате нет ботов, они не объявили команд
      // или префикс не подходит) → оверлея нет: молча, без пустого попапа.
      final slashQuery = _currentSlashQuery();
      if (slashQuery != null) {
        final commands = _filterCommands(slashQuery);
        if (commands.isNotEmpty) {
          _showCommandTypeahead(commands);
          return;
        }
      }
      _hideTypeahead();
    });
  }

  /// Общая обёртка оверлея-подсказки: позиционирование над композером
  /// ([_typeaheadAnchor]), непрозрачная карточка, ограничение высоты.
  /// Вынесена, чтобы @-подсказки (TASK16-A) и /-подсказки (TASK77) жили в
  /// ОДНОМ оверлее с одинаковым поведением — второй механизм здесь был бы
  /// вторым набором граблей (фокус, прозрачный фон, скрытие).
  void _insertTypeaheadOverlay({required Key key, required Widget child}) {
    _typeaheadOverlay?.remove();
    _typeaheadOverlay = OverlayEntry(
      builder: (ctx) => Positioned(
        left: 0,
        right: 0,
        child: CompositedTransformFollower(
          link: _typeaheadAnchor,
          showWhenUnlinked: false,
          targetAnchor: Alignment.topLeft,
          followerAnchor: Alignment.bottomLeft,
          // **issue #43**: фон задаём ЯВНО. Без `color` Material берёт
          // `colorScheme.surface`, а в Glass-темах он прозрачный — попап
          // всплывал над лентой, и сквозь список подсказок читались
          // сообщения. Скругление + тень довершают отрыв от фона: попап
          // должен выглядеть как всплывшая карточка, а не как текст,
          // напечатанный поверх чата.
          child: Material(
            key: key,
            color: context.glass.overlaySurface,
            elevation: 8,
            borderRadius: const BorderRadius.all(Radius.circular(12)),
            clipBehavior: Clip.antiAlias,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 240),
              child: child,
            ),
          ),
        ),
      ),
    );
    Overlay.of(context).insert(_typeaheadOverlay!);
  }

  /// **TASK77 итер.1**: показать список команд ботов.
  void _showCommandTypeahead(List<_BotCommandEntry> commands) {
    _commandTypeaheadFiltered = commands;
    _typeaheadFiltered = const [];
    _insertTypeaheadOverlay(
      key: kCommandTypeaheadPopupKey,
      child: _CommandTypeaheadList(entries: commands, onPick: _onPickCommand),
    );
  }

  void _showTypeahead(String query, List<RoomParticipant> participants) {
    final ql = query.toLowerCase();
    final filtered = participants.where((p) {
      final dn = (p.displayName ?? '').toLowerCase();
      final lp = _matrixLocalpart(p.matrixUserId)?.toLowerCase() ?? '';
      // **TASK69 2A**: фильтруем и по публичному @username — раз мы его
      // показываем, набор `@handle` должен находить участника.
      final un = (p.username ?? '').toLowerCase();
      return ql.isEmpty ||
          dn.contains(ql) ||
          lp.contains(ql) ||
          un.contains(ql);
    }).toList();
    _typeaheadFiltered = filtered;
    _commandTypeaheadFiltered = const [];

    _insertTypeaheadOverlay(
      key: kMentionTypeaheadPopupKey,
      child: _TypeaheadList(
        filtered: filtered,
        totalShown: participants.length,
        totalAll: widget.totalParticipants ?? participants.length,
        onPick: _onPickMention,
      ),
    );
  }

  void _hideTypeahead() {
    _typeaheadOverlay?.remove();
    _typeaheadOverlay = null;
    _typeaheadFiltered = const [];
    _commandTypeaheadFiltered = const [];
  }

  /// **TASK77 итер.1**: выбор команды = ПОДСТАНОВКА `/команда ` в поле, а
  /// НЕ отправка. У команд бывают аргументы (`/deploy prod`), и решение
  /// «отправлять» остаётся за пользователем — кнопкой, как обычно.
  ///
  /// Уже набранные аргументы (текст после первого слова) сохраняются:
  /// подсказка правит только саму команду. Каретка — сразу после пробела,
  /// то есть в позиции первого аргумента.
  void _onPickCommand(_BotCommandEntry entry) {
    final text = _ctl.text;
    // Первое слово — сама команда, его и заменяем; остальное (аргументы)
    // оставляем как есть.
    final breakMatch = _kWhitespaceRe.firstMatch(text);
    final rest = breakMatch == null
        ? ''
        : text.substring(breakMatch.start).trimLeft();
    final replacement = '/${entry.command.command} ';
    _ctl.value = TextEditingValue(
      text: '$replacement$rest',
      selection: TextSelection.collapsed(offset: replacement.length),
    );
    _hideTypeahead();
    // Тот же возврат фокуса, что и после выбора упоминания (на web тап по
    // оверлею мог его кратко увести).
    if (!_focus.hasFocus) _focus.requestFocus();
  }

  void _onPickMention(RoomParticipant p) {
    final selection = _ctl.selection;
    if (!selection.isValid || !selection.isCollapsed) return;
    final caret = selection.start;
    final upToCaret = _ctl.text.substring(0, caret);
    final atIdx = upToCaret.lastIndexOf('@');
    if (atIdx < 0) return;
    final after = _ctl.text.substring(caret);
    final dn =
        p.displayName ?? _matrixLocalpart(p.matrixUserId) ?? p.matrixUserId;
    // Replace `@<query>` на `@<displayName> ` (trailing space — UX).
    final replaced = '${_ctl.text.substring(0, atIdx)}@$dn $after';
    final newCaret = atIdx + dn.length + 2; // `@` + displayName + space
    _ctl.value = TextEditingValue(
      text: replaced,
      selection: TextSelection.collapsed(offset: newCaret),
    );
    _pendingMentions.add(p.messengerUserId);
    _hideTypeahead();
    // Вернуть фокус в поле — пользователь продолжает ввод сразу после выбора
    // упоминания (на web тап по оверлею мог его кратко увести).
    if (!_focus.hasFocus) _focus.requestFocus();
  }

  /// **TASK69 2C**: вставить упоминание участника «из контекста» (не через
  /// набор `@`): по «Ответить с упоминанием» или тапу по аватару. В отличие
  /// от [_onPickMention] здесь НЕТ `@<query>`-токена для замены — вставляем
  /// `@имя ` в позицию курсора (или в конец), добавляя ведущий пробел, если
  /// перед курсором уже есть непробельный символ.
  void _insertContextMention(RoomParticipant p) {
    if (!mounted) return;
    final name =
        p.displayName ?? _matrixLocalpart(p.matrixUserId) ?? p.matrixUserId;
    final text = _ctl.text;
    final sel = _ctl.selection;
    final caret = (sel.isValid && sel.isCollapsed) ? sel.start : text.length;
    final before = text.substring(0, caret);
    final after = text.substring(caret);
    // Ведущий пробел — только если слева есть непробельный символ.
    final needsLeadingSpace = before.isNotEmpty && !before.endsWith(' ');
    final insert = '${needsLeadingSpace ? ' ' : ''}@$name ';
    final newText = '$before$insert$after';
    final newCaret = caret + insert.length;
    _ctl.value = TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: newCaret),
    );
    _pendingMentions.add(p.messengerUserId);
    _hasTextVN.value = newText.trim().isNotEmpty;
    if (!_focus.hasFocus) _focus.requestFocus();
  }

  /// **issue #151**: есть ли чем показать вкладку стикеров. Нужны и наборы,
  /// и отправка, и загрузка картинок — без любого из трёх вкладка была бы
  /// пустой или мёртвой.
  bool get _hasStickers =>
      widget.loadStickerPacks != null &&
      widget.onSendSticker != null &&
      widget.albumThumbnailRpc != null &&
      widget.albumFullSizeRpc != null;

  /// **Issue #85**: открыть панель эмодзи и вставить выбранный в текст.
  ///
  /// Каретку снимаем ДО открытия панели: модальный лист забирает фокус у поля,
  /// а `onTapOutside` композера на тап по кнопке ещё и делает `unfocus()`.
  /// Читать `_ctl.selection` после закрытия листа поздно — смайлик уехал бы в
  /// конец текста, ровно мимо задачи «поставить в середину фразы».
  Future<void> _pickInsertion() async {
    if (!widget.enabled || _uploading) return;
    final caret = _ctl.selection;
    final picked = await showComposerInsertPicker(
      context,
      // На мобильном кнопки эмодзи нет вовсе (её роль играет системная
      // клавиатура) — там панель открывается только ради стикеров.
      withEmoji: _needsEmojiButton,
      loadStickerPacks: _hasStickers ? widget.loadStickerPacks : null,
      thumbnailRpc: widget.albumThumbnailRpc,
      fullSizeRpc: widget.albumFullSizeRpc,
      withManage: widget.onManageStickers != null,
    );
    if (!mounted || picked == null) return;
    if (picked is ManageStickersRequested) {
      widget.onManageStickers?.call();
      return;
    }
    if (picked is StickerInsertion) {
      // Стикер уходит сразу: это законченное сообщение, вставлять его
      // некуда. Ошибку показывает хост — как и у остальных отправок.
      await widget.onSendSticker?.call(picked.sticker);
      return;
    }
    final emoji = (picked as EmojiInsertion).emoji;
    // Берём АКТУАЛЬНЫЙ текст со снятой кареткой (а не снимок целиком): если
    // текст всё же успел смениться, подрезка границ в [insertEmojiAtCaret]
    // спасёт от исключения, а вот откат текста снимком — потеря набранного.
    _ctl.value = insertEmojiAtCaret(
      _ctl.value.copyWith(selection: caret),
      emoji,
    );
    // Фокус возвращаем: человек продолжает писать с того же места, а не ищет
    // курсор тапом по полю.
    if (!_focus.hasFocus) _focus.requestFocus();
  }

  /// Модификаторы, нажатие которых мы ВИДЕЛИ, пока поле в фокусе.
  ///
  /// **issue #72 (Windows: Enter не отправляет, Backspace стирает строку).**
  /// Воспроизведено на живом Windows: если уйти из окна с зажатым
  /// модификатором (Alt+Tab, Ctrl+C в другое приложение, Win+L), key-up
  /// достаётся уже другому окну, и `HardwareKeyboard` остаётся уверен,
  /// что клавиша нажата. В журнале стенда это выглядит так:
  ///
  /// ```
  /// --- вернулись, физически CTRL отпущен: True ---
  /// DOWN Backspace  mods=CTRL+ALT      ← Flutter: «удалить слово»
  /// DOWN Enter      mods=ALT           ← наш гард !isAlt не проходит
  /// ```
  ///
  /// Отсюда оба симптома разом: Enter не отправляет (условие ниже требует
  /// чистых модификаторов, а они «грязные»), Backspace сносит слово целиком
  /// (это уже штатный ярлык Flutter для Ctrl+Backspace). Синтетический
  /// key-up фреймворк присылает — но СЛЕДОМ, когда клавиша уже отработала.
  ///
  /// Поэтому состояние модификаторов ведём сами и только по тому, что
  /// видели при фокусе: протухнуть ему неоткуда. Цена — пользователь,
  /// зажавший Shift ДО клика в поле, первым Enter-ом отправит сообщение
  /// вместо переноса строки; следующий Shift+Enter уже отработает как надо.
  final Set<LogicalKeyboardKey> _heldModifiers = <LogicalKeyboardKey>{};

  /// Фреймворк уверен в модификаторе, которого мы не видели.
  bool get _modifiersAreStale {
    final k = HardwareKeyboard.instance;
    return (k.isControlPressed && !_held(LogicalKeyboardKey.control)) ||
        (k.isAltPressed && !_held(LogicalKeyboardKey.alt)) ||
        (k.isMetaPressed && !_held(LogicalKeyboardKey.meta));
  }

  bool _held(LogicalKeyboardKey synonym) =>
      _heldModifiers.any((k) => k.synonyms.contains(synonym) || k == synonym);

  /// Смена фокуса — единственный момент, когда состояние могло уехать
  /// (key-up ушёл в чужое окно). Забываем всё и набираем заново.
  void _resetHeldModifiers() => _heldModifiers.clear();

  void _trackModifier(KeyEvent event) {
    final key = event.logicalKey;
    if (key.synonyms.isEmpty) return; // не модификатор
    if (event is KeyDownEvent) {
      _heldModifiers.add(key);
    } else if (event is KeyUpEvent) {
      _heldModifiers.remove(key);
    }
  }

  /// **Desktop hardware-keyboard shortcuts**.
  ///
  /// Зачем глобальный handler через `HardwareKeyboard.addHandler`, а не
  /// `Shortcuts` widget / `Focus(onKeyEvent:)`:
  ///
  /// * `Shortcuts` ищет совпадения от primaryFocus вверх; у EditableText
  ///   внутри TextField есть **свой** Shortcuts widget которое ближе к
  ///   primaryFocus и срабатывает первым (мапит Enter в `InsertNewline`
  ///   intent для multi-line поля).
  /// * `Focus.onKeyEvent` / `FocusNode.onKeyEvent` точно так же
  ///   проигрывают встроенному dispatch-у EditableText-а.
  /// * `HardwareKeyboard.addHandler` — глобальный callback, который
  ///   Flutter вызывает ПЕРЕД любой widget-tree dispatch. Возврат `true`
  ///   останавливает event-propagation. Это единственный способ
  ///   гарантированно перехватить Enter до того как EditableText
  ///   вставит `\n`.
  ///
  /// Filter:
  /// * Срабатываем только если composer focused (`_focus.hasFocus`),
  ///   иначе пропускаем event дальше (другой TextField на экране должен
  ///   работать как обычно).
  /// * Только `KeyDownEvent` (не Up/Repeat — submit на repeat бы спамил).
  ///
  /// Bindings:
  /// * Enter / NumpadEnter (без Shift/Ctrl/Cmd/Alt) → submit.
  /// * Shift+Enter / Ctrl+Enter и т.п. → пропускаем (вернёт false),
  ///   EditableText сам вставит `\n`.
  /// * Esc + replyTarget → cancel reply.
  bool _globalKeyHandler(KeyEvent event) {
    if (!_focus.hasFocus) {
      // Пока поля нет в фокусе, чужие нажатия нас не касаются — но и
      // помнить их нельзя (см. `_heldModifiers`).
      return false;
    }
    _trackModifier(event);
    if (event is! KeyDownEvent) return false;
    final isShift = _held(LogicalKeyboardKey.shift);
    final isCtrl = _held(LogicalKeyboardKey.control);
    final isMeta = _held(LogicalKeyboardKey.meta);
    final isAlt = _held(LogicalKeyboardKey.alt);
    final key = event.logicalKey;

    // **B12 Tab-autocomplete**: при открытом typeahead Tab выбирает первый
    // отфильтрованный вариант (без перемещения фокуса). Закрытый typeahead
    // — Tab работает как обычная focus-навигация (пропускаем).
    // **TASK77 итер.1**: то же и для команд — один оверлей, одна привычка.
    if (key == LogicalKeyboardKey.tab &&
        !isShift &&
        !isCtrl &&
        !isMeta &&
        !isAlt &&
        _typeaheadOverlay != null) {
      if (_typeaheadFiltered.isNotEmpty) {
        _onPickMention(_typeaheadFiltered.first);
        return true; // intercept — НЕ дать Tab увести фокус
      }
      if (_commandTypeaheadFiltered.isNotEmpty) {
        _onPickCommand(_commandTypeaheadFiltered.first);
        return true;
      }
    }

    // **B12 markdown-wrapping**: Ctrl/Cmd+B → `**bold**`, Ctrl/Cmd+I →
    // `_italic_` вокруг выделения (пустое выделение → вставка пары маркеров
    // с кареткой между). Совместимо с server markdown→HTML (B19 phase2) и
    // SDK inline-render (`parseMarkdownToSpans`).
    if ((isCtrl || isMeta) && !isAlt) {
      if (key == LogicalKeyboardKey.keyB) {
        _wrapSelection('**');
        return true;
      }
      if (key == LogicalKeyboardKey.keyI) {
        _wrapSelection('_');
        return true;
      }
      // **issue #70**: Ctrl/Cmd+Shift+C — код. С Shift, потому что без
      // него это копирование.
      if (key == LogicalKeyboardKey.keyC && isShift) {
        _wrapSelectionAsCode();
        return true;
      }
      // **Desktop paste картинки (2026-07-13)**: Ctrl/Cmd+V — если в
      // системном буфере картинка (скриншот/копия из проводника), кладём
      // её во вложения. НЕ перехватываем событие (return false ниже):
      // текстовую вставку делает сам EditableText — когда в буфере
      // картинка, текст-вставка обычно no-op, конфликтов нет. Web
      // покрыт отдельным listener-ом (`ClipboardImageListener`).
      if (key == LogicalKeyboardKey.keyV && !isShift) {
        unawaited(_tryPasteFromClipboardDesktop());
        // **issue #70**: вставили код — оформляем блоком. Событие НЕ
        // перехватываем: вставку делает сам TextField, а мы разбираемся
        // уже с результатом (решение «код или нет» требует чтения буфера,
        // то есть асинхронное, — синхронно его тут не принять).
        unawaited(_maybeFormatPastedCode());
      }
    }

    final isEnter =
        key == LogicalKeyboardKey.enter ||
        key == LogicalKeyboardKey.numpadEnter;
    // **Enter = отправка — только на DESKTOP** (issue #27). На мобильном
    // Enter обязан давать ПЕРЕВОД СТРОКИ: многострочное сообщение иначе не
    // набрать (поле `maxLines: 5`, но вставить \n было нечем). Отправка там
    // — кнопкой (`Icons.send` рядом с полем), как в Telegram/WhatsApp.
    // Гард нужен именно здесь: часть Android-IME шлёт hardware-Enter, и без
    // него этот handler съедал бы \n даже при `TextInputAction.newline`.
    if (isEnter && !_kIsMobile && !isShift && !isCtrl && !isMeta && !isAlt) {
      // Submit нужно отложить на следующий frame — текущий handler
      // выполняется в Flutter's keyboard-pipeline microtask, и
      // setState/text-controller операции в нём могут конфликтовать
      // с in-flight key dispatch.
      //
      // **issue #179**: текст снимаем ЗДЕСЬ, синхронно с нажатием, и его же
      // потом отправляем. Пока `_submit` читал поле сам, между Enter-ом и
      // отложенным вызовом успевал прилететь следующий символ — он уходил
      // в ЧУЖОЕ сообщение и пропадал из своего. На проде это видно
      // дословно: набранное «фф ыы вв аа пп рр» ушло как «ффы», «ыв»,
      // «ва», «ап», «пр» — граница каждого сообщения сдвинута на символ.
      final raw = _ctl.text;
      if (raw.trim().isNotEmpty && widget.enabled && !_uploading) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _submit(rawAtKeyDown: raw);
        });
      }
      return true; // intercept — НЕ дать TextField вставить \n
    }

    if (key == LogicalKeyboardKey.escape) {
      // Album-edit имеет приоритет (тоже edit-режим). Затем edit-mode,
      // затем reply (все взаимоисключающи, но защищаемся порядком).
      if (widget.albumEdit != null && widget.onCancelAlbumEdit != null) {
        widget.onCancelAlbumEdit!();
        return true;
      }
      if (widget.editTarget != null && widget.onCancelEdit != null) {
        widget.onCancelEdit!();
        return true;
      }
      if (widget.replyTarget != null && widget.onCancelReply != null) {
        widget.onCancelReply!();
        return true;
      }
    }

    // **B12 ↑-arrow**: в пустом composer-е перебрасывает в edit-mode
    // для last own sent message. Если поле не пустое — пропускаем
    // (юзер навигирует курсор по строкам multi-line ввода).
    if (key == LogicalKeyboardKey.arrowUp &&
        !isShift &&
        !isCtrl &&
        !isMeta &&
        !isAlt &&
        _ctl.text.isEmpty &&
        widget.editTarget == null &&
        widget.onRequestEditLast != null) {
      widget.onRequestEditLast!();
      return true;
    }

    return false; // пропускаем дальше всё остальное
  }

  /// **B12**: обернуть текущее выделение в composer-е markdown-маркером
  /// (`**` bold / `_` italic). Пустое (collapsed) выделение → вставка пары
  /// маркеров с кареткой между ними. Каретка/выделение сохраняются на
  /// обёрнутом тексте, чтобы повторное нажатие/ввод продолжались логично.
  void _wrapSelection(String marker) {
    final value = _ctl.value;
    final sel = value.selection;
    if (!sel.isValid) return;
    final text = value.text;
    final start = sel.start;
    final end = sel.end;
    final selected = text.substring(start, end);
    final newText = text.replaceRange(start, end, '$marker$selected$marker');
    _ctl.value = value.copyWith(
      text: newText,
      selection: TextSelection(
        baseOffset: start + marker.length,
        extentOffset: end + marker.length,
      ),
      composing: TextRange.empty,
    );
  }

  /// **issue #70**: обернуть выделение как КОД.
  ///
  /// Однострочное выделение → inline `` `code` ``; многострочное — блок
  /// ```` ``` ````. Разные вещи по смыслу: имя переменной посреди фразы
  /// не должно разрывать абзац на три части, а вставленный из редактора
  /// фрагмент обязан сохранить отступы и переносы.
  void _wrapSelectionAsCode() {
    final value = _ctl.value;
    final sel = value.selection;
    if (!sel.isValid) return;
    final text = value.text;
    final selected = text.substring(sel.start, sel.end);
    if (!selected.contains('\n')) {
      _wrapSelection('`');
      return;
    }
    // Блок начинается со своей строки и заканчивается своей — иначе
    // ограждение прилипнет к соседнему тексту и перестанет быть блоком.
    final body = selected.trim();
    final prefix = sel.start > 0 && text[sel.start - 1] != '\n' ? '\n' : '';
    final suffix = sel.end < text.length && text[sel.end] != '\n' ? '\n' : '';
    final wrapped = '$prefix```\n$body\n```$suffix';
    final newText = text.replaceRange(sel.start, sel.end, wrapped);
    final bodyStart = sel.start + prefix.length + 4; // '```' + '\n'
    _ctl.value = value.copyWith(
      text: newText,
      selection: TextSelection(
        baseOffset: bodyStart,
        extentOffset: bodyStart + body.length,
      ),
      composing: TextRange.empty,
    );
  }

  /// Убрать из поля РОВНО то, что ушло, — и ни символом больше.
  ///
  /// **issue #179**: раньше здесь стоял `_ctl.clear()`, и всё, что человек
  /// успел напечатать после Enter, стиралось вместе с отправленным. При
  /// быстром наборе это выглядело как перемешивание букв между соседними
  /// сообщениями.
  ///
  /// Если поле уже не начинается с отправленного (успели стереть, вставить,
  /// выбрать упоминание) — чистим целиком: гадать, что там осталось, хуже,
  /// чем честно очистить.
  void _clearSubmitted(String sentRaw) {
    final rest = _ctl.text.startsWith(sentRaw)
        ? _ctl.text.substring(sentRaw.length)
        : '';
    _ctl.value = TextEditingValue(
      text: rest,
      selection: TextSelection.collapsed(offset: rest.length),
    );
  }

  /// [rawAtKeyDown] — текст, снятый в момент нажатия Enter (desktop).
  /// Кнопка «Отправить» снимок не передаёт: там между нажатием и вызовом
  /// ничего напечатать нельзя, и поле читается прямо здесь.
  void _submit({String? rawAtKeyDown}) {
    if (!widget.enabled || _uploading) return;

    // **Редактирование альбома**: save диффа — приоритет над обычным edit/send.
    final albumEdit = widget.albumEdit;
    if (albumEdit != null) {
      _submitAlbumEdit(albumEdit);
      return;
    }

    final raw = rawAtKeyDown ?? _ctl.text;
    final trimmed = raw.trim();
    // Отправлять нечего только если и текст пуст, и вложений нет.
    if (trimmed.isEmpty && _pending.isEmpty) return;
    // **issue #57**: в лимит вписываемся РАЗБИВКОЙ, а не отсечением.
    // `body` — первая часть, `tail` — остальные (обычно пусто).
    final parts = splitMessageBody(trimmed);
    final body = parts.isEmpty ? '' : parts.first;
    final tail = parts.length > 1 ? parts.sublist(1) : const <String>[];
    // Snapshot mentions ПЕРЕД clear-ом (clear сбрасывает state).
    final mentions = _pendingMentions.isEmpty
        ? null
        : List<int>.unmodifiable(_pendingMentions);
    // **B12**: edit-mode path. Submit идёт в onEdit, поле очищается,
    // edit-target сбрасывается через host-app (onEdit completion).
    final editing = widget.editTarget;
    final onEdit = widget.onEdit;
    if (editing != null && onEdit != null) {
      final eventId = editing.matrixEventId;
      if (eventId == null) return; // sanity — non-sent в edit не попадёт
      // Правка — ОДНО событие, разбить её нельзя. Раньше хвост молча
      // отсекался; теперь правку не применяем, текст остаётся в поле, и
      // пользователь решает сам, что сократить.
      if (trimmed.length > kMessageBodyMaxChars) {
        ScaffoldMessenger.maybeOf(context)?.showSnackBar(
          SnackBar(
            content: Text(
              NsgL10n.of(context).composerEditTooLong(kMessageBodyMaxChars),
            ),
          ),
        );
        return;
      }
      _clearSubmitted(raw);
      _pendingMentions.clear();
      _hideTypeahead();
      _hasTextVN.value = false;
      onEdit(eventId, body, mentionedMessengerUserIds: mentions);
      return;
    }
    // Есть отложенные вложения → отправляем альбомом. Снимаем снапшот
    // pending+text+mentions, синхронно чистим черновик, и:
    //   * если host подключил onSendAlbum (оптимистичный путь) — зовём его
    //     БЕЗ await и БЕЗ `_uploading=true`: мозаика появляется мгновенно,
    //     поле свободно сразу, аплоад идёт фоном в контроллере;
    //   * иначе fallback на старый последовательный _sendPendingThenText
    //     (со спиннером).
    if (_pending.isNotEmpty) {
      final pending = List<PickedAttachment>.of(_pending);
      _clearSubmitted(raw);
      _pendingMentions.clear();
      _hideTypeahead();
      _hasTextVN.value = false;
      setState(() => _pending.clear());
      final onSendAlbum = widget.onSendAlbum;
      if (onSendAlbum != null) {
        onSendAlbum(pending, caption: body, mentions: mentions);
      } else {
        unawaited(_sendPendingThenText(pending, body, mentions));
      }
      // Подпись альбома тоже ограничена лимитом: хвост уходит следом
      // обычными сообщениями, а не теряется (issue #57).
      if (tail.isNotEmpty) unawaited(_sendTailAfterAlbum(tail));
      return;
    }
    if (tail.isEmpty) {
      _clearSubmitted(raw);
      _pendingMentions.clear();
      _hideTypeahead();
      _hasTextVN.value = false;
      widget.onSend(body, mentionedMessengerUserIds: mentions);
      return;
    }
    unawaited(_sendSplit(parts, mentions, raw: raw));
  }

  /// **issue #57**: текст не влез в одно сообщение — шлём частями.
  ///
  /// Спрашиваем только когда частей БОЛЬШЕ [kSplitConfirmThreshold]: две-три
  /// части при вставке — обычное дело, и диалог там мешал бы работе, а вот
  /// «сейчас улетит десять сообщений» пользователь должен узнать заранее.
  /// Отказ ничего не отправляет и НЕ чистит поле: текст остаётся у автора.
  Future<void> _sendSplit(
    List<String> parts,
    List<int>? mentions, {
    required String raw,
  }) async {
    if (parts.length > kSplitConfirmThreshold) {
      final ok = await _confirmSplit(parts.length);
      if (!ok || !mounted) return;
    }
    _clearSubmitted(raw);
    _pendingMentions.clear();
    _hideTypeahead();
    _hasTextVN.value = false;
    // Последовательно и с ожиданием: порядок частей — часть смысла текста,
    // параллельная отправка перемешала бы их в чате.
    for (var i = 0; i < parts.length; i++) {
      await widget.onSend(
        parts[i],
        mentionedMessengerUserIds: i == 0 ? mentions : null,
      );
    }
  }

  Future<void> _sendTailAfterAlbum(List<String> tail) async {
    for (final part in tail) {
      await widget.onSend(part);
    }
  }

  Future<bool> _confirmSplit(int count) async {
    final l = NsgL10n.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.composerSplitTitle),
        content: Text(l.composerSplitBody(count)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l.commonCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l.composerSplitConfirm),
          ),
        ],
      ),
    );
    return ok ?? false;
  }

  /// **Редактирование альбома**: собрать дифф и отдать хосту через
  /// [MessageComposer.onEditAlbum]. Guard: если ничего не изменилось
  /// (нет удалённых/добавленных картинок И подпись та же) — просто выходим
  /// из режима без RPC. Deletion всех картинок альбома блокируется в UI
  /// (нельзя убрать последнюю картинку крестиком).
  void _submitAlbumEdit(ComposerAlbumEdit albumEdit) {
    final onEditAlbum = widget.onEditAlbum;
    final newCaption = _ctl.text.trim();
    final captionChanged = newCaption != albumEdit.captionBody.trim();
    final nothingChanged =
        _removedExistingIds.isEmpty && _pending.isEmpty && !captionChanged;

    // Ничего не поменяли ИЛИ host не прокинул callback → тихо выходим из
    // режима (composer сброс — через host-app обнуление albumEdit).
    if (nothingChanged || onEditAlbum == null) {
      widget.onCancelAlbumEdit?.call();
      return;
    }

    final result = ComposerAlbumEditResult(
      albumId: albumEdit.albumId,
      removedImageEventIds: List<String>.of(_removedExistingIds),
      newAttachments: List<PickedAttachment>.of(_pending),
      newCaption: newCaption,
      captionEventId: albumEdit.captionEventId,
    );

    // Оптимистично чистим локальное состояние (host обнулит albumEdit →
    // didUpdateWidget тоже подчистит; double-clear безопасен).
    _hideTypeahead();
    setState(() {
      _pending.clear();
      _existingImages.clear();
      _removedExistingIds.clear();
    });
    _ctl.clear();
    _hasTextVN.value = false;

    unawaited(onEditAlbum(result));
  }

  /// **Редактирование альбома**: убрать существующую картинку (крестик на
  /// миниатюре) — из ленты уходит, её eventId копится в `_removedExistingIds`
  /// для redact на сохранении. Нельзя убрать последнюю картинку — альбом без
  /// картинок не имеет смысла (осталась бы одна подпись); крестик у последней
  /// не показывается, но защищаемся и здесь.
  void _removeExistingImage(int index) {
    if (!mounted || index < 0 || index >= _existingImages.length) return;
    if (_existingImages.length + _pending.length <= 1) return;
    final removed = _existingImages[index];
    setState(() {
      _existingImages.removeAt(index);
      _removedExistingIds.add(removed.matrixEventId);
    });
  }

  Future<void> _attach() async {
    if (!widget.enabled || _uploading) return;
    if (widget.onSendAttachment == null) return;
    // Ограничиваем мультивыбор оставшимся местом в черновике (кап
    // _maxPending). limit<=0 (буфер уже полон) — не открываем пикер.
    final remaining = _maxPending - _pending.length;
    if (remaining <= 0) return;
    final picked = await showAttachmentPicker(
      context: context,
      galleryLimit: remaining,
    );
    if (picked.isEmpty) return;
    // Добавляем все выбранные (с учётом кап-а в _addPending).
    for (final p in picked) {
      _addPending(p);
    }
  }

  /// Файлы, брошенные в окно чата. Идут тем же путём, что и выбранные
  /// скрепкой: один сборщик, один потолок размера, один потолок количества.
  /// Отдельная ветка здесь была бы вторым набором правил, который разъедется
  /// с первым на первой же правке лимита.
  Future<void> _onDroppedFiles(List<AttachmentCandidate> files) async {
    if (!mounted || !widget.enabled || _uploading) return;
    if (widget.onSendAttachment == null) return;
    final remaining = _maxPending - _pending.length;
    if (remaining <= 0) return;
    final outcome = await buildAttachmentsFromCandidates(
      files,
      limit: remaining,
    );
    if (!mounted) return;
    for (final p in outcome.picked) {
      _addPending(p);
    }
    // Слишком большое молча не исчезает: человек видел, что бросил файл, и
    // обязан узнать, почему его нет. Ровно та беда, что была со вставкой из
    // буфера (issue #83).
    if (outcome.rejectedOversize.isNotEmpty) {
      _showComposerSnack(
        NsgL10n.of(
          context,
        ).attachFileTooLarge(outcome.rejectedOversize.join(', ')),
      );
    }
  }

  /// **Desktop (2026-07-13)**: прочитать вложение из системного буфера
  /// (pasteboard: Windows/macOS/Linux) и добавить в черновик. Web — не
  /// здесь (там paste-событие браузера, см. [ClipboardImageListener]);
  /// mobile — физического Ctrl+V нет.
  ///
  /// Источника два, и путать их нельзя: картинка лежит в буфере КАК
  /// ИЗОБРАЖЕНИЕ (снимок экрана — имени нет, тип по байтам), а копия из
  /// проводника — как ССЫЛКА НА ФАЙЛ (имя и тип настоящие, читать лениво).
  ///
  /// **issue #83**: раньше метод выходил молча на ЛЮБОМ неудачном исходе.
  /// Пользователь вставлял скриншот, ничего не происходило, и он решил,
  /// что мессенджер требует обязательный комментарий к фото, — хотя
  /// картинка просто не прикрепилась. Теперь исходов четыре (см.
  /// [_ClipboardPaste]) и «не смогли» доходит до человека снекбаром.
  Future<void> _tryPasteFromClipboardDesktop() async {
    if (kIsWeb) return;
    if (!(Platform.isWindows || Platform.isMacOS || Platform.isLinux)) {
      return;
    }
    if (!widget.enabled || _uploading || _pasting) return;
    if (widget.onSendAttachment == null) return;
    // Индикация (issue #54 п.3) — с задержкой, чтобы не мигать, когда
    // в буфере не картинка и чтение возвращается сразу.
    _pasteIndicatorTimer?.cancel();
    _pasteIndicatorTimer = Timer(_pasteIndicatorDelay, () {
      if (mounted) setState(() => _pasting = true);
    });
    final _ClipboardPaste read;
    try {
      read = await _readClipboardImage();
    } finally {
      // Снимаем индикацию на ЛЮБОМ исходе, в т.ч. когда картинки не было:
      // тогда таймер ещё не сработал и спиннер не покажется вовсе.
      _pasteIndicatorTimer?.cancel();
      _pasteIndicatorTimer = null;
      if (mounted && _pasting) setState(() => _pasting = false);
    }
    if (!mounted) return;
    if (read.failed) {
      _showComposerSnack(NsgL10n.of(context).composerPasteImageFailed);
      return;
    }
    // Файлы из проводника — как перетаскивание: прикрепляем все, что влезли,
    // и отдельно говорим про слишком большие. Порядок важен: сначала
    // прикрепить, потом ругаться, иначе снекбар выглядит как отказ целиком.
    if (read.files.isNotEmpty || read.oversizeNames.isNotEmpty) {
      for (final picked in read.files) {
        _onPastedImage(picked);
      }
      if (read.oversizeNames.isNotEmpty && mounted) {
        _showComposerSnack(
          NsgL10n.of(context).attachFileTooLarge(read.oversizeNames.join(', ')),
        );
      }
      return;
    }
    final bytes = read.bytes;
    // В буфере была не картинка (обычный Ctrl+V с текстом) — вставку делает
    // сам TextField, нам тут сказать нечего. Молчание здесь ОБЯЗАТЕЛЬНО:
    // ругаться на каждую вставку текста хуже исходной беды.
    if (bytes == null) return;
    // Раньше байты подписывались `image/png` не глядя, а Windows кладёт в
    // буфер BMP — Synapse такие файлы не мог уменьшить, и превью у них не
    // появлялось никогда (см. `pastedImageAttachment`).
    final picked = await pastedImageAttachment(
      bytes,
      stampMs: DateTime.now().millisecondsSinceEpoch,
    );
    if (!mounted) return;
    _onPastedImage(picked);
  }

  /// Достать картинку из системного буфера, РАЗЛИЧАЯ «нечего брать» и
  /// «брать было что, но не вышло» (см. [_ClipboardPaste]).
  Future<_ClipboardPaste> _readClipboardImage() async {
    Uint8List? bytes;
    try {
      bytes = await Pasteboard.image;
    } on MissingPluginException catch (e) {
      // Нативной части плагина в сборке нет вообще. Здесь молчим намеренно:
      // через этот код проходит КАЖДЫЙ Ctrl+V, в том числе с текстом, и
      // снекбар на каждую вставку текста был бы хуже issue #83.
      debugPrint('[MessageComposer] Ctrl+V: плагин буфера недоступен ($e)');
      return const _ClipboardPaste.nothing();
    } catch (e) {
      // Сюда попадаем ТОЛЬКО когда картинка в буфере есть. На всех трёх
      // desktop-платформах плагин сперва проверяет её наличие и на «нет
      // картинки» отвечает пустым успехом; ошибку он отдаёт уже дальше —
      // не смог открыть буфер (Windows: чужое приложение держит его
      // открытым), не смог закодировать (Linux). То есть это ровно случай
      // «картинка была, а мы её потеряли», о котором и завели issue #83.
      debugPrint('[MessageComposer] Ctrl+V: чтение картинки упало ($e)');
      return const _ClipboardPaste.failed();
    }
    if (bytes != null && bytes.isNotEmpty) return _ClipboardPaste.image(bytes);
    return _readClipboardFiles();
  }

  /// Картинки «как изображения» в буфере нет — но там могут лежать ССЫЛКИ
  /// НА ФАЙЛЫ.
  ///
  /// Так копируют файл в проводнике/Finder: Windows кладёт CF_HDROP, а
  /// CF_DIB не появляется вовсе, и `Pasteboard.image` честно отдаёт
  /// пустоту. До issue #83 такая вставка не делала ничего и ничего не
  /// говорила.
  ///
  /// **Берём файл ЛЮБОГО типа, а не только картинку.** Отбор по расширению
  /// оставлял немую дыру ровно того же рода, из-за которой и завели #83:
  /// человек копировал в проводнике pdf или docx, жал Ctrl+V — и не
  /// происходило ничего. При этом ТОТ ЖЕ файл, бро́шенный в окно мышью,
  /// прикреплялся штатно: путь перетаскивания никаких типов не разбирает.
  /// Две двери в одну комнату вели себя по-разному, и у более узкой не было
  /// ни причины, ни объяснения человеку.
  ///
  /// Сборку отдаём [buildAttachmentsFromCandidates] — той же функции, что
  /// работает на перетаскивании: она отсекает по размеру ДО чтения байтов,
  /// соблюдает потолок черновика и определяет MIME по имени. Поэтому здесь
  /// нужен только размер (`stat`), а не содержимое: ссылка на фильм в
  /// несколько гигабайт в память не попадёт.
  Future<_ClipboardPaste> _readClipboardFiles() async {
    List<String> paths;
    try {
      paths = await Pasteboard.files();
    } catch (e) {
      // Файлов в буфере может не быть вовсе — это штатный Ctrl+V с текстом,
      // ругаться не на что.
      debugPrint(
        '[MessageComposer] Ctrl+V: список файлов буфера недоступен '
        '($e)',
      );
      return const _ClipboardPaste.nothing();
    }
    final candidates = <AttachmentCandidate>[];
    for (final filePath in paths) {
      final file = File(filePath);
      // macOS отдаёт сюда любые URL, включая ссылку из браузера: у
      // «https://site/pic.png» и расширение картиночное, и файла такого на
      // диске нет. Несуществующий путь — не наша потеря, молчим.
      if (!await file.exists()) continue;
      try {
        candidates.add(
          AttachmentCandidate(
            name: _basename(filePath),
            size: await file.length(),
            path: filePath,
          ),
        );
      } catch (e) {
        // Файл на месте, а размер не отдался (нет прав, сетевой диск отвалился)
        // — ровно то молчание, из-за которого завели issue #83.
        debugPrint('[MessageComposer] Ctrl+V: файл $filePath не прочитан ($e)');
        return const _ClipboardPaste.failed();
      }
    }
    if (candidates.isEmpty) return const _ClipboardPaste.nothing();
    final remaining = _maxPending - _pending.length;
    if (remaining <= 0) return const _ClipboardPaste.nothing();
    final outcome = await buildAttachmentsFromCandidates(
      candidates,
      limit: remaining,
    );
    return _ClipboardPaste.files(
      outcome.picked,
      oversizeNames: outcome.rejectedOversize,
    );
  }

  /// Сообщить человеку о неудаче вставки. Снекбар, как у остальных ошибок
  /// композера (`attachFileTooLarge`, `composerEditTooLong`), — заводить
  /// второй вид «что-то пошло не так» ради одного случая незачем.
  void _showComposerSnack(String text) {
    ScaffoldMessenger.maybeOf(
      context,
    )?.showSnackBar(SnackBar(content: Text(text)));
  }

  /// **issue #70**: только что вставленный код оформить блоком.
  ///
  /// Работаем ПОСЛЕ вставки, а не вместо неё: перехватывать Ctrl+V нельзя —
  /// решение «код или не код» требует чтения буфера, то есть асинхронное,
  /// а обработчик клавиш синхронный. Поэтому даём TextField вставить как
  /// обычно и, если вставленный фрагмент действительно похож на код,
  /// заменяем его на тот же текст в ограждениях.
  ///
  /// **Снекбара с «Отменить» здесь нет** (был, убран по решению владельца):
  /// он висел над полем ввода и закрывал его, а пользы не давал —
  /// переоформление видно прямо в поле, и поправить его там же проще, чем
  /// тянуться к кнопке в снекбаре.
  Future<void> _maybeFormatPastedCode() async {
    if (!widget.enabled || _uploading) return;
    ClipboardData? data;
    try {
      data = await Clipboard.getData(Clipboard.kTextPlain);
    } catch (_) {
      return; // нет доступа к буферу — просто не вмешиваемся
    }
    final clip = data?.text;
    if (clip == null || clip.isEmpty || !looksLikeCode(clip)) return;
    // Ждём кадр: вставку в поле делает сам TextField.
    await Future<void>.delayed(Duration.zero);
    if (!mounted) return;
    final value = _ctl.value;
    final caret = value.selection.baseOffset;
    if (caret < clip.length) return;
    final start = caret - clip.length;
    if (value.text.substring(start, caret) != clip) {
      return; // вставили не то/не туда — не трогаем текст пользователя
    }
    final wrapped = wrapAsCodeBlock(clip);
    _ctl.value = value.copyWith(
      text: value.text.replaceRange(start, caret, wrapped),
      selection: TextSelection.collapsed(offset: start + wrapped.length),
      composing: TextRange.empty,
    );
  }

  /// Картинка вставлена из буфера (Ctrl+V, web). Игнорируем, если composer
  /// выключен/занят загрузкой или host-app не подключил media-flow.
  /// Тестовый вход в обработчик вставки: web-событие документа в
  /// widget-тесте не поднять, а правило отбора комнаты проверять надо.
  @visibleForTesting
  void handlePastedImageForTest(PickedAttachment picked) =>
      _onPastedImage(picked);

  /// Сколько вложений сейчас в черновике — для тех же тестов.
  @visibleForTesting
  int get pendingCountForTest => _pending.length;

  void _onPastedImage(PickedAttachment picked) {
    if (!mounted || !widget.enabled || _uploading) return;
    if (widget.onSendAttachment == null) return;
    // **issue #129**: на вебе вставка прилетает событием DOCUMENT-а, и его
    // получают ВСЕ живые композеры разом — у каждой открытой комнаты свой,
    // и держатся они живыми намеренно (черновик, прокрутка). Без этого
    // гарда одно нажатие Ctrl+V клало картинку в каждый открытый чат:
    // человек переходил в соседний и видел там вложение, которого не
    // прикреплял. Отправить его оттуда — одно нажатие, и файл ушёл не тому.
    //
    // Берём только композер видимой комнаты: `ActiveRoom` знает её точно —
    // на десктопной раскладке заявку держит активная панель.
    final room = widget.roomId;
    final active = ActiveRoom.current;
    if (room != null && active != null && room != active) return;
    _addPending(picked);
  }

  /// Добавить вложение в буфер черновика (миниатюра над полем). Отправка —
  /// отложенная, по кнопке «Отправить» (см. [_submit]).
  void _addPending(PickedAttachment picked) {
    // Композер уже уничтожен (юзер ушёл с экрана, пока читались байты) —
    // вложение теряется, и до этой строки терялось молча: «файл не
    // прикрепился» выглядело так же, как «файл не выбирали». Оставляем
    // след, иначе следующая такая отладка снова пойдёт через временное
    // логирование.
    if (!mounted) {
      debugPrint(
        '[MessageComposer] вложение ${picked.originalFilename} отброшено: '
        'композер уже размонтирован',
      );
      return;
    }
    // Мягкий потолок — сверх лимита просто не добавляем (edge-case, без
    // отдельного l10n-текста).
    if (_pending.length >= _maxPending) {
      debugPrint(
        '[MessageComposer] вложение ${picked.originalFilename} отброшено: '
        'в черновике уже $_maxPending',
      );
      return;
    }
    setState(() => _pending.add(picked));
  }

  void _removePending(int index) {
    if (!mounted || index < 0 || index >= _pending.length) return;
    setState(() => _pending.removeAt(index));
  }

  /// **Issue #103**: открыть редактор для картинки-черновика и заменить её
  /// отредактированной.
  ///
  /// Заменяем на месте, а не добавляем рядом: человек правит ЭТУ картинку, и
  /// вторая копия в ленте черновика была бы неожиданностью. Отказ в
  /// редакторе (null) не меняет ничего.
  Future<void> _editPending(int index) async {
    if (index < 0 || index >= _pending.length) return;
    final original = _pending[index];
    final edited = await showPhotoEditor(context, bytes: original.bytes);
    if (edited == null || !mounted) return;
    // Индекс мог сдвинуться, пока экран был открыт (пришёл ещё файл,
    // человек убрал соседний) — ищем по объекту, а не по позиции.
    final at = _pending.indexOf(original);
    if (at < 0) return;
    setState(() {
      _pending[at] = original.copyWithEdited(
        bytes: edited.bytes,
        mimeType: edited.mimeType,
      );
    });
  }

  /// Отправка черновика с вложениями: сперва каждое вложение отдельным
  /// сообщением (в порядке добавления), затем текст (если есть) — отдельным
  /// сообщением с mentions. Ошибки глотаем (host сам покажет snackbar).
  Future<void> _sendPendingThenText(
    List<PickedAttachment> pending,
    String text,
    List<int>? mentions,
  ) async {
    final onSendAttachment = widget.onSendAttachment;
    if (onSendAttachment == null) return;
    // Альбом: несколько картинок (или картинки + подпись) уходят одним
    // логическим сообщением-мозаикой — общий albumId. Одна картинка без
    // подписи — обычное сообщение (albumId=null).
    //
    // В альбом попадают ТОЛЬКО картинки. Раньше общий albumId получала
    // любая пачка, и PDF, выбранный вместе с фото, оказывался плиткой
    // фотомозаики: грузился как изображение, падал в иконку битого файла,
    // а тап открывал чужое фото (0ac66ce чинил только тап). Файл — своё
    // сообщение, как и в других мессенджерах.
    final albumId = albumNeeded(pending, hasText: text.isNotEmpty)
        ? const Uuid().v4()
        : null;
    if (mounted) setState(() => _uploading = true);
    try {
      for (final p in pending) {
        await onSendAttachment(p, albumId: belongsInAlbum(p) ? albumId : null);
      }
      if (text.isNotEmpty) {
        await widget.onSend(
          text,
          mentionedMessengerUserIds: mentions,
          albumId: albumId,
        );
      }
    } catch (_) {
      // Host-app показывает snackbar; composer просто un-spinner.
    } finally {
      if (mounted) setState(() => _uploading = false);
    }
  }

  // ============== B-voice: voice recording ==============

  Future<void> _discardVoiceRecording(String path) async {
    if (kIsWeb) {
      releaseVoiceRecordingBlob(path);
    } else {
      await File(path).delete().catchError((_) => File(path));
    }
  }

  /// Long-press start на mic-button. Запрашиваем permission, открываем
  /// recorder и сохраняем в tmp file. UI переключается в recording-mode
  /// через `setState(_recording = true)`.
  Future<void> _startRecording() async {
    if (_recording || _recordStartInFlight || _uploading || !widget.enabled) {
      return;
    }
    if (widget.onSendAttachment == null) return;
    _recordStartInFlight = true;
    _recordReleasedDuringStart = false;
    try {
      await _startRecordingInner();
    } finally {
      _recordStartInFlight = false;
    }
    // Отпустили, пока запись поднималась: сразу закрываем её обычным
    // путём — короче секунды, так что это «слишком коротко», а не
    // отправка и не висящая запись.
    if (_recordReleasedDuringStart) {
      _recordReleasedDuringStart = false;
      if (_recorder != null && mounted) await _stopRecording();
    }
  }

  /// Короткий тап по микрофону: запись идёт только по удержанию —
  /// подсказываем, раз встроенный tooltip на касании отключён (#4182).
  void _showVoiceHoldHint(NsgL10n l) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(l.voiceRecordTooltip)));
  }

  Future<void> _startRecordingInner() async {
    final l = NsgL10n.of(context);
    final recorder = AudioRecorder();
    _recorder = recorder;
    try {
      final granted = await recorder.hasPermission();
      if (!granted) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l.voiceRecordPermissionDenied)),
          );
        }
        await recorder.dispose();
        _recorder = null;
        return;
      }
      const format = VoiceRecordingFormat(isWeb: kIsWeb);
      final path = await format.recordingPath(() async {
        final dir = await getTemporaryDirectory();
        return '${dir.path}/nsg_voice_${DateTime.now().microsecondsSinceEpoch}.m4a';
      });
      await recorder.start(format.config, path: path);
      _recordPath = path;
      _recordStartedAt = DateTime.now();
      if (!mounted) {
        // Composer unmounted между start permission и start recording —
        // best-effort cleanup.
        final stoppedPath = await recorder.stop().catchError((_) => null);
        await recorder.dispose();
        _recorder = null;
        _discardVoiceRecording(kIsWeb ? stoppedPath ?? path : path);
        _recordPath = null;
        return;
      }
      setState(() => _recording = true);
      // Tick timer для UI mm:ss обновления (раз в 200ms — достаточно
      // плавно, не дёргает CPU).
      _recordTickTimer?.cancel();
      _recordTickTimer = Timer.periodic(const Duration(milliseconds: 200), (_) {
        if (!mounted) return;
        setState(() {}); // trigger rebuild для timer display
      });
    } catch (e, st) {
      // debugPrint ниже в release не выводится — до сих пор здесь не
      // оставалось вообще никаких следов (та же дыра, что стоила нам
      // несоединяющихся звонков в 805d0a1). Снек voiceRecordError общий с
      // отправкой (_stopRecording), поэтому тег разделяет «не начали
      // запись» и «не отправили записанное».
      MessengerRuntime.instance.reportError(
        e,
        st,
        tags: {'voice.action': 'startRecording'},
      );
      if (kDebugMode) {
        debugPrint('[MessageComposer] _startRecording failed: $e');
      }
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l.voiceRecordError)));
      }
      await recorder.dispose();
      _recorder = null;
      _recordPath = null;
      _recordStartedAt = null;
    }
  }

  /// Long-press end / pointer up. Stop recorder, проверяем длительность,
  /// если ≥ 1s — отправляем как m.audio attachment через onSendAttachment;
  /// иначе drop + snackbar «too short».
  Future<void> _stopRecording({bool cancel = false}) async {
    if (_recordStartInFlight) {
      // Старт ещё не закончился — остановит он сам, когда закончится.
      _recordReleasedDuringStart = true;
      return;
    }
    final recorder = _recorder;
    if (recorder == null) return;
    final l = NsgL10n.of(context);
    _recordTickTimer?.cancel();
    _recordTickTimer = null;
    String? path;
    try {
      path = await recorder.stop();
    } catch (e) {
      if (kDebugMode) {
        debugPrint('[MessageComposer] _stopRecording: $e');
      }
    } finally {
      await recorder.dispose();
      _recorder = null;
    }
    final startedAt = _recordStartedAt;
    _recordStartedAt = null;
    // Only stop() owns the browser blob URL; the start path is empty on web.
    final recordedPath = kIsWeb ? path : path ?? _recordPath;
    _recordPath = null;
    if (mounted) setState(() => _recording = false);

    if (cancel || recordedPath == null) {
      if (recordedPath != null) {
        _discardVoiceRecording(recordedPath);
      }
      return;
    }

    final duration = startedAt != null
        ? DateTime.now().difference(startedAt)
        : Duration.zero;
    if (duration < _kMinRecordDuration) {
      _discardVoiceRecording(recordedPath);
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l.voiceRecordTooShort)));
      }
      return;
    }

    // Reads bytes → send как attachment. Cleanup tmp file после.
    final onSendAttachment = widget.onSendAttachment;
    if (onSendAttachment == null) {
      _discardVoiceRecording(recordedPath);
      return;
    }
    try {
      const format = VoiceRecordingFormat(isWeb: kIsWeb);
      final bytes = kIsWeb
          ? await readVoiceRecordingBlob(recordedPath)
          : await File(recordedPath).readAsBytes();
      final ts = DateTime.now().millisecondsSinceEpoch;
      final picked = PickedAttachment(
        bytes: bytes,
        mimeType: format.mimeType,
        originalFilename: 'voice-$ts.${format.extension}',
      );
      if (!mounted) return;
      setState(() => _uploading = true);
      try {
        await onSendAttachment(picked);
      } catch (_) {
        // Host-app сам показывает snackbar.
      } finally {
        if (mounted) setState(() => _uploading = false);
        if (!kIsWeb) await _discardVoiceRecording(recordedPath);
      }
    } catch (e, st) {
      // Голосовое не ушло, а в release-сборке следов не оставалось вообще:
      // debugPrint молчит, снек пользователь закрыл — и всё. Ошибки самой
      // отправки сюда не долетают (их глотает inner-catch выше, снек делает
      // host-app), так что это локальный сбой: чтение файла/tmp-каталог.
      MessengerRuntime.instance.reportError(
        e,
        st,
        tags: {'voice.action': 'send'},
      );
      if (kDebugMode) {
        debugPrint('[MessageComposer] voice send failed: $e');
      }
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l.voiceRecordError)));
      }
    } finally {
      // Also release on read failure or an unmounted composer before upload.
      if (kIsWeb) releaseVoiceRecordingBlob(recordedPath);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = NsgL10n.of(context);
    // TASK22 Phase2 Chunk 1: composer outer-padding из bubble tokens —
    // host-app override-ит через `NsgMessengerTheme.bubbleTokens`.
    final bubbleTokens =
        theme.extension<NsgMessageBubbleTokens>() ??
        NsgMessageBubbleTokens.fallback;
    final canAttach =
        widget.enabled &&
        !_uploading &&
        !_pasting &&
        widget.onSendAttachment != null;
    // Эмодзи не зависят от media-flow (в отличие от скрепки) — нужен только
    // доступный для правки текст. Поэтому условие короче, чем у `canAttach`,
    // и повторяет условие `enabled` самого TextField.
    final canInsertEmoji = widget.enabled && !_uploading;
    return Material(
      color: theme.colorScheme.surface,
      elevation: 8,
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Индикатор-чип над полем. Приоритет: album-edit > edit > reply
            // (все взаимоисключающи; defensive порядок в UI).
            if (widget.albumEdit != null)
              _AlbumEditDraftChip(onCancel: widget.onCancelAlbumEdit)
            else if (widget.editTarget != null)
              _EditDraftChip(
                target: widget.editTarget!,
                onCancel: widget.onCancelEdit,
              )
            else if (widget.replyTarget != null)
              _ReplyDraftChip(
                target: widget.replyTarget!,
                senderName:
                    widget.replyTargetSenderName ??
                    widget.replyTarget!.senderMatrixUserId,
                onCancel: widget.onCancelReply,
              ),
            // Миниатюры над полем ввода (Telegram-style).
            //   * album-edit: СНАЧАЛА существующие картинки (из mxc), потом
            //     добавленные (bytes); у каждой крестик удаления;
            //   * обычный черновик: только отложенные `_pending`.
            if (widget.albumEdit != null)
              _AlbumEditAttachmentsStrip(
                existing: _existingImages,
                pending: _pending,
                thumbnailRpc: widget.albumThumbnailRpc,
                fullSizeRpc: widget.albumFullSizeRpc,
                // Крестик на существующей картинке блокируется, если она
                // последняя оставшаяся (нельзя удалить все картинки альбома).
                canRemove: (_existingImages.length + _pending.length) > 1,
                onRemoveExisting: _uploading ? null : _removeExistingImage,
                onRemovePending: _uploading ? null : _removePending,
              )
            else if (_pending.isNotEmpty)
              _PendingAttachmentsStrip(
                pending: _pending,
                onRemove: _uploading ? null : _removePending,
                onEditImage: _uploading ? null : _editPending,
              ),
            Padding(
              padding: bubbleTokens.composerPadding,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (widget.onSendAttachment != null)
                    IconButton(
                      // Спиннер и на upload-е, и на чтении буфера
                      // (issue #54 п.3) — один язык индикации «занято».
                      icon: (_uploading || _pasting)
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.attach_file),
                      tooltip: l.attachTooltip,
                      onPressed: canAttach ? _attach : null,
                    ),
                  // **Issue #85**: эмодзи — рядом со скрепкой, слева от поля:
                  // обе кнопки про «вложить что-то в сообщение». Во время
                  // записи голосового поля ввода нет вовсе — вставлять некуда.
                  // **issue #151**: на мобильном кнопка появляется ради
                  // стикеров — их системная клавиатура не даёт.
                  if ((_needsEmojiButton || _hasStickers) && !_recording)
                    IconButton(
                      key: kComposerEmojiButtonKey,
                      icon: const Icon(Icons.emoji_emotions_outlined),
                      tooltip: _needsEmojiButton
                          ? l.emojiInsertTooltip
                          : l.stickerTabStickers,
                      onPressed: canInsertEmoji ? _pickInsertion : null,
                    ),
                  Expanded(
                    child: _recording
                        ? _RecordingIndicator(
                            startedAt: _recordStartedAt,
                            textColor: theme.colorScheme.error,
                          )
                        : CompositedTransformTarget(
                            link: _typeaheadAnchor,
                            // Desktop shortcuts (Enter/Shift+Enter/Esc)
                            // обрабатываются в `_globalKeyHandler` через
                            // `HardwareKeyboard.addHandler` — это первый
                            // уровень dispatch, до того как event попадёт
                            // в EditableText.
                            child: RepaintBoundary(
                              child: Shortcuts(
                                // **issue #72**: Backspace при протухшем
                                // состоянии модификаторов. Ярлык ближе к
                                // фокусу, чем `DefaultTextEditingShortcuts`
                                // (те живут у корня приложения), поэтому
                                // выигрывает — и «удалить слово» не
                                // случается там, где Ctrl никто не держит.
                                shortcuts: {
                                  _StaleModifierBackspace(
                                    () => _modifiersAreStale,
                                  ): const DeleteCharacterIntent(
                                    forward: false,
                                  ),
                                },
                                child: TextField(
                                  controller: _ctl,
                                  focusNode: _focus,
                                  enabled: widget.enabled && !_uploading,
                                  minLines: 1,
                                  maxLines: 5,
                                  // Telegram-style лимит. `maxLengthEnforcement`
                                  // truncated → typing/paste выше лимита просто
                                  // обрезается (без error-dialog-а). Визуальный
                                  // «0/4096» counter скрыт (см. decoration ниже,
                                  // counterText: '') — он ел строку и ломал
                                  // выравнивание строки composer-а. Сервер тоже
                                  // валидирует (MessageBodyTooLargeException) —
                                  // anti-abuse.
                                  //
                                  // `enforced` (не `truncateAfterCompositionEnds`):
                                  // последний обрезал только ПОСЛЕ завершения IME-
                                  // композиции, поэтому paste-then-immediate-send
                                  // (особенно desktop, где paste не даёт
                                  // composition-end) проскакивал > лимита и ловил
                                  // server-side MessageBodyTooLargeException →
                                  // silent failed-send (наблюдали в проде: 5760
                                  // chars). `enforced` режет немедленно на любом
                                  // вводе/paste. Mid-IME-обрезка для лимита 4096
                                  // практически невозможна (никто не композит
                                  // 4096 символов за один IME-сеанс).
                                  // **issue #57**: `enforced` молча резал
                                  // вставку на 4096 — постановщик вставил
                                  // длинный текст и потерял хвост, не заметив
                                  // (счётчик не спасает: текст режется уже В
                                  // МОМЕНТ вставки). Теперь лимит держим не
                                  // отсечением, а разбивкой при отправке
                                  // (`splitMessageBody`), поэтому вводу и
                                  // вставке не мешаем.
                                  maxLength: kMessageBodyMaxChars,
                                  maxLengthEnforcement:
                                      MaxLengthEnforcement.none,
                                  // **newline ВЕЗДЕ** (issue #27). Раньше на
                                  // mobile стоял `TextInputAction.send`:
                                  // soft-клавиатура показывала «Отправить»
                                  // вместо Enter, и перевод строки было НЕЧЕМ
                                  // поставить — многострочное сообщение не
                                  // набрать. Отправка на mobile — кнопкой
                                  // (`Icons.send`), как в Telegram/WhatsApp.
                                  // На desktop `send` нельзя и по другой
                                  // причине: macOS вызывает performAction(send)
                                  // на Enter ЛЮБОГО типа (включая Shift+Enter),
                                  // минуя HardwareKeyboard handler → ломает
                                  // «Shift+Enter = newline». Enter=отправка на
                                  // desktop живёт в _globalKeyHandler.
                                  textInputAction: TextInputAction.newline,
                                  // onSubmitted не нужен ни на одной платформе:
                                  // mobile отправляет кнопкой, desktop — через
                                  // _globalKeyHandler. На desktop этот callback
                                  // ещё и триггерился на Shift+Enter (см. выше).
                                  onSubmitted: null,
                                  // #12: пока открыт typeahead упоминаний, тап (в
                                  // т.ч. по самому оверлею) не должен уводить фокус
                                  // из поля — иначе focus-listener убирает оверлей
                                  // раньше, чем срабатывает onTap выбора, и клик по
                                  // подсказке «теряется» (баг на web). По смене
                                  // каретки/запроса оверлей всё равно скрывается
                                  // через _ctl-listener (_syncTypeahead).
                                  onTapOutside: (event) {
                                    if (_typeaheadOverlay != null) return;
                                    _focus.unfocus();
                                  },
                                  // **B19 (phase2)**: format-кнопки в context-menu
                                  // выделения (Bold/Italic) — мобильный/тач-аналог
                                  // Ctrl/Cmd+B/I (B12). Добавляются только когда
                                  // есть выделение (collapsed → нечего оборачивать).
                                  contextMenuBuilder: (ctx, editableState) {
                                    final items =
                                        List<ContextMenuButtonItem>.of(
                                          editableState.contextMenuButtonItems,
                                        );
                                    final sel = editableState
                                        .textEditingValue
                                        .selection;
                                    if (sel.isValid && !sel.isCollapsed) {
                                      items.addAll([
                                        ContextMenuButtonItem(
                                          label: l.composerFormatBold,
                                          onPressed: () {
                                            editableState.hideToolbar();
                                            _wrapSelection('**');
                                          },
                                        ),
                                        ContextMenuButtonItem(
                                          label: l.composerFormatItalic,
                                          onPressed: () {
                                            editableState.hideToolbar();
                                            _wrapSelection('_');
                                          },
                                        ),
                                        // **issue #70**: код — из меню, а не
                                        // только шорткатом: на мобильном
                                        // клавиатурных сочетаний нет.
                                        ContextMenuButtonItem(
                                          label: l.composerFormatCode,
                                          onPressed: () {
                                            editableState.hideToolbar();
                                            _wrapSelectionAsCode();
                                          },
                                        ),
                                      ]);
                                    }
                                    return AdaptiveTextSelectionToolbar.buttonItems(
                                      anchors: editableState.contextMenuAnchors,
                                      buttonItems: items,
                                    );
                                  },
                                  decoration: InputDecoration(
                                    hintText: l.chatScreenSendHint,
                                    border: InputBorder.none,
                                    // `maxLength` включён (обрезка на 4096
                                    // сохраняется), но встроенный «0/4096»
                                    // counter скрыт: он занимал строку под
                                    // полем и ломал вертикальное выравнивание
                                    // скрепки/микрофона в однострочном режиме.
                                    counterText: '',
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 12,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                  ),
                  // **B-voice**: показываем mic IconButton с GestureDetector
                  // для long-press вместо обычного send когда composer
                  // empty. Long-press start → запись; release → stop+send;
                  // короткий tap (< 1s) → snackbar "too short".
                  ValueListenableBuilder<bool>(
                    valueListenable: _hasTextVN,
                    builder: (_, hasText, _) {
                      final albumEditing = widget.albumEdit != null;
                      // Есть вложения в черновике / album-edit → показываем
                      // «Отправить»/«Сохранить», не mic (даже при пустом тексте).
                      final showMic =
                          !hasText &&
                          _pending.isEmpty &&
                          widget.editTarget == null &&
                          !albumEditing &&
                          widget.onSendAttachment != null &&
                          widget.enabled &&
                          !_uploading;
                      if (showMic || _recording) {
                        // #4182: ОДИН и тот же GestureDetector на всё
                        // удержание — и до старта записи, и во время неё.
                        // Раньше по `_recording = true` его подменяли
                        // отдельной кнопкой «стоп»: детектор размонтировался
                        // посреди жеста, и отпускание пальца
                        // (`onLongPressEnd`) уже некому было принять.
                        // Колбэки тоже постоянные: смена их на null
                        // пересобирает распознаватели и рвёт жест так же.
                        //
                        // Подсказка — только `triggerMode: manual` (наведение
                        // мышью на десктопе). Встроенный `tooltip` у
                        // IconButton на касании ловит long-press сам и
                        // выигрывает арену жестов у записи: на iPhone
                        // удержание показывало «Удерживайте для записи»,
                        // а запись не начиналась вовсе.
                        return GestureDetector(
                          key: const ValueKey('nsg-voice-record-button'),
                          onLongPressStart: (_) => _startRecording(),
                          onLongPressEnd: (_) => _stopRecording(),
                          child: Tooltip(
                            message: _recording
                                ? l.voiceRecordingHint
                                : l.voiceRecordTooltip,
                            triggerMode: TooltipTriggerMode.manual,
                            child: IconButton(
                              icon: _recording
                                  ? Icon(
                                      Icons.stop_circle,
                                      color: theme.colorScheme.error,
                                    )
                                  : const Icon(Icons.mic_none),
                              onPressed: _recording
                                  ? () => _stopRecording()
                                  : () => _showVoiceHoldHint(l),
                            ),
                          ),
                        );
                      } else {
                        final isEditMode =
                            widget.editTarget != null || albumEditing;
                        // Album-edit: сохранение доступно всегда (пустой дифф →
                        // просто выход из режима). Обычный edit/send — нужен
                        // текст либо вложения.
                        final canSend =
                            widget.enabled &&
                            !_uploading &&
                            (albumEditing || hasText || _pending.isNotEmpty);
                        return IconButton(
                          icon: Icon(isEditMode ? Icons.check : Icons.send),
                          tooltip: isEditMode
                              ? l.messageComposerSaveTooltip
                              : l.chatScreenSendTooltip,
                          onPressed: canSend ? _submit : null,
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Горизонтальная лента миниатюр отложенных вложений над полем ввода.
/// Каждая — с крестиком удаления (пока не идёт отправка).
class _PendingAttachmentsStrip extends StatelessWidget {
  const _PendingAttachmentsStrip({
    required this.pending,
    this.onRemove,
    this.onEditImage,
  });

  final List<PickedAttachment> pending;
  final void Function(int index)? onRemove;

  /// **Issue #103**: тап по миниатюре КАРТИНКИ открывает редактор.
  ///
  /// Тапом, а не отдельной кнопкой: кнопка на миниатюре 64×64 соседствовала
  /// бы с крестиком удаления, и промах стоил бы потерянного вложения.
  /// Редактор при этом необязателен — большинство фото уходят как есть, и
  /// «отправить без изменений» остаётся одним нажатием на «отправить».
  final void Function(int index)? onEditImage;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      height: 76,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(12, 6, 12, 2),
        itemCount: pending.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final p = pending[i];
          final isImage = p.mimeType.startsWith('image/');
          return Stack(
            // Ключ по имени файла: строка черновика показывает только
            // миниатюру, и без него «файл прикрепился» проверяется лишь
            // счётом безымянных виджетов.
            key: ValueKey('pendingAttachment_${p.originalFilename}'),
            children: [
              GestureDetector(
                onTap: isImage && onEditImage != null
                    ? () => onEditImage!(i)
                    : null,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: SizedBox(
                    width: 64,
                    height: 64,
                    child: isImage
                        ? Image.memory(
                            p.bytes,
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) => _fallback(theme),
                          )
                        : _fallback(theme),
                  ),
                ),
              ),
              // Подсказка, что миниатюру можно открыть: без неё редактор
              // остаётся невидимым — ровно то, на что пожаловался владелец
              // («вставил с айфона, как отредактировать непонятно»).
              if (isImage && onEditImage != null)
                Positioned(
                  bottom: 2,
                  left: 2,
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Colors.black54,
                      shape: BoxShape.circle,
                    ),
                    padding: const EdgeInsets.all(2),
                    child: const Icon(
                      Icons.edit,
                      size: 13,
                      color: Colors.white,
                    ),
                  ),
                ),
              if (onRemove != null)
                Positioned(
                  top: 2,
                  right: 2,
                  child: GestureDetector(
                    onTap: () => onRemove!(i),
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Colors.black54,
                        shape: BoxShape.circle,
                      ),
                      padding: const EdgeInsets.all(2),
                      child: const Icon(
                        Icons.close,
                        size: 15,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _fallback(ThemeData theme) => Container(
    color: theme.colorScheme.surfaceContainerHighest,
    alignment: Alignment.center,
    child: Icon(
      Icons.insert_drive_file_outlined,
      color: theme.colorScheme.onSurfaceVariant,
    ),
  );
}

/// **Редактирование альбома**: лента миниатюр в album-edit-mode — сначала
/// существующие картинки альбома (рендер из `mxc://` через [MxcImageProvider]),
/// потом добавленные картинки-черновики (`bytes`). У каждой крестик удаления;
/// у существующих удаление копит eventId для redact, у новых — убирает из
/// черновика. Последнюю картинку удалить нельзя ([canRemove] == false).
class _AlbumEditAttachmentsStrip extends StatelessWidget {
  const _AlbumEditAttachmentsStrip({
    required this.existing,
    required this.pending,
    required this.thumbnailRpc,
    required this.fullSizeRpc,
    required this.canRemove,
    required this.onRemoveExisting,
    required this.onRemovePending,
  });

  final List<ComposerAlbumImage> existing;
  final List<PickedAttachment> pending;
  final DownloadAttachmentThumbnailRpc? thumbnailRpc;
  final DownloadAttachmentRpc? fullSizeRpc;
  final bool canRemove;
  final void Function(int index)? onRemoveExisting;
  final void Function(int index)? onRemovePending;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      height: 76,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(12, 6, 12, 2),
        itemCount: existing.length + pending.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final isExisting = i < existing.length;
          final Widget thumb;
          final void Function()? onRemove;
          if (isExisting) {
            final img = existing[i];
            final tRpc = thumbnailRpc;
            final fRpc = fullSizeRpc;
            // RPC обязательны для рендера mxc; без них — file-иконка fallback.
            if (tRpc != null && fRpc != null) {
              thumb = Image(
                image: MxcImageProvider(
                  mxcUrl:
                      img.attachment.thumbnailMxcUrl ?? img.attachment.mxcUrl,
                  thumbnailRpc: tRpc,
                  fullSizeRpc: fRpc,
                ),
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => _fallback(theme),
              );
            } else {
              thumb = _fallback(theme);
            }
            final cb = onRemoveExisting;
            onRemove = (canRemove && cb != null) ? () => cb(i) : null;
          } else {
            final p = pending[i - existing.length];
            final pendingIdx = i - existing.length;
            thumb = p.mimeType.startsWith('image/')
                ? Image.memory(
                    p.bytes,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => _fallback(theme),
                  )
                : _fallback(theme);
            final cb = onRemovePending;
            onRemove = (canRemove && cb != null) ? () => cb(pendingIdx) : null;
          }
          return Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: SizedBox(width: 64, height: 64, child: thumb),
              ),
              if (onRemove != null)
                Positioned(
                  top: 2,
                  right: 2,
                  child: GestureDetector(
                    onTap: onRemove,
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Colors.black54,
                        shape: BoxShape.circle,
                      ),
                      padding: const EdgeInsets.all(2),
                      child: const Icon(
                        Icons.close,
                        size: 15,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _fallback(ThemeData theme) => Container(
    color: theme.colorScheme.surfaceContainerHighest,
    alignment: Alignment.center,
    child: Icon(
      Icons.insert_drive_file_outlined,
      color: theme.colorScheme.onSurfaceVariant,
    ),
  );
}

/// Фон чипа над полем ввода и цвет его акцентной черты.
///
/// Чипы висят в самом низу экрана — там, где у glass-палитр как раз самое
/// светлое пятно обоев. Фон `surfaceContainerHighest` полупрозрачный, так
/// что оранжевая черта с оранжевым текстом ложились на оранжевое пятно:
/// ровно «оранжевое по оранжевому» из жалобы владельца. Кладём чип на
/// опорный тон палитры и уже от НЕГО подбираем акцент, сохраняя оттенок
/// (у edit-чипов он намеренно НЕ темовый — им положено отличаться от
/// reply).
({Color plate, Color accent}) _chipColors(ThemeData theme, Color rawAccent) {
  final plate = inkedSurface(
    theme.colorScheme.surfaceContainerHighest,
    theme.extension<NsgMessageBubbleTokens>()?.bubbleInk,
  );
  return (
    plate: plate,
    accent: readableAccent(
      rawAccent,
      plate,
      toward: theme.colorScheme.onSurface,
    ),
  );
}

/// **Редактирование альбома**: индикатор-чип над полем (аналог
/// [_EditDraftChip], но с иконкой мозаики и текстом «Редактирование альбома»).
class _AlbumEditDraftChip extends StatelessWidget {
  const _AlbumEditDraftChip({required this.onCancel});

  final VoidCallback? onCancel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = NsgL10n.of(context);
    final (:plate, :accent) = _chipColors(theme, Colors.orange.shade700);
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 6, 4, 6),
      decoration: BoxDecoration(
        color: plate,
        border: Border(left: BorderSide(color: accent, width: 3)),
      ),
      child: Row(
        children: [
          Icon(Icons.photo_library_outlined, size: 16, color: accent),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              l.composerEditingAlbum,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: accent,
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
            ),
          ),
          if (onCancel != null)
            IconButton(
              icon: const Icon(Icons.close, size: 18),
              tooltip: l.composerCancelEdit,
              onPressed: onCancel,
            ),
        ],
      ),
    );
  }
}

class _ReplyDraftChip extends StatelessWidget {
  const _ReplyDraftChip({
    required this.target,
    required this.senderName,
    required this.onCancel,
  });

  final ChatMessage target;
  final String senderName;
  final VoidCallback? onCancel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = NsgL10n.of(context);
    final (:plate, :accent) = _chipColors(theme, theme.colorScheme.primary);
    final preview = target.body.isNotEmpty
        ? target.body
        : (target.attachment?.originalFilename ?? '');
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 6, 4, 6),
      decoration: BoxDecoration(
        color: plate,
        border: Border(left: BorderSide(color: accent, width: 3)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l.composerReplyingTo(senderName),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: accent,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
                if (preview.isNotEmpty)
                  Text(
                    preview,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                      fontSize: 12,
                    ),
                  ),
              ],
            ),
          ),
          if (onCancel != null)
            IconButton(
              icon: const Icon(Icons.close, size: 18),
              tooltip: l.composerCancelReply,
              onPressed: onCancel,
            ),
        ],
      ),
    );
  }
}

/// **B12**: edit-mode indicator над TextField. Похож по стилю на
/// `_ReplyDraftChip`, но с pencil-иконкой и оранжевой акцентной
/// чертой (отличается визуально от reply-сценария).
class _EditDraftChip extends StatelessWidget {
  const _EditDraftChip({required this.target, required this.onCancel});

  final ChatMessage target;
  final VoidCallback? onCancel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = NsgL10n.of(context);
    final (:plate, :accent) = _chipColors(theme, Colors.orange.shade700);
    final preview = target.body.isNotEmpty
        ? target.body
        : (target.attachment?.originalFilename ?? '');
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 6, 4, 6),
      decoration: BoxDecoration(
        color: plate,
        border: Border(left: BorderSide(color: accent, width: 3)),
      ),
      child: Row(
        children: [
          Icon(Icons.edit_outlined, size: 16, color: accent),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l.composerEditing,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: accent,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
                if (preview.isNotEmpty)
                  Text(
                    preview,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                      fontSize: 12,
                    ),
                  ),
              ],
            ),
          ),
          if (onCancel != null)
            IconButton(
              icon: const Icon(Icons.close, size: 18),
              tooltip: l.composerCancelEdit,
              onPressed: onCancel,
            ),
        ],
      ),
    );
  }
}

class _TypeaheadList extends StatelessWidget {
  const _TypeaheadList({
    required this.filtered,
    required this.totalShown,
    required this.totalAll,
    required this.onPick,
  });

  final List<RoomParticipant> filtered;
  final int totalShown;
  final int totalAll;
  final void Function(RoomParticipant) onPick;

  @override
  Widget build(BuildContext context) {
    final l = NsgL10n.of(context);
    if (filtered.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(12),
        child: Text(
          l.mentionTypeaheadEmpty,
          style: TextStyle(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.6),
            fontStyle: FontStyle.italic,
          ),
        ),
      );
    }
    final showHeader = totalAll > totalShown;
    return ListView(
      shrinkWrap: true,
      children: [
        if (showHeader)
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
            child: Text(
              l.mentionTypeaheadShowingHeader(totalShown, totalAll),
              style: TextStyle(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.6),
                fontSize: 11,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
        for (final p in filtered)
          ListTile(
            dense: true,
            // **TASK69 2A**: аватар вместо обезличенной иконки — участник
            // узнаётся визуально мгновенно (как в Telegram/Slack).
            leading: NsgAvatarImage(
              mxcUrl: p.avatarUrl,
              fallbackName: _participantName(p),
              size: 32,
            ),
            title: Text(
              _participantName(p),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            // **TASK69 2A**: `@username` (публичный handle) вместо полного
            // matrix-id — короче и совпадает с тем, что подставится в текст.
            subtitle: Text(
              _participantHandle(p),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 11),
            ),
            onTap: () => onPick(p),
          ),
      ],
    );
  }

  /// Отображаемое имя участника: displayName → matrix-localpart → matrixId.
  static String _participantName(RoomParticipant p) =>
      p.displayName ?? _matrixLocalpart(p.matrixUserId) ?? p.matrixUserId;

  /// Второй ряд: публичный `@username` (Вариант B); при отсутствии —
  /// matrix-localpart с `@`; иначе полный matrixId.
  static String _participantHandle(RoomParticipant p) {
    final u = p.username;
    if (u != null && u.isNotEmpty) return '@$u';
    final lp = _matrixLocalpart(p.matrixUserId);
    if (lp != null && lp.isNotEmpty) return '@$lp';
    return p.matrixUserId;
  }
}

/// **TASK77 итер.1**: одна строка /-подсказки — команда плюс имя бота,
/// который её объявил (в комнате может быть несколько ботов, и видеть,
/// чью команду выбираешь, важно).
class _BotCommandEntry {
  const _BotCommandEntry({required this.botName, required this.command});

  final String botName;
  final BotCommand command;
}

/// **TASK77 итер.1**: содержимое /-подсказки. Пустым не рисуется — при
/// отсутствии совпадений оверлей вообще не показывается (см.
/// `_syncTypeahead`), поэтому empty-state здесь не нужен.
class _CommandTypeaheadList extends StatelessWidget {
  const _CommandTypeaheadList({required this.entries, required this.onPick});

  final List<_BotCommandEntry> entries;
  final void Function(_BotCommandEntry) onPick;

  @override
  Widget build(BuildContext context) {
    final l = NsgL10n.of(context);
    final theme = Theme.of(context);
    final dimmed = theme.colorScheme.onSurface.withValues(alpha: 0.6);
    return ListView(
      shrinkWrap: true,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
          child: Text(
            l.botCommandsTypeaheadHeader,
            style: TextStyle(
              color: dimmed,
              fontSize: 11,
              fontStyle: FontStyle.italic,
            ),
          ),
        ),
        for (final e in entries)
          ListTile(
            dense: true,
            leading: const Icon(Icons.smart_toy_outlined, size: 24),
            title: Text(
              '/${e.command.command}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Text(
              e.command.description,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 11),
            ),
            // Имя бота — справа и приглушённо: это контекст, а не выбор.
            trailing: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 96),
              child: Text(
                e.botName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.right,
                style: TextStyle(fontSize: 11, color: dimmed),
              ),
            ),
            onTap: () => onPick(e),
          ),
      ],
    );
  }
}

String? _matrixLocalpart(String matrixUserId) {
  if (!matrixUserId.startsWith('@')) return null;
  final colonIdx = matrixUserId.indexOf(':');
  if (colonIdx <= 1) return null;
  return matrixUserId.substring(1, colonIdx);
}

/// **B-voice**: in-composer recording overlay (заменяет text-field).
/// Содержит pulse-индикатор + текст «Запись…» + mm:ss таймер.
/// Real waveform analysis — Phase2 (backlog).
class _RecordingIndicator extends StatefulWidget {
  const _RecordingIndicator({required this.startedAt, required this.textColor});

  final DateTime? startedAt;
  final Color textColor;

  @override
  State<_RecordingIndicator> createState() => _RecordingIndicatorState();
}

class _RecordingIndicatorState extends State<_RecordingIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = NsgL10n.of(context);
    final started = widget.startedAt;
    final elapsed = started != null
        ? DateTime.now().difference(started)
        : Duration.zero;
    final mm = elapsed.inMinutes.remainder(60).toString().padLeft(2, '0');
    final ss = elapsed.inSeconds.remainder(60).toString().padLeft(2, '0');
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      child: Row(
        children: [
          FadeTransition(
            opacity: _pulse,
            child: Icon(
              Icons.fiber_manual_record,
              color: widget.textColor,
              size: 14,
            ),
          ),
          const SizedBox(width: 8),
          Text(l.voiceRecordingHint, style: TextStyle(color: widget.textColor)),
          const SizedBox(width: 12),
          Text(
            '$mm:$ss',
            style: TextStyle(
              color: widget.textColor.withValues(alpha: 0.8),
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}

/// Backspace, когда состояние модификаторов протухло.
///
/// **issue #72.** Уход из окна с зажатым Ctrl (Alt+Tab, копирование в
/// другое приложение) оставляет `HardwareKeyboard` в уверенности, что
/// клавиша нажата, — и штатный `DefaultTextEditingShortcuts` трактует
/// следующий Backspace как «удалить слово». Пользователь видит, как
/// строка исчезает целиком.
///
/// Активатор соглашается ТОЛЬКО когда протухание доказано: фреймворк
/// уверен в модификаторе, нажатия которого композер при фокусе не видел.
/// Если Ctrl держат по-настоящему — активатор молчит, и «удалить слово»
/// работает как положено.
class _StaleModifierBackspace extends ShortcutActivator {
  const _StaleModifierBackspace(this.isStale);

  final bool Function() isStale;

  @override
  Iterable<LogicalKeyboardKey> get triggers => const [
    LogicalKeyboardKey.backspace,
  ];

  @override
  bool accepts(KeyEvent event, HardwareKeyboard state) =>
      event is KeyDownEvent &&
      event.logicalKey == LogicalKeyboardKey.backspace &&
      isStale();

  @override
  String debugDescribeKeys() => 'Backspace (протухшие модификаторы)';
}
