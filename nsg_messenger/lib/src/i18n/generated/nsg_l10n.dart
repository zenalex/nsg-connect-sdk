import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'nsg_l10n_en.dart';
import 'nsg_l10n_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of NsgL10n
/// returned by `NsgL10n.of(context)`.
///
/// Applications need to include `NsgL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/nsg_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: NsgL10n.localizationsDelegates,
///   supportedLocales: NsgL10n.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the NsgL10n.supportedLocales
/// property.
abstract class NsgL10n {
  NsgL10n(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static NsgL10n of(BuildContext context) {
    return Localizations.of<NsgL10n>(context, NsgL10n)!;
  }

  static const LocalizationsDelegate<NsgL10n> delegate = _NsgL10nDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ru'),
  ];

  /// Кнопка/tooltip для повторной попытки в error states (chats list, message bubble после failed send).
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get commonRetry;

  /// Title `CreateChatScreen` + tooltip add-button в `ChatsListScreen` AppBar. Use case: открыть UI создания нового чата (direct по messengerUserId / в будущем поиск по имени).
  ///
  /// In en, this message translates to:
  /// **'New chat'**
  String get commonNewChat;

  /// Banner показывается когда `state == Error` но есть `lastKnown` cache; UI рендерит кэш + это сообщение наверху. См. `ConnectionLostBanner`.
  ///
  /// In en, this message translates to:
  /// **'Connection lost — showing cache'**
  String get commonConnectionLost;

  /// AppBar title для `ChatsListScreen` — главного экрана со списком всех чатов пользователя.
  ///
  /// In en, this message translates to:
  /// **'Chats'**
  String get chatsListTitle;

  /// Empty-state в `ChatsListScreen` когда listRooms() вернул пустой массив (новый юзер без single чата).
  ///
  /// In en, this message translates to:
  /// **'No chats yet'**
  String get chatsListEmpty;

  /// Заголовок error-empty экрана в `ChatsListScreen` когда listRooms() упал И нет lastKnown cache. Сопровождается raw error text + Retry button.
  ///
  /// In en, this message translates to:
  /// **'Failed to load chats'**
  String get chatsListLoadFailed;

  /// Валидация формы в `CreateChatScreen` когда юзер ввёл не-числовой messengerUserId. Локально показывается под полем ввода.
  ///
  /// In en, this message translates to:
  /// **'Enter numeric messengerUserId'**
  String get createChatInvalidId;

  /// Anti-enumeration error из `RoomService.createDirect` (TASK13): peer не существует / в другом tenant / == caller. Показывается без uid-leak.
  ///
  /// In en, this message translates to:
  /// **'User unavailable'**
  String get createChatPeerUnavailable;

  /// Help-text в `CreateChatScreen` объясняющий MVP scope (только direct по числовому id; имя/handle search в TASK42).
  ///
  /// In en, this message translates to:
  /// **'Direct chat by messengerUserId. Name search — TASK42.'**
  String get createChatHelp;

  /// Submit-button в `CreateChatScreen` форме.
  ///
  /// In en, this message translates to:
  /// **'Create direct chat'**
  String get createChatSubmit;

  /// Empty-state в `ChatScreen` когда room новая, history-pagination вернула 0 messages.
  ///
  /// In en, this message translates to:
  /// **'No messages yet — write the first one'**
  String get chatScreenEmpty;

  /// Заголовок error-empty в `ChatScreen` когда listMessages() упал на init без lastKnown.
  ///
  /// In en, this message translates to:
  /// **'Failed to load messages'**
  String get chatScreenLoadFailed;

  /// Tooltip плавающей кнопки-стрелки в `ChatScreen` (issue #59): появляется, когда пользователь ушёл вверх по истории; тап возвращает к самому свежему сообщению.
  ///
  /// In en, this message translates to:
  /// **'To the latest message'**
  String get chatJumpToLatestTooltip;

  /// TASK86: плашка-разделитель даты в ленте (и «липкая» дата при скролле) для сообщений сегодняшнего локального дня.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get chatDateSeparatorToday;

  /// TASK86: плашка-разделитель даты в ленте (и «липкая» дата при скролле) для сообщений вчерашнего локального дня.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get chatDateSeparatorYesterday;

  /// Placeholder в `MessageComposer` TextField — подсказка пользователю что писать.
  ///
  /// In en, this message translates to:
  /// **'Message…'**
  String get chatScreenSendHint;

  /// Tooltip send-button (paper-plane icon) в `MessageComposer`. Активен только при non-empty composer + state==Ready.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get chatScreenSendTooltip;

  /// Fallback name в `RoomSummaryTile` когда `RoomSummary.name == null` (group без явного имени, direct без participants info).
  ///
  /// In en, this message translates to:
  /// **'(no name)'**
  String get roomSummaryNoName;

  /// Fallback subtitle в `RoomSummaryTile` когда `lastMessagePreview == null` (комната создана но никто не написал).
  ///
  /// In en, this message translates to:
  /// **'No messages'**
  String get roomSummaryNoMessages;

  /// issue #57: заголовок подтверждения перед отправкой текста, который не влезает в одно сообщение.
  ///
  /// In en, this message translates to:
  /// **'Long text'**
  String get composerSplitTitle;

  /// issue #57: спрашиваем ТОЛЬКО когда частей больше трёх — до трёх шлём молча, иначе диалог мешает обычной работе.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Will be sent as {count} message} other{Will be sent as {count} messages}}'**
  String composerSplitBody(int count);

  /// issue #57: подтверждение отправки несколькими сообщениями.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get composerSplitConfirm;

  /// issue #57: правка — это ОДНО событие, разбить её нельзя. Раньше хвост молча отсекался; теперь правка не применяется, а текст остаётся в поле.
  ///
  /// In en, this message translates to:
  /// **'The edit exceeds the {limit}-character limit — shorten it'**
  String composerEditTooLong(int limit);

  /// issue #83: Ctrl+V с картинкой в буфере не смог её прочитать. Раньше композер выходил молча — пользователь видел пустое поле и решил, что фото нельзя отправить без комментария, хотя картинка просто не прикрепилась. Показывается ТОЛЬКО когда картинка в буфере действительно была; обычная вставка текста идёт тем же кодом и остаётся беззвучной.
  ///
  /// In en, this message translates to:
  /// **'Could not paste the image from the clipboard. Save it to a file and attach it with the paperclip.'**
  String get composerPasteImageFailed;

  /// Общее действие «отменить» в снекбарах.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get commonUndo;

  /// Cancel-button в confirm-диалогах. TASK42: leave-confirm + future destructive actions.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// TASK42 Chunk 2: header в bottom-sheet который открывается на long-press `RoomSummaryTile`. Показывает available actions (mute/archive/leave).
  ///
  /// In en, this message translates to:
  /// **'Chat actions'**
  String get roomActionSheetTitle;

  /// TASK42: action в room-action-sheet. Открывает submenu с durations (1h/8h/1d/1w/forever).
  ///
  /// In en, this message translates to:
  /// **'Mute'**
  String get roomActionMute;

  /// TASK42: action в room-action-sheet, видна когда `room.muted == true`. Сразу делает unmute (без submenu).
  ///
  /// In en, this message translates to:
  /// **'Unmute'**
  String get roomActionUnmute;

  /// TASK42: mute-duration option (1 час).
  ///
  /// In en, this message translates to:
  /// **'1 hour'**
  String get roomActionMuteFor1Hour;

  /// TASK42: mute-duration option (8 часов, типичная workday/sleep).
  ///
  /// In en, this message translates to:
  /// **'8 hours'**
  String get roomActionMuteFor8Hours;

  /// TASK42: mute-duration option (24 часа).
  ///
  /// In en, this message translates to:
  /// **'1 day'**
  String get roomActionMuteFor1Day;

  /// TASK42: mute-duration option (7 дней, типичный отпуск short).
  ///
  /// In en, this message translates to:
  /// **'1 week'**
  String get roomActionMuteFor1Week;

  /// TASK42: mute-duration option, использует `kMuteForever` sentinel (`DateTime.utc(9999, 1, 1)`). Без timer-а unmute, юзер должен явно нажать Unmute.
  ///
  /// In en, this message translates to:
  /// **'Forever'**
  String get roomActionMuteForever;

  /// TASK42: title secondary bottom-sheet с mute-durations (когда юзер выбрал Mute из главного sheet-а).
  ///
  /// In en, this message translates to:
  /// **'Mute until'**
  String get roomActionMuteUntilTitle;

  /// issue #253: закрепить чат наверху списка (room-action-sheet).
  ///
  /// In en, this message translates to:
  /// **'Pin to top'**
  String get roomActionPin;

  /// issue #253: открепить чат.
  ///
  /// In en, this message translates to:
  /// **'Unpin'**
  String get roomActionUnpin;

  /// issue #253: закреплённых чатов уже максимум.
  ///
  /// In en, this message translates to:
  /// **'You can pin up to {limit} chats. Unpin one to pin another.'**
  String roomPinLimitSnack(int limit);

  /// TASK42: action в room-action-sheet. Скрывает чат с active-tab. Restore через unarchive в archived-tab.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get roomActionArchive;

  /// TASK42: action в room-action-sheet, видна когда `room.archived == true`. Restore back to active list.
  ///
  /// In en, this message translates to:
  /// **'Unarchive'**
  String get roomActionUnarchive;

  /// #188: action в room-action-sheet — пометить чат прочитанным, не открывая его. Показывается, только когда есть непрочитанные.
  ///
  /// In en, this message translates to:
  /// **'Mark as read'**
  String get roomActionMarkRead;

  /// TASK75: action в room-action-sheet для support-комнат. Оператор скрывает чат у себя до следующего сообщения заявителя (тикет не закрывается).
  ///
  /// In en, this message translates to:
  /// **'Close (until reply)'**
  String get roomActionDismissSupport;

  /// Support chat action: the bot asked for a human; operator hands the chat back to the bot.
  ///
  /// In en, this message translates to:
  /// **'Return to bot'**
  String get roomActionReturnToBot;

  /// TASK42: destructive action в room-action-sheet. Покидает Matrix room + удаляет local membership. Открывает confirm-dialog.
  ///
  /// In en, this message translates to:
  /// **'Leave chat'**
  String get roomActionLeave;

  /// TASK42: title confirm-dialog для leaveRoom. Destructive action, требует явного OK.
  ///
  /// In en, this message translates to:
  /// **'Leave chat?'**
  String get roomActionLeaveConfirmTitle;

  /// TASK42: body leave-confirm-dialog. Объясняет что other participants получат membershipLeft event.
  ///
  /// In en, this message translates to:
  /// **'You will be removed from the conversation. Other participants will see that you left.'**
  String get roomActionLeaveConfirmBody;

  /// TASK42: snackbar когда mute/archive/leave RPC упал. Optimistic-update reverted, юзеру предлагается retry.
  ///
  /// In en, this message translates to:
  /// **'Action failed — try again'**
  String get roomActionFailedSnack;

  /// TASK42: tooltip overflow-menu button в `ChatsListScreen` AppBar (3 dots → Active/Archived/All).
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get chatsListFilterMenuTooltip;

  /// TASK42: PopupMenuItem `ChatsListFilter.active` (default — server-side filter `includeArchived=false`).
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get chatsListFilterActive;

  /// TASK42: PopupMenuItem `ChatsListFilter.archived` (server возвращает все, SDK post-filter `r.archived`).
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get chatsListFilterArchived;

  /// TASK42: PopupMenuItem `ChatsListFilter.all` (debug / power-user — без post-filter, видны и active и archived вместе).
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get chatsListFilterAll;

  /// TASK42 Chunk 3: tooltip search-icon в `ChatsListScreen` AppBar. На tap activates inline TextField mode.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get chatsListSearchTooltip;

  /// TASK42 Chunk 3: placeholder в search TextField. ILIKE на Room.name, server-side; 300ms debounce.
  ///
  /// In en, this message translates to:
  /// **'Search chats…'**
  String get chatsListSearchHint;

  /// TASK42 Chunk 3: tooltip clear-button (X icon) в search TextField. На tap reset query → refresh без search-параметра.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get chatsListSearchClearTooltip;

  /// TASK42 Chunk 3: empty-state в `ChatsListScreen` когда search вернул 0 results (отдельно от `chatsListEmpty` который для no-search empty).
  ///
  /// In en, this message translates to:
  /// **'No matches'**
  String get chatsListSearchEmpty;

  /// TASK42 Chunk 3: tooltip product-filter dropdown в `ChatsListScreen` AppBar. Виден только в standalone-mode когда `availableProducts.length > 1`.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get chatsListProductFilterTooltip;

  /// TASK42 Chunk 3: PopupMenuItem `productFilter == null` — снимает product filter, показывает rooms из всех products.
  ///
  /// In en, this message translates to:
  /// **'All products'**
  String get chatsListProductFilterAll;

  /// TASK44 фаза 1: подпись папки-таба «Все» (плоский список) в полосе авто-папок над списком чатов (Telegram-style).
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get chatsListFolderAll;

  /// TASK44 фаза 1: подпись папки-таба «Личные» — комнаты без привязки к продукту (direct / обычные группы).
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get chatsListFolderPersonal;

  /// TASK44 фаза 1: fallback-подпись продуктовой папки, когда `Product.displayName`/`externalKey` недоступны (getAvailableProducts ещё не загружен или продукт не вернулся). Подставляется `productId`.
  ///
  /// In en, this message translates to:
  /// **'Product {productId}'**
  String chatsListFolderProductFallback(int productId);

  /// TASK44 фаза 1.5: subtitle строки-папки, когда у самого свежего чата папки нет превью — показываем число чатов в папке.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} chat} other{{count} chats}}'**
  String chatsListFolderRoomCount(int count);

  /// TASK44 фаза 1: заголовок секции support-комнат (`RoomType.support`) внутри продуктовой папки. Support-чаты выносятся вверх отдельной секцией.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get chatsListFolderSupportSection;

  /// TASK44 фаза 1: заголовок секции остальных (не-support) комнат внутри продуктовой папки, когда над ними есть секция Support.
  ///
  /// In en, this message translates to:
  /// **'Chats'**
  String get chatsListFolderOtherSection;

  /// #5666: заголовок секции командных комнат в embeddedProduct («Мои чаты»).
  ///
  /// In en, this message translates to:
  /// **'Teams'**
  String get chatsListFolderTeamSection;

  /// #5666: заголовок секции турнирных комнат в embeddedProduct («Мои чаты»).
  ///
  /// In en, this message translates to:
  /// **'Tournaments'**
  String get chatsListFolderTournamentSection;

  /// #5666: fallback-заголовок секции прочих комнат в embeddedProduct («Мои чаты»).
  ///
  /// In en, this message translates to:
  /// **'Other chats'**
  String get chatsListFolderOtherChatsSection;

  /// TASK75: имя агрегатной папки-строки «Поддержка» в корне списка чатов (операторский инбокс). Раньше FolderRow рисовал её как «Product 0» — у агрегатной папки нет productId.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get chatsListFolderSupport;

  /// TASK62: fallback-имя пользовательской папки, если `customName` почему-то пуст.
  ///
  /// In en, this message translates to:
  /// **'Folder'**
  String get chatsListFolderCustom;

  /// TASK68: название раздела «Избранное» — набор self-чатов (комнат с единственным участником, аналог Telegram Saved Messages). Заголовок папки-строки и drill-in экрана.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get savedChatsTitle;

  /// TASK68: кнопка создания нового именованного раздела «Избранного» («заметки», «файлообмен», ...).
  ///
  /// In en, this message translates to:
  /// **'New section'**
  String get savedChatsCreateAction;

  /// TASK68: подсказка в поле ввода имени нового раздела «Избранного».
  ///
  /// In en, this message translates to:
  /// **'Section name'**
  String get savedChatsCreateHint;

  /// TASK68: пустое состояние раздела «Избранное» — объясняет главный сценарий (передать что-то на другое устройство).
  ///
  /// In en, this message translates to:
  /// **'Send yourself notes, files and links — they sync across all your devices.'**
  String get savedChatsEmpty;

  /// TASK68: сервер отказал по потолку числа self-чатов (код saved_chat_limit).
  ///
  /// In en, this message translates to:
  /// **'Section limit reached ({limit}). Delete an unused one first.'**
  String savedChatsLimitReached(int limit);

  /// TASK68: сервер отказал из-за дубля имени раздела (код saved_chat_name_taken).
  ///
  /// In en, this message translates to:
  /// **'A section with this name already exists.'**
  String get savedChatsNameTaken;

  /// TASK68: строка настроек комнаты — TTL автоочистки сообщений раздела «Избранного».
  ///
  /// In en, this message translates to:
  /// **'Auto-delete messages'**
  String get autoCleanupTitle;

  /// TASK68: подпись под настройкой автоочистки. Ключевая гарантия §5 ТЗ: закреплённое переживает свип, это и есть способ защитить важное.
  ///
  /// In en, this message translates to:
  /// **'Pinned messages are never deleted'**
  String get autoCleanupHint;

  /// TASK68: вариант «не удалять» в выборе TTL автоочистки (autoCleanupTtlSeconds == null).
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get autoCleanupOff;

  /// TASK68: пресет TTL автоочистки в днях (1 / 7 / 30).
  ///
  /// In en, this message translates to:
  /// **'{days, plural, one{After {days} day} other{After {days} days}}'**
  String autoCleanupAfterDays(int days);

  /// TASK19 Chunk 3: header в bottom-sheet который открывается на tap-on-paperclip-icon в `MessageComposer`. Показывает доступные source-ы attachment (camera/gallery). file_picker — Phase2.
  ///
  /// In en, this message translates to:
  /// **'Attach'**
  String get attachActionSheetTitle;

  /// TASK19 Chunk 3: action в attach bottom-sheet — открывает camera через image_picker.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get attachActionCamera;

  /// TASK19 Chunk 3: action в attach bottom-sheet — открывает photo gallery через image_picker.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get attachActionGallery;

  /// Issue #54 п.2: тот же action что attachActionGallery, но на desktop/web — там нет «галереи», есть обычный диалог выбора файла с фильтром по картинкам.
  ///
  /// In en, this message translates to:
  /// **'Image'**
  String get attachActionImage;

  /// Issue #54 п.2: action в attach bottom-sheet — выбор ПРОИЗВОЛЬНОГО файла (документ/архив/видео) через file_picker.
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get attachActionFile;

  /// Issue #54 п.2: snackbar о файлах, отвергнутых клиентским лимитом kMaxAttachmentBytes. Показывается вместо молчаливого отброса — иначе пользователю кажется, что файл потерялся.
  ///
  /// In en, this message translates to:
  /// **'Too large (limit 50 MB), not attached: {names}'**
  String attachFileTooLarge(String names);

  /// TASK19 Chunk 3: snackbar когда upload через `messenger.uploadAttachment` упал (network / server reject mime). UI revert composer state.
  ///
  /// In en, this message translates to:
  /// **'Upload failed — try again'**
  String get attachUploadFailed;

  /// Issue #54: server rejected the attachment (AttachmentRejectReason.unsupportedType). Раньше такой реджект был НЕВИДИМ — сообщение просто получало красный «!» без объяснения.
  ///
  /// In en, this message translates to:
  /// **'Can\'t send “{filename}” — this file type isn\'t supported'**
  String attachRejectedType(String filename);

  /// Issue #54: реджект по extension-blacklist (AttachmentRejectReason.blockedExtension) — .exe/.apk/.msi и т.п.
  ///
  /// In en, this message translates to:
  /// **'Can\'t send “{filename}” — executable files aren\'t allowed'**
  String attachRejectedExecutable(String filename);

  /// Issue #54: реджект по size cap (AttachmentRejectReason.tooLarge). `maxMb` — лимит, который нарушен (50 для image/file, 100 для video).
  ///
  /// In en, this message translates to:
  /// **'Can\'t send “{filename}” — the file is larger than {maxMb} MB'**
  String attachRejectedTooLarge(String filename, int maxMb);

  /// issue #69: пункт листа действий по файловому вложению — показать текст внутри приложения (.md/.txt/.json и пр.).
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get fileActionPreview;

  /// issue #69: отдать файл ОС (desktop — url_launcher по file://; mobile/web — системный share sheet).
  ///
  /// In en, this message translates to:
  /// **'Open in external app'**
  String get fileActionOpenExternal;

  /// issue #69: сохранить вложение (desktop — каталог «Загрузки»; mobile/web — системный sheet).
  ///
  /// In en, this message translates to:
  /// **'Save to disk'**
  String get fileActionSave;

  /// issue #146/#169: кнопка в снекбаре после сохранения — открыть каталог загрузок в файловом менеджере.
  ///
  /// In en, this message translates to:
  /// **'Open folder'**
  String get fileShowInFolder;

  /// issue #69: snackbar после сохранения на десктопе — показываем полный путь, иначе файл «исчезает».
  ///
  /// In en, this message translates to:
  /// **'Saved: {path}'**
  String fileSavedTo(String path);

  /// issue #69: ОС отказалась открывать файл (нет ассоциации с расширением) — это не сбой загрузки.
  ///
  /// In en, this message translates to:
  /// **'No app to open \"{filename}\"'**
  String fileNoHandler(String filename);

  /// Issue #89: tooltip of the file-preview toggle when lines are NOT wrapped — pressing it turns wrapping on.
  ///
  /// In en, this message translates to:
  /// **'Wrap lines'**
  String get filePreviewWrapOn;

  /// Issue #89: tooltip of the same toggle when lines ARE wrapped — pressing it switches back to horizontal scrolling (tables, logs, code keep their alignment).
  ///
  /// In en, this message translates to:
  /// **'Do not wrap lines'**
  String get filePreviewWrapOff;

  /// issue #69: не удалось загрузить/открыть вложение (сеть, сервер, права).
  ///
  /// In en, this message translates to:
  /// **'Could not open the file'**
  String get fileOpenFailed;

  /// TASK19 Chunk 3: fallback в `_FileRow` когда `AttachmentRef.originalFilename == ''` (defensive — server обычно non-empty).
  ///
  /// In en, this message translates to:
  /// **'Unnamed file'**
  String get attachUnnamedFallback;

  /// TASK19 Chunk 3: tooltip paperclip-icon в `MessageComposer`. Tap открывает `showAttachmentPicker` bottom-sheet.
  ///
  /// In en, this message translates to:
  /// **'Attach file'**
  String get attachTooltip;

  /// B-voice: tooltip microphone-кнопки в `MessageComposer`. Showed когда text field empty + onSendAttachment != null.
  ///
  /// In en, this message translates to:
  /// **'Hold to record'**
  String get voiceRecordTooltip;

  /// B-voice: indicator в composer-е во время записи (заменяет text field). Сопровождается mm:ss таймером.
  ///
  /// In en, this message translates to:
  /// **'Recording…'**
  String get voiceRecordingHint;

  /// B-voice: snackbar text когда юзер отпустил mic-button раньше 1 секунды. Запись отменяется.
  ///
  /// In en, this message translates to:
  /// **'Recording too short'**
  String get voiceRecordTooShort;

  /// B-voice: snackbar text когда AudioRecorder.hasPermission() вернул false. Юзер должен дать доступ через OS settings.
  ///
  /// In en, this message translates to:
  /// **'Microphone permission denied'**
  String get voiceRecordPermissionDenied;

  /// B-voice: generic snackbar text при ошибке start/stop record (нет mic, codec не поддержан, etc.).
  ///
  /// In en, this message translates to:
  /// **'Recording failed'**
  String get voiceRecordError;

  /// TASK37 Chunk 2: header bottom-sheet который открывается на long-press `MessageBubble`. Items: Edit / Delete / Copy.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get messageActionSheetTitle;

  /// TASK37: edit action в message bottom-sheet. Visible только для own + non-deleted messages.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get messageActionEdit;

  /// TASK37: delete action. Visible только для own + non-deleted messages. Destructive — confirm dialog.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get messageActionDelete;

  /// TASK37: copy text action. Always-enabled (Q4 sign-off). Использует Clipboard.setData.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get messageActionCopy;

  /// TASK37: title input dialog для edit. Open после Edit action в bottom-sheet.
  ///
  /// In en, this message translates to:
  /// **'Edit message'**
  String get messageActionEditDialogTitle;

  /// TASK37: save-button в edit dialog. Disabled когда `body.trim().isEmpty` (Q5 client-side validation).
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get messageActionEditSave;

  /// TASK37: title destructive confirm dialog для delete.
  ///
  /// In en, this message translates to:
  /// **'Delete message?'**
  String get messageActionDeleteConfirmTitle;

  /// TASK37: body confirm dialog. Объясняет что delete = visible to all participants (Telegram «delete for everyone» semantics).
  ///
  /// In en, this message translates to:
  /// **'This action cannot be undone. The message will be removed for everyone in the chat.'**
  String get messageActionDeleteConfirmBody;

  /// TASK37: snackbar когда editMessage RPC упал (network / server reject). Optimistic-update reverted.
  ///
  /// In en, this message translates to:
  /// **'Edit failed — try again'**
  String get messageEditFailed;

  /// TASK37: snackbar когда deleteMessage RPC упал. Optimistic-tombstone reverted.
  ///
  /// In en, this message translates to:
  /// **'Delete failed — try again'**
  String get messageDeleteFailed;

  /// TASK37: italic tombstone placeholder в bubble когда `deletedAt != null`. Telegram-style soft-delete UX.
  ///
  /// In en, this message translates to:
  /// **'Message deleted'**
  String get messageDeletedPlaceholder;

  /// TASK37: small label рядом с timestamp в bubble когда `editedAt != null`. Не показывает diff/history (Phase2).
  ///
  /// In en, this message translates to:
  /// **'edited'**
  String get messageEditedBadge;

  /// Кнопка под обрезанным длинным сообщением — раскрывает полный текст inline.
  ///
  /// In en, this message translates to:
  /// **'Show more'**
  String get messageShowMore;

  /// TASK37: snackbar после Copy action — feedback что text put в clipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get messageCopiedSnack;

  /// TASK16-A: action sheet item для reply на сообщение. Hidden для tombstone.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get messageActionReply;

  /// TASK69 2C: action sheet item — reply на сообщение + @упоминание автора в композере. Visible только в группах для чужих сообщений.
  ///
  /// In en, this message translates to:
  /// **'Reply with mention'**
  String get messageActionReplyWithMention;

  /// TASK69 2C: пункт «Упомянуть» в шите по тапу на аватар участника (group peer-bubble). Вставляет @имя в композер.
  ///
  /// In en, this message translates to:
  /// **'Mention'**
  String get mentionParticipantAction;

  /// F2 ч.1: заголовок шита полного emoji-picker-а для реакций.
  ///
  /// In en, this message translates to:
  /// **'Choose a reaction'**
  String get emojiPickerTitle;

  /// Issue #85: заголовок того же шита, когда его открыли из композера для вставки эмодзи в текст. Отличается от emojiPickerTitle только словом: «Выберите реакцию» над панелью, из которой набирают сообщение, сбивает с толку.
  ///
  /// In en, this message translates to:
  /// **'Choose an emoji'**
  String get emojiInsertPickerTitle;

  /// Issue #85: подсказка кнопки эмодзи в композере. Кнопка есть только там, где нет экранной клавиатуры со своими эмодзи (десктоп и веб на десктопе).
  ///
  /// In en, this message translates to:
  /// **'Emoji'**
  String get emojiInsertTooltip;

  /// issue #151: вкладка «Эмодзи» в панели вставки. Появляется только рядом со вкладкой стикеров — без неё панель одна и заголовок у неё свой.
  ///
  /// In en, this message translates to:
  /// **'Emoji'**
  String get stickerTabEmoji;

  /// issue #151: вкладка «Стикеры» в панели вставки.
  ///
  /// In en, this message translates to:
  /// **'Stickers'**
  String get stickerTabStickers;

  /// issue #151: у человека нет ни одного своего набора.
  ///
  /// In en, this message translates to:
  /// **'You have no stickers yet'**
  String get stickerPacksEmpty;

  /// issue #151: список наборов не загрузился (сеть/сервер). Рядом — кнопка «Повторить» (commonRetry).
  ///
  /// In en, this message translates to:
  /// **'Could not load stickers'**
  String get stickerPacksLoadFailed;

  /// issue #151: заголовок экрана управления наборами. Он же — надпись кнопки, ведущей на него из пикера.
  ///
  /// In en, this message translates to:
  /// **'My stickers'**
  String get stickerPacksTitle;

  /// issue #151: подсказка на пустом экране управления. На пустой ВКЛАДКЕ пикера её нет — там короткое stickerPacksEmpty и кнопка.
  ///
  /// In en, this message translates to:
  /// **'Create a pack and put your own images in it — PNG, WebP or GIF.'**
  String get stickerPacksNoneHint;

  /// issue #151: создать набор.
  ///
  /// In en, this message translates to:
  /// **'New pack'**
  String get stickerPackCreate;

  /// issue #151: поле имени набора.
  ///
  /// In en, this message translates to:
  /// **'Pack name'**
  String get stickerPackNameHint;

  /// issue #151: переименовать набор.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get stickerPackRename;

  /// issue #151: удалить набор.
  ///
  /// In en, this message translates to:
  /// **'Delete pack'**
  String get stickerPackDelete;

  /// issue #151: подтверждение удаления набора. Стикеры уходят вместе с ним — об этом сказано прямо.
  ///
  /// In en, this message translates to:
  /// **'Delete “{name}” together with its stickers?'**
  String stickerPackDeleteConfirm(String name);

  /// issue #151: добавить картинку в набор.
  ///
  /// In en, this message translates to:
  /// **'Add sticker'**
  String get stickerAdd;

  /// issue #151: поле имени стикера (без двоеточий).
  ///
  /// In en, this message translates to:
  /// **'Sticker name'**
  String get stickerNameHint;

  /// issue #151: правило имени. Полный отказ приходит с сервера готовым текстом — здесь только подсказка ДО отправки.
  ///
  /// In en, this message translates to:
  /// **'Lowercase latin letters, digits and underscore'**
  String get stickerNameHelp;

  /// issue #151: подтверждение удаления стикера.
  ///
  /// In en, this message translates to:
  /// **'Delete sticker :{alias}:?'**
  String stickerDeleteConfirm(String alias);

  /// issue #151: кнопка подтверждения удаления.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get stickerDelete;

  /// issue #151: кнопка подтверждения в диалогах имени.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get stickerSave;

  /// issue #151: действие не удалось по причине, которую сервер не объяснил (сеть, 500). Отказы политики приходят готовым текстом в StickerRejectedException.detail и показываются как есть.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again'**
  String get stickerActionFailed;

  /// F2 ч.1: категория эмодзи — смайлы.
  ///
  /// In en, this message translates to:
  /// **'Smileys & emotion'**
  String get emojiCategorySmileys;

  /// F2 ч.1: категория эмодзи — жесты.
  ///
  /// In en, this message translates to:
  /// **'Gestures & people'**
  String get emojiCategoryGestures;

  /// F2 ч.1: категория эмодзи — сердца.
  ///
  /// In en, this message translates to:
  /// **'Hearts & symbols'**
  String get emojiCategoryHearts;

  /// F2 ч.1: категория эмодзи — животные.
  ///
  /// In en, this message translates to:
  /// **'Animals & nature'**
  String get emojiCategoryAnimals;

  /// F2 ч.1: категория эмодзи — еда.
  ///
  /// In en, this message translates to:
  /// **'Food & drink'**
  String get emojiCategoryFood;

  /// F2 ч.1: категория эмодзи — активности.
  ///
  /// In en, this message translates to:
  /// **'Activity & objects'**
  String get emojiCategoryActivity;

  /// F2 ч.1: категория эмодзи — символы.
  ///
  /// In en, this message translates to:
  /// **'Symbols'**
  String get emojiCategorySymbols;

  /// TASK38: action sheet item — создать задачу во внешнем трекере из сообщения. Visible только если taskIntegrationEnabled.
  ///
  /// In en, this message translates to:
  /// **'Create task'**
  String get messageActionCreateTask;

  /// TASK38: snackbar после успешного createTaskFromMessage. taskKey = externalTaskKey ?? externalTaskId.
  ///
  /// In en, this message translates to:
  /// **'Task {taskKey} created'**
  String taskCreatedSnack(String taskKey);

  /// TASK38: snackbar когда createTaskFromMessage RPC упал (network / server reject).
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t create task'**
  String get taskCreateFailed;

  /// TASK38: snackbar при TaskIntegrationNotConfiguredException — интеграция выключена для tenant-а.
  ///
  /// In en, this message translates to:
  /// **'Task integration is not configured'**
  String get taskIntegrationDisabled;

  /// TASK16-A: header reply quote chip над composer-ом. {name} — displayName того, кому отвечаем (либо matrixUserId fallback).
  ///
  /// In en, this message translates to:
  /// **'Replying to {name}'**
  String composerReplyingTo(String name);

  /// TASK16-A: tooltip close-X кнопки в reply quote chip composer-а.
  ///
  /// In en, this message translates to:
  /// **'Cancel reply'**
  String get composerCancelReply;

  /// B12: header edit-mode indicator chip над composer-ом (вместо reply-chip когда композер в edit-mode).
  ///
  /// In en, this message translates to:
  /// **'Editing'**
  String get composerEditing;

  /// Album-edit indicator chip над composer-ом: редактируется весь альбом (картинки + подпись), а не одиночное сообщение.
  ///
  /// In en, this message translates to:
  /// **'Editing album'**
  String get composerEditingAlbum;

  /// B19: text-selection context-menu action — wrap selection in **bold** markdown.
  ///
  /// In en, this message translates to:
  /// **'Bold'**
  String get composerFormatBold;

  /// issue #70: пункт меню выделения — оформить как код. Однострочное выделение даёт inline-код, многострочное — блок ```: имя переменной посреди фразы не должно рвать абзац, а вставка из редактора обязана сохранить отступы.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get composerFormatCode;

  /// B19: text-selection context-menu action — wrap selection in _italic_ markdown.
  ///
  /// In en, this message translates to:
  /// **'Italic'**
  String get composerFormatItalic;

  /// B12: tooltip close-X кнопки в edit-indicator chip композер-а.
  ///
  /// In en, this message translates to:
  /// **'Cancel edit'**
  String get composerCancelEdit;

  /// B12: tooltip send-button когда композер в edit-mode (иконка Icons.check вместо Icons.send).
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get messageComposerSaveTooltip;

  /// B9 typing indicator footer над composer-ом: 1 peer печатает. {name} — displayName.
  ///
  /// In en, this message translates to:
  /// **'{name} is typing…'**
  String typingSingle(String name);

  /// B9: 2 peers печатают.
  ///
  /// In en, this message translates to:
  /// **'{name1} and {name2} are typing…'**
  String typingPair(String name1, String name2);

  /// Тот же индикатор, что typingSingle, но печатающий — бот/агент. Другой глагол, потому что агент думает минутами и всё это время шлёт m.typing: «печатает…» десять минут подряд читается как зависание.
  ///
  /// In en, this message translates to:
  /// **'{name} is thinking…'**
  String typingSingleBot(String name);

  /// 2+ печатающих, и хотя бы один из них — бот. Глагол нейтральный: «печатают» соврало бы про бота, «анализируют» — про человека. Имена не перечисляем — в строку списка чатов не влезет.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} participant is preparing a reply…} other{{count} participants are preparing a reply…}}'**
  String typingManyMixed(int count);

  /// B15: dialog title for room rename.
  ///
  /// In en, this message translates to:
  /// **'Rename chat'**
  String get roomRenameTitle;

  /// B15: TextField hint inside rename dialog.
  ///
  /// In en, this message translates to:
  /// **'New chat name'**
  String get roomRenameHint;

  /// B15: confirm button in rename dialog.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get roomRenameSave;

  /// B15: cancel button in rename dialog.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get roomRenameCancel;

  /// B15: snackbar после server reject (InsufficientPowerException / network).
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t rename the chat — try again or check your role'**
  String get roomRenameFailed;

  /// Group read-receipts bottom-sheet title.
  ///
  /// In en, this message translates to:
  /// **'Seen by'**
  String get readReceiptsSheetTitle;

  /// Section header listing peers who have read.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get readReceiptsSectionRead;

  /// Section header listing peers who haven't read yet.
  ///
  /// In en, this message translates to:
  /// **'Not read'**
  String get readReceiptsSectionUnread;

  /// Shown in the sheet for groups > 25 participants — only count, no per-user breakdown.
  ///
  /// In en, this message translates to:
  /// **'Detailed read list is only available for groups of up to 25 members. {count} of {total} have read.'**
  String readReceiptsLargeGroupHint(int count, int total);

  /// Sheet placeholder when peer read count is zero.
  ///
  /// In en, this message translates to:
  /// **'No one has read yet'**
  String get readReceiptsNobodyRead;

  /// Compact label on bubble for group read count next to eye icon.
  ///
  /// In en, this message translates to:
  /// **'{count}'**
  String readReceiptsCountLabel(int count);

  /// Destructive button label in GroupSettingsScreen — owner kicks everyone and leaves.
  ///
  /// In en, this message translates to:
  /// **'Delete group'**
  String get groupDissolveAction;

  /// Confirm dialog title for group dissolve.
  ///
  /// In en, this message translates to:
  /// **'Delete group «{name}»?'**
  String groupDissolveConfirmTitle(String name);

  /// Confirm dialog body for group dissolve.
  ///
  /// In en, this message translates to:
  /// **'All members will be removed and the chat will close. This cannot be undone.'**
  String get groupDissolveConfirmBody;

  /// Progress snackbar while loop of kickUser+leaveRoom is running.
  ///
  /// In en, this message translates to:
  /// **'Deleting group…'**
  String get groupDissolveProgress;

  /// Snackbar when one or more kick calls failed; some members may remain.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t fully delete — try again. Members removed: {kicked} of {total}.'**
  String groupDissolveFailed(int kicked, int total);

  /// Snackbar after successful dissolve.
  ///
  /// In en, this message translates to:
  /// **'Group deleted'**
  String get groupDissolveSuccess;

  /// B9: 3+ peers печатают — заменяем именами на счётчик чтобы не растягивать footer.
  ///
  /// In en, this message translates to:
  /// **'{count} people are typing…'**
  String typingManyCount(int count);

  /// TASK16-A: placeholder в bubble reply chip когда target lookup в state.messages дал cache miss (pre-paginated либо not-yet-loaded).
  ///
  /// In en, this message translates to:
  /// **'Original message unavailable'**
  String get replyChipUnavailable;

  /// TASK16-A: empty-state в @-typeahead overlay когда query фильтрует все participants.
  ///
  /// In en, this message translates to:
  /// **'No matches'**
  String get mentionTypeaheadEmpty;

  /// TASK16-A: header в @-typeahead когда total participants > 30 (TASK13 cap). Сейчас участников много, видно top 30; Phase2 RPC search.
  ///
  /// In en, this message translates to:
  /// **'Showing {shown} of {total}'**
  String mentionTypeaheadShowingHeader(int shown, int total);

  /// TASK77 итер.1: header в /-typeahead композера — объясняет, что это объявленные ботами комнаты slash-команды, а не автодополнение текста.
  ///
  /// In en, this message translates to:
  /// **'Bot commands'**
  String get botCommandsTypeaheadHeader;

  /// TASK29 Chunk 2: tooltip для crown-badge у owner-роли в participant tile.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get roleBadgeOwner;

  /// TASK29 Chunk 2: tooltip для shield-badge у admin-роли.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get roleBadgeAdmin;

  /// TASK29 Chunk 2: action sheet item для kick — admin/owner caller, target = member of room.
  ///
  /// In en, this message translates to:
  /// **'Kick from room'**
  String get roomAdminKickAction;

  /// TASK29 Chunk 2: action sheet item для ban — destructive (red), blocks rejoin.
  ///
  /// In en, this message translates to:
  /// **'Ban from room'**
  String get roomAdminBanAction;

  /// TASK29 Chunk 2: action sheet item для promote member → admin (owner-only caller).
  ///
  /// In en, this message translates to:
  /// **'Promote to admin'**
  String get roomAdminPromoteAction;

  /// TASK29 Chunk 2: action sheet item для promote admin → owner.
  ///
  /// In en, this message translates to:
  /// **'Promote to owner'**
  String get roomAdminPromoteOwnerAction;

  /// TASK29 Chunk 2: action sheet item для demote admin/owner → member.
  ///
  /// In en, this message translates to:
  /// **'Demote to member'**
  String get roomAdminDemoteAction;

  /// TASK29 Chunk 2: confirm-dialog title для kick.
  ///
  /// In en, this message translates to:
  /// **'Kick {name}?'**
  String roomAdminKickConfirmTitle(String name);

  /// TASK29 Chunk 2: confirm-dialog body для kick — explains revocability.
  ///
  /// In en, this message translates to:
  /// **'{name} can be re-invited later.'**
  String roomAdminKickConfirmBody(String name);

  /// TASK29 Chunk 2: confirm-dialog title для ban.
  ///
  /// In en, this message translates to:
  /// **'Ban {name}?'**
  String roomAdminBanConfirmTitle(String name);

  /// TASK29 Chunk 2: confirm-dialog body для ban.
  ///
  /// In en, this message translates to:
  /// **'{name} cannot rejoin until unbanned.'**
  String roomAdminBanConfirmBody(String name);

  /// TASK29 Chunk 2: snackbar mapping для LastOwnerCannotDemoteException.
  ///
  /// In en, this message translates to:
  /// **'Cannot demote the last owner. Promote another member first.'**
  String get roomAdminLastOwnerError;

  /// TASK29 Chunk 2: snackbar mapping для InsufficientPowerException.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have permission to perform this action.'**
  String get roomAdminInsufficientPowerError;

  /// TASK29 Chunk 2: snackbar fallback для network / generic errors.
  ///
  /// In en, this message translates to:
  /// **'Action failed — try again.'**
  String get roomAdminGenericError;

  /// TASK29 Chunk 2: AppBar title для BannedUsersScreen.
  ///
  /// In en, this message translates to:
  /// **'Banned users'**
  String get bannedUsersTitle;

  /// TASK29 Chunk 2: empty-state widget при нулевом списке banned.
  ///
  /// In en, this message translates to:
  /// **'No banned users'**
  String get bannedUsersEmpty;

  /// TASK29 Chunk 2: button text per banned-user tile.
  ///
  /// In en, this message translates to:
  /// **'Unban'**
  String get bannedUsersUnbanAction;

  /// #23: success toast after unban — clarifies unban != re-invite (Matrix ban->leave).
  ///
  /// In en, this message translates to:
  /// **'Unbanned — invite them again if needed'**
  String get bannedUsersUnbanSuccess;

  /// B25: snackbar action after unban — re-invite the user back to the room via inviteToRoom.
  ///
  /// In en, this message translates to:
  /// **'Re-invite'**
  String get bannedUsersReinviteAction;

  /// B25: toast after a successful re-invite from the banned-users screen.
  ///
  /// In en, this message translates to:
  /// **'Invitation sent'**
  String get bannedUsersReinviteSuccess;

  /// issue #63: подпись под названием ГРУППЫ в шапке чата — сколько участников (у 1:1 на этом месте «был(а) в сети…»).
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} participant} other{{count} participants}}'**
  String roomParticipantsCount(int count);

  /// issue #63: в hover-карточке состава — сколько участников НЕ влезло: сервер отдаёт превью (participantsPreviewSize=30), а totalParticipants настоящий. Молча показать 30 из 200 нельзя.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} more} other{{count} more}}'**
  String participantsHoverMore(int count);

  /// TASK29 Chunk 2: AppBar title для ParticipantsScreen.
  ///
  /// In en, this message translates to:
  /// **'Participants'**
  String get participantsTitle;

  /// TASK29 Chunk 2: AppBar overflow menu item navigating to BannedUsersScreen (admin-only).
  ///
  /// In en, this message translates to:
  /// **'Banned users'**
  String get participantsBannedMenuItem;

  /// TASK20-Phase2 Chunk 4: AppBar title для NotificationSettingsScreen.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationSettingsTitle;

  /// TASK20-Phase2 Chunk 4: SwitchListTile title — toggle для message preview в push-notifications.
  ///
  /// In en, this message translates to:
  /// **'Show message preview'**
  String get notificationSettingsPreviewTitle;

  /// TASK20-Phase2 Chunk 4: SwitchListTile subtitle — описывает privacy trade-off.
  ///
  /// In en, this message translates to:
  /// **'Display sender and message text on the lock screen. Turn off to hide content.'**
  String get notificationSettingsPreviewSubtitle;

  /// B11: SwitchListTile title — toggle whether others see your read receipts.
  ///
  /// In en, this message translates to:
  /// **'Send read receipts'**
  String get notificationSettingsReadReceiptsTitle;

  /// B11: SwitchListTile subtitle — explains the incognito-read trade-off.
  ///
  /// In en, this message translates to:
  /// **'Others see when you\'ve read their messages. Turn off to read privately.'**
  String get notificationSettingsReadReceiptsSubtitle;

  /// TASK20-Phase2 Chunk 4: snackbar при RPC fail в setNotificationSettings.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save settings — try again'**
  String get notificationSettingsSaveFailed;

  /// Settings: subheader above privacy toggles on the notification settings screen.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get settingsPrivacySectionTitle;

  /// Settings: SwitchListTile title — toggle whether other users can find you by name or email in search.
  ///
  /// In en, this message translates to:
  /// **'Findable in search'**
  String get notificationSettingsDiscoverableTitle;

  /// Settings: SwitchListTile subtitle — explains the discoverable privacy trade-off.
  ///
  /// In en, this message translates to:
  /// **'Others can find you by name or email. Turn off to hide from search.'**
  String get notificationSettingsDiscoverableSubtitle;

  /// TASK20 followup (a): tooltip над ConnectionStateIndicator widget-ом когда transport WS живой.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get connectionStateHealthy;

  /// TASK20 followup (a): tooltip когда bus в reconnecting state (1-2 failed attempts, retrying).
  ///
  /// In en, this message translates to:
  /// **'Reconnecting…'**
  String get connectionStateReconnecting;

  /// TASK20 followup (a): tooltip когда bus в disconnected state (3+ failed reconnects, still retrying).
  ///
  /// In en, this message translates to:
  /// **'Connection lost'**
  String get connectionStateDisconnected;

  /// TASK43: AppBar title for the support team management screen.
  ///
  /// In en, this message translates to:
  /// **'Support team'**
  String get supportTeamTitle;

  /// TASK43: empty state when the support team has no members.
  ///
  /// In en, this message translates to:
  /// **'No team members yet'**
  String get supportTeamEmpty;

  /// Запасной путь добавления оператора: человека ещё нет в мессенджере, из списка его не выбрать. Основной путь — выбор из контактов.
  ///
  /// In en, this message translates to:
  /// **'By email'**
  String get supportTeamAddByEmail;

  /// TASK43: hint text of the add-member email input.
  ///
  /// In en, this message translates to:
  /// **'Add operator by email'**
  String get supportTeamAddHint;

  /// TASK43: label of the add-member button.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get supportTeamAddAction;

  /// TASK43: label of the remove-member action.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get supportTeamRemoveAction;

  /// TASK48: subtitle badge for a tier-2 (senior/escalation) support operator.
  ///
  /// In en, this message translates to:
  /// **'Escalation'**
  String get supportTeamTierEscalation;

  /// TASK48: owner action promoting a member to tier 2 (escalation).
  ///
  /// In en, this message translates to:
  /// **'Make senior (escalation)'**
  String get supportTeamMakeEscalation;

  /// TASK48: owner action demoting a member to tier 1 (front line).
  ///
  /// In en, this message translates to:
  /// **'Move back to front line'**
  String get supportTeamMakeFrontline;

  /// TASK76: owner action promoting a member to owner (может управлять составом команды).
  ///
  /// In en, this message translates to:
  /// **'Make admin'**
  String get supportTeamMakeOwner;

  /// TASK76: owner action demoting another owner to member. Последнего owner-а сервер понизить не даст.
  ///
  /// In en, this message translates to:
  /// **'Revoke admin'**
  String get supportTeamRevokeOwner;

  /// TASK48 iter2: label for the team's auto-escalation timeout setting.
  ///
  /// In en, this message translates to:
  /// **'Auto-escalation timeout'**
  String get supportTeamTimeoutLabel;

  /// TASK48 iter2: short unit for minutes.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get supportTeamMinutesShort;

  /// TASK43: badge for a support team owner.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get supportTeamRoleOwner;

  /// TASK43: badge for a support team member/operator.
  ///
  /// In en, this message translates to:
  /// **'Operator'**
  String get supportTeamRoleMember;

  /// TASK43: badge shown for a bot member of the support team.
  ///
  /// In en, this message translates to:
  /// **'Bot'**
  String get supportTeamBotBadge;

  /// TASK43: shown when the caller is not a team member (getSupportTeam threw).
  ///
  /// In en, this message translates to:
  /// **'Support team is not available'**
  String get supportTeamUnavailable;

  /// Issue: server AmbiguousProductKeyException — the same product externalKey is registered under two tenants and the caller belongs to both teams. Retrying never helps.
  ///
  /// In en, this message translates to:
  /// **'This product key exists in more than one tenant — the server cannot tell which team you mean. Ask the platform admin to remove the duplicate.'**
  String get supportTeamAmbiguousProduct;

  /// TASK43: generic error snackbar for add/remove failures.
  ///
  /// In en, this message translates to:
  /// **'Action failed — please try again'**
  String get supportTeamActionFailed;

  /// TASK73: action that removes the current user from the support team.
  ///
  /// In en, this message translates to:
  /// **'Leave team'**
  String get supportTeamLeaveAction;

  /// TASK73: title of the confirmation dialog for leaving the support team.
  ///
  /// In en, this message translates to:
  /// **'Leave the support team?'**
  String get supportTeamLeaveConfirmTitle;

  /// TASK73: body of the confirmation dialog for leaving the support team.
  ///
  /// In en, this message translates to:
  /// **'You will stop receiving requests for this product and will be removed from its support chats. The team owner can add you back.'**
  String get supportTeamLeaveConfirmBody;

  /// TASK73: refusal shown when the last owner tries to leave the team (server LastOwnerCannotDemoteException).
  ///
  /// In en, this message translates to:
  /// **'You are the only owner of this team. Make someone else an administrator first — otherwise nobody could manage the team.'**
  String get supportTeamLeaveLastOwner;

  /// TASK73: title of the confirmation dialog shown before the owner removes an operator.
  ///
  /// In en, this message translates to:
  /// **'Remove from the team?'**
  String get supportTeamRemoveConfirmTitle;

  /// TASK73: body of the confirmation dialog shown before the owner removes an operator.
  ///
  /// In en, this message translates to:
  /// **'{name} will stop receiving requests for this product and will be removed from its support chats.'**
  String supportTeamRemoveConfirmBody(String name);

  /// TASK73: shown when addSupportTeamMember cannot resolve the email (server PeerUnavailableException) — retrying will not help.
  ///
  /// In en, this message translates to:
  /// **'No user with that email. They must sign in to the app at least once first.'**
  String get supportTeamAddNotFound;

  /// TASK73: retry button shown when the team failed to load for a transient reason (not the membership gate).
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get supportTeamRetry;

  /// TASK45 phase 2: app-bar / overflow action in an object room that connects the whole NSG support team. Visible to every participant of the object chat.
  ///
  /// In en, this message translates to:
  /// **'Contact developers'**
  String get escalateToDevelopersAction;

  /// TASK45 phase 2: snackbar shown after escalateToSupportTeam succeeds.
  ///
  /// In en, this message translates to:
  /// **'NSG team connected'**
  String get escalateToDevelopersDone;

  /// TASK45 phase 2: snackbar shown when escalateToSupportTeam throws.
  ///
  /// In en, this message translates to:
  /// **'Failed to connect the team — please try again'**
  String get escalateToDevelopersFailed;

  /// TASK48: overflow action in a support chat that calls the next support tier (senior operator).
  ///
  /// In en, this message translates to:
  /// **'Call senior operator'**
  String get escalateSupportAction;

  /// TASK48: snackbar shown after escalateSupportRoom succeeds.
  ///
  /// In en, this message translates to:
  /// **'Senior operator connected'**
  String get escalateSupportDone;

  /// TASK48: snackbar shown when escalateSupportRoom throws.
  ///
  /// In en, this message translates to:
  /// **'Escalation failed — please try again'**
  String get escalateSupportFailed;

  /// TASK48 / review fix #5: snackbar when escalateSupportRoom is a no-op (lost race / no higher tier / already present).
  ///
  /// In en, this message translates to:
  /// **'No one to escalate — no higher tier or already here'**
  String get escalateSupportNoop;

  /// TASK45 phase 1: title of the catalog screen listing a product's object rooms for a support-team member.
  ///
  /// In en, this message translates to:
  /// **'Object chats — {product}'**
  String objectRoomsCatalogTitle(String product);

  /// TASK45 phase 1: empty-state for the object rooms catalog.
  ///
  /// In en, this message translates to:
  /// **'No object chats yet'**
  String get objectRoomsCatalogEmpty;

  /// TASK45 phase 1: shown when the caller is not a support team member (listProductObjectRooms threw).
  ///
  /// In en, this message translates to:
  /// **'Catalog is not available'**
  String get objectRoomsCatalogUnavailable;

  /// TASK45 phase 1: snackbar shown when joinProductRoom throws.
  ///
  /// In en, this message translates to:
  /// **'Failed to join the chat — please try again'**
  String get objectRoomsCatalogJoinFailed;

  /// TASK45 phase 1: badge on a catalog row where the team member has already joined the room.
  ///
  /// In en, this message translates to:
  /// **'Joined'**
  String get objectRoomsCatalogMemberBadge;

  /// TASK45 phase 1: action to leave an object room once the issue is resolved.
  ///
  /// In en, this message translates to:
  /// **'Leave chat'**
  String get objectRoomsCatalogLeaveAction;

  /// TASK45 phase 1: snackbar shown after leaveProductRoom succeeds.
  ///
  /// In en, this message translates to:
  /// **'You left the chat'**
  String get objectRoomsCatalogLeaveDone;

  /// TASK45 phase 1: menu entry (in the support team screen) opening the object rooms catalog.
  ///
  /// In en, this message translates to:
  /// **'Object chats'**
  String get objectRoomsCatalogEntry;

  /// TASK46 (UI): tooltip on the phone IconButton in the direct 1:1 chat app-bar that starts a voice call.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get callStartTooltip;

  /// Snackbar when the user taps Call while another call is active (one call at a time; hold/conference is future work).
  ///
  /// In en, this message translates to:
  /// **'A call is already in progress'**
  String get callAlreadyActive;

  /// TASK46 (UI): outgoing-call overlay heading while ringing. {peer} is the callee display name.
  ///
  /// In en, this message translates to:
  /// **'Calling {peer}…'**
  String callOutgoingTitle(String peer);

  /// TASK46 (UI): incoming-call overlay heading. {caller} is the caller display name.
  ///
  /// In en, this message translates to:
  /// **'{caller} is calling'**
  String callIncomingTitle(String caller);

  /// TASK46 (UI): incoming-call overlay subtitle shown under the caller name.
  ///
  /// In en, this message translates to:
  /// **'Incoming call'**
  String get callIncomingSubtitle;

  /// TASK46 (UI): status while the P2P connection is being established (ICE/DTLS negotiation).
  ///
  /// In en, this message translates to:
  /// **'Connecting…'**
  String get callConnecting;

  /// TASK46 (UI): label/tooltip for the green accept button on the incoming-call overlay.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get callAccept;

  /// TASK46 (UI): label/tooltip for the red decline button on the incoming-call overlay.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get callDecline;

  /// TASK46 (UI): label/tooltip for the hang-up (end call) button.
  ///
  /// In en, this message translates to:
  /// **'Hang up'**
  String get callHangup;

  /// TASK46 (UI): tooltip for the mute-microphone toggle while in a call.
  ///
  /// In en, this message translates to:
  /// **'Mute'**
  String get callMute;

  /// TASK46 (UI): tooltip for the toggle when the microphone is already muted.
  ///
  /// In en, this message translates to:
  /// **'Unmute'**
  String get callUnmute;

  /// TASK46 (UI): tooltip for the toggle that routes call audio to the loudspeaker (hands-free). Shown while audio plays through the quiet earpiece.
  ///
  /// In en, this message translates to:
  /// **'Speaker on'**
  String get callSpeakerOn;

  /// TASK46 (UI): tooltip for the toggle that routes call audio back to the earpiece. Shown while hands-free (loudspeaker) is active.
  ///
  /// In en, this message translates to:
  /// **'Speaker off'**
  String get callSpeakerOff;

  /// TASK46 (UI): generic fallback name shown in call overlays when the peer/caller display name is unknown.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get callPeerFallback;

  /// TASK46 (UI): toast/status when a call finished normally (local or remote hang-up, timeout).
  ///
  /// In en, this message translates to:
  /// **'Call ended'**
  String get callEndedGeneric;

  /// TASK46 (UI): toast/status when the call was declined.
  ///
  /// In en, this message translates to:
  /// **'Call declined'**
  String get callEndedDeclined;

  /// TASK46 (UI): toast/status when getUserMedia was denied — the user must grant mic permission.
  ///
  /// In en, this message translates to:
  /// **'Allow microphone access'**
  String get callEndedMicDenied;

  /// TASK46 (UI): toast/status when the call failed (ICE/DTLS failure or setup error).
  ///
  /// In en, this message translates to:
  /// **'Call error'**
  String get callEndedFailed;

  /// TASK51 (UI): tooltip on the group-call IconButton in the group chat app-bar that starts/joins a mesh conference (call everyone).
  ///
  /// In en, this message translates to:
  /// **'Group call'**
  String get conferenceStartTooltip;

  /// TASK51 (UI): generic heading of the group-call overlay (active screen; incoming fallback when the room name is unknown).
  ///
  /// In en, this message translates to:
  /// **'Group call'**
  String get conferenceTitle;

  /// TASK51 (UI): incoming group-call overlay heading. {room} is the room display name.
  ///
  /// In en, this message translates to:
  /// **'Group call in {room}'**
  String conferenceIncomingTitle(String room);

  /// TASK51 (UI): incoming group-call overlay subtitle naming the de-facto initiator (earliest participant).
  ///
  /// In en, this message translates to:
  /// **'{caller} is inviting you'**
  String conferenceIncomingCaller(String caller);

  /// TASK51 (UI): participant counter shown on the incoming overlay and the ongoing-conference banner.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} participant} other{{count} participants}}'**
  String conferenceMemberCount(int count);

  /// TASK51 (UI): title of the banner above the composer shown when a live conference exists in the room and the viewer is not in it.
  ///
  /// In en, this message translates to:
  /// **'Group call in progress'**
  String get conferenceOngoingBannerTitle;

  /// TASK51 (UI): join button on the ongoing-conference banner.
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get conferenceJoin;

  /// TASK51 (UI): toast when the server rejected the join because the mesh participant limit is reached. {max} is the server limit.
  ///
  /// In en, this message translates to:
  /// **'Conference is full (max {max})'**
  String conferenceEndedFull(int max);

  /// TASK51 (UI): label marking the viewer's own tile in the conference participant list.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get conferenceYou;

  /// TASK51 (UI): status on a participant tile whose pairwise link failed permanently (conference continues without audio from them).
  ///
  /// In en, this message translates to:
  /// **'No connection'**
  String get conferencePairFailed;

  /// TASK80 (UI): button that starts screen sharing in a conference. Shown only on platforms that can capture (desktop/web).
  ///
  /// In en, this message translates to:
  /// **'Share screen'**
  String get conferenceShareScreen;

  /// TASK80 (UI): button that stops the viewer's own screen share.
  ///
  /// In en, this message translates to:
  /// **'Stop sharing'**
  String get conferenceStopScreenShare;

  /// TASK80 (UI): permanent banner shown to the presenter so an active screen share can never be forgotten.
  ///
  /// In en, this message translates to:
  /// **'You are sharing your screen'**
  String get conferenceSelfPresenting;

  /// TASK80 (UI): header above the presenter's screen for everyone else.
  ///
  /// In en, this message translates to:
  /// **'{name} is sharing their screen'**
  String conferencePresenting(String name);

  /// TASK80 (UI): explicit refusal for a second would-be presenter (one presenter at a time, arbitrated by the server).
  ///
  /// In en, this message translates to:
  /// **'{name} is sharing right now'**
  String conferenceShareBusy(String name);

  /// TASK80 (UI): toggle switching the conference overlay from the shared screen back to the participant list.
  ///
  /// In en, this message translates to:
  /// **'Participants'**
  String get conferenceShowParticipants;

  /// TASK80 (UI): toggle switching the conference overlay from the participant list to the shared screen.
  ///
  /// In en, this message translates to:
  /// **'Presenter\'s screen'**
  String get conferenceShowScreen;

  /// TASK80 (UI): title of the in-app source list shown on desktop, where flutter_webrtc provides no system picker.
  ///
  /// In en, this message translates to:
  /// **'What do you want to share?'**
  String get conferencePickSourceTitle;

  /// TASK80 (UI): shown when the desktop capturer returned no screens or windows.
  ///
  /// In en, this message translates to:
  /// **'No sources found'**
  String get conferencePickSourceEmpty;

  /// TASK80 (UI): label for a whole-screen capture source in the picker.
  ///
  /// In en, this message translates to:
  /// **'Screen'**
  String get conferenceSourceScreen;

  /// TASK80 (UI): label for a single-window capture source in the picker.
  ///
  /// In en, this message translates to:
  /// **'Window'**
  String get conferenceSourceWindow;

  /// Forward: action-sheet item — переслать сообщение/альбом в другой чат (внутренний пикер).
  ///
  /// In en, this message translates to:
  /// **'Forward'**
  String get messageActionForward;

  /// Pin (Issue #35): action-sheet item — закрепить сообщение в чате.
  ///
  /// In en, this message translates to:
  /// **'Pin'**
  String get messageActionPin;

  /// Unpin (Issue #35): action-sheet item — снять закрепление сообщения.
  ///
  /// In en, this message translates to:
  /// **'Unpin'**
  String get messageActionUnpin;

  /// Pinned (Issue #35): заголовок плашки закреплённых сообщений над чатом.
  ///
  /// In en, this message translates to:
  /// **'Pinned message'**
  String get pinnedMessagesTitle;

  /// Issue #35: снек об успешном закреплении сообщения.
  ///
  /// In en, this message translates to:
  /// **'Message pinned'**
  String get messagePinnedSnack;

  /// Issue #35: снек об успешном откреплении сообщения.
  ///
  /// In en, this message translates to:
  /// **'Message unpinned'**
  String get messageUnpinnedSnack;

  /// Issue #35: снек об ошибке закрепления.
  ///
  /// In en, this message translates to:
  /// **'Failed to pin message'**
  String get pinMessageFailed;

  /// Issue #35: снек об ошибке открепления.
  ///
  /// In en, this message translates to:
  /// **'Failed to unpin message'**
  String get unpinMessageFailed;

  /// Issue #35: снек когда прав на закрепление недостаточно.
  ///
  /// In en, this message translates to:
  /// **'Only admins can pin messages here'**
  String get pinNotAllowed;

  /// Forward (мультивыбор): action-sheet item — войти в режим выбора нескольких сообщений для пачечной пересылки (Telegram-style).
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get messageActionSelect;

  /// Forward (мультивыбор): заголовок селекшн-аппбара — сколько сообщений выбрано.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String selectedCountTitle(int count);

  /// Forward: action-sheet item — поделиться наружу через системный share sheet (share_plus).
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get messageActionShare;

  /// Forward: заголовок bottom-sheet-а выбора целевого чата.
  ///
  /// In en, this message translates to:
  /// **'Forward to…'**
  String get forwardPickerTitle;

  /// Forward: placeholder поля поиска в пикере чата.
  ///
  /// In en, this message translates to:
  /// **'Search chats'**
  String get forwardSearchHint;

  /// Forward: пусто/нет совпадений в пикере чата.
  ///
  /// In en, this message translates to:
  /// **'No chats to forward to'**
  String get forwardNoRooms;

  /// Forward: snackbar-подтверждение после успешной пересылки.
  ///
  /// In en, this message translates to:
  /// **'Forwarded'**
  String get forwardedSnack;

  /// F1: кнопка подтверждения в мультивыборе целевых чатов; count — число выбранных.
  ///
  /// In en, this message translates to:
  /// **'Forward ({count})'**
  String forwardMultiButton(int count);

  /// F1: snackbar после пересылки в несколько чатов; count — число целевых чатов.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Forwarded to {count} chat} other{Forwarded to {count} chats}}'**
  String forwardedToChatsSnack(int count);

  /// Forward: кнопка в snackbar-е — открыть целевой чат после пересылки.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get forwardOpenChat;

  /// Forward: snackbar когда пересылка (RPC) упала.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t forward — try again'**
  String get forwardFailed;

  /// Forward: snackbar когда внешний share упал (скачивание media / share sheet).
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t share — try again'**
  String get shareFailed;

  /// Action-sheet / fullscreen: скопировать картинку сообщения в буфер обмена (desktop bitmap/файл; mobile/web bitmap).
  ///
  /// In en, this message translates to:
  /// **'Copy image'**
  String get messageActionCopyImage;

  /// Snackbar после успешного копирования картинки в буфер обмена.
  ///
  /// In en, this message translates to:
  /// **'Image copied to clipboard'**
  String get imageCopiedSnack;

  /// OUTBOX: убрать сообщение из персистентной очереди отправки (строка + локальная копия файла). Только для ещё-не-ушедших сообщений — отправленное удаляется через messageActionDelete.
  ///
  /// In en, this message translates to:
  /// **'Cancel sending'**
  String get messageActionCancelSend;

  /// OUTBOX: snackbar когда discard строки очереди упал (например store недоступен).
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t cancel sending'**
  String get messageCancelSendFailed;

  /// Snackbar когда копирование картинки в буфер упало (скачивание / запись в буфер).
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t copy the image'**
  String get imageCopyFailed;

  /// TASK49 (share-in): title of the chat picker bottom-sheet when content is shared INTO the app from another app (reuses the forward-picker core).
  ///
  /// In en, this message translates to:
  /// **'Send to…'**
  String get sharePickerTitle;

  /// TASK49 (share-in): confirm dialog title — {name} is the target chat name.
  ///
  /// In en, this message translates to:
  /// **'Send to {name}?'**
  String shareConfirmTitle(String name);

  /// TASK49 (share-in): confirm dialog line showing how many files are being shared in.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} file} other{{count} files}}'**
  String shareConfirmFiles(int count);

  /// TASK49 (share-in): send button in the share confirm dialog.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get shareSend;

  /// TASK49 (share-in): progress modal text while sending shared items sequentially.
  ///
  /// In en, this message translates to:
  /// **'Sending {current} of {total}…'**
  String shareProgress(int current, int total);

  /// TASK49 (share-in): snackbar after all shared items were sent successfully.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get shareSent;

  /// OUTBOX: snackbar after shared items were enqueued into the persistent outbox for background delivery.
  ///
  /// In en, this message translates to:
  /// **'Added to send queue'**
  String get shareQueued;

  /// TASK49 (share-in): snackbar when one or more shared items failed to send.
  ///
  /// In en, this message translates to:
  /// **'Some items couldn\'t be sent'**
  String get shareSomeFailed;

  /// TASK49 (share-in): snackbar naming files that exceeded the size limit and were skipped.
  ///
  /// In en, this message translates to:
  /// **'Too large to send: {names}'**
  String shareFileTooLarge(String names);

  /// TASK49 (share-in): snackbar when a second share arrives while a share send is still running (no queueing in MVP).
  ///
  /// In en, this message translates to:
  /// **'Sending is still in progress'**
  String get shareBusy;

  /// Forward: шапка в bubble пересланного сообщения — «Переслано от <имя>».
  ///
  /// In en, this message translates to:
  /// **'Forwarded from {name}'**
  String messageForwardedFrom(String name);

  /// Issue #41: snackbar when tapping the «Forwarded from X» header cannot open the original chat (not a member / room gone).
  ///
  /// In en, this message translates to:
  /// **'Source chat is unavailable'**
  String get forwardSourceUnavailable;

  /// Универсальная кнопка подтверждения в диалогах (dismiss / accept). TASK58: закрыть диалог с webhook-URL.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get commonOk;

  /// TASK58: подпись ссылки в статус-карточке автопоста, когда `link.label` не задан. Открывает `link.url` во внешнем браузере.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get statusCardOpenLink;

  /// TASK58: заголовок экрана интеграций (`IntegrationsScreen`) + ListTile «Интеграции» в настройках группы (виден только owner/admin).
  ///
  /// In en, this message translates to:
  /// **'Integrations'**
  String get integrationsTitle;

  /// TASK58: заголовок секции автопостов (входящих webhook-ов) на экране интеграций.
  ///
  /// In en, this message translates to:
  /// **'Autoposts'**
  String get integrationsAutopostsSection;

  /// TASK58/TASK59: заголовок секции ботов (self-service бот-интеграций) на экране интеграций.
  ///
  /// In en, this message translates to:
  /// **'Bots'**
  String get integrationsBotsSection;

  /// TASK58: кнопка «+ добавить автопост» — открывает диалог ввода имени и создаёт webhook.
  ///
  /// In en, this message translates to:
  /// **'Add autopost'**
  String get integrationsAddAutopost;

  /// TASK58: empty-state на экране интеграций, когда у комнаты нет webhook-ов.
  ///
  /// In en, this message translates to:
  /// **'No autoposts yet'**
  String get integrationsEmpty;

  /// TASK58: заголовок error-state на экране интеграций, когда listWebhooks() упал.
  ///
  /// In en, this message translates to:
  /// **'Failed to load integrations'**
  String get integrationsLoadFailed;

  /// TASK58: label поля ввода имени автопоста в диалоге создания (напр. «CI · Deploy»).
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get integrationsNameLabel;

  /// TASK58: hint-подсказка в поле ввода имени автопоста.
  ///
  /// In en, this message translates to:
  /// **'e.g. CI · Deploy'**
  String get integrationsNameHint;

  /// TASK58: кнопка подтверждения создания автопоста в диалоге.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get integrationsCreate;

  /// TASK58: label над webhook-URL (показывается один раз после создания/ротации — содержит секретный токен).
  ///
  /// In en, this message translates to:
  /// **'Webhook URL'**
  String get integrationsWebhookUrlLabel;

  /// TASK58: предупреждение под webhook-URL, что токен показывается один раз.
  ///
  /// In en, this message translates to:
  /// **'Copy this URL now — the token is shown only once.'**
  String get integrationsWebhookUrlOnce;

  /// TASK58: snackbar-подтверждение после копирования webhook-URL в буфер обмена.
  ///
  /// In en, this message translates to:
  /// **'URL copied'**
  String get integrationsCopied;

  /// TASK58: tooltip/подпись кнопки копирования webhook-URL (CopyableField).
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get integrationsCopy;

  /// TASK58: пункт ⋯-меню — платформа шлёт пример статус-карточки в комнату для проверки рендера.
  ///
  /// In en, this message translates to:
  /// **'Test post'**
  String get integrationsTestPost;

  /// TASK58: пункт ⋯-меню — ротация токена webhook-а (старый перестаёт работать, показывается новый URL).
  ///
  /// In en, this message translates to:
  /// **'Regenerate token'**
  String get integrationsRotateToken;

  /// TASK58: пункт ⋯-меню — включить выключенный webhook.
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get integrationsEnable;

  /// TASK58: пункт ⋯-меню — выключить webhook без удаления.
  ///
  /// In en, this message translates to:
  /// **'Disable'**
  String get integrationsDisable;

  /// TASK58: пункт ⋯-меню — удалить webhook (с confirm-диалогом).
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get integrationsDelete;

  /// TASK58: заголовок confirm-диалога удаления webhook-а.
  ///
  /// In en, this message translates to:
  /// **'Delete autopost?'**
  String get integrationsDeleteConfirmTitle;

  /// TASK58: тело confirm-диалога удаления webhook-а.
  ///
  /// In en, this message translates to:
  /// **'The webhook will stop working and its URL will be revoked.'**
  String get integrationsDeleteConfirmBody;

  /// TASK58: бейдж рядом с именем выключенного webhook-а в списке.
  ///
  /// In en, this message translates to:
  /// **'disabled'**
  String get integrationsDisabledBadge;

  /// TASK58: подстрока в списке — когда webhook постил в последний раз (relative time), напр. «last post 5 min ago».
  ///
  /// In en, this message translates to:
  /// **'last post {when}'**
  String integrationsLastPost(String when);

  /// TASK58: подстрока в списке, когда `lastPostedAt == null` (webhook ещё ни разу не постил).
  ///
  /// In en, this message translates to:
  /// **'no posts yet'**
  String get integrationsNeverPosted;

  /// TASK58: snackbar после успешного testPost().
  ///
  /// In en, this message translates to:
  /// **'Test post sent'**
  String get integrationsTestPostSent;

  /// TASK58: snackbar при ошибке любого действия над webhook-ом (rotate/enable/disable/delete/test).
  ///
  /// In en, this message translates to:
  /// **'Action failed — try again'**
  String get integrationsActionFailed;

  /// TASK59: snackbar после копирования произвольного значения (токен/секрет/id) в буфер — используется в диалоге учётных данных бота, в отличие от `integrationsCopied` («URL copied»).
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get integrationsCopiedGeneric;

  /// TASK59: кнопка «＋ добавить бота» + заголовок диалога создания бот-интеграции (спрашивает имя + webhook URL).
  ///
  /// In en, this message translates to:
  /// **'Add bot'**
  String get integrationsAddBot;

  /// TASK59: empty-state секции «Боты», когда у комнаты нет бот-интеграций.
  ///
  /// In en, this message translates to:
  /// **'No bots yet'**
  String get integrationsBotsEmpty;

  /// TASK59: hint-подсказка в поле ввода имени бота в диалоге создания.
  ///
  /// In en, this message translates to:
  /// **'e.g. Deploy Bot'**
  String get integrationsBotNameHint;

  /// TASK59: label поля ввода webhook-URL разработчика (куда платформа доставляет события комнаты) в диалоге создания бота.
  ///
  /// In en, this message translates to:
  /// **'Webhook URL'**
  String get integrationsBotWebhookUrlLabel;

  /// TASK59: hint-подсказка в поле ввода webhook-URL бота.
  ///
  /// In en, this message translates to:
  /// **'https://example.com/webhook'**
  String get integrationsBotWebhookUrlHint;

  /// TASK59: ошибка валидации поля webhook-URL, когда значение пустое или не начинается с https://.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid https:// URL'**
  String get integrationsBotWebhookUrlInvalid;

  /// TASK59: заголовок one-time диалога с учётными данными бота (токен/секрет/apiBase/…), показываемого после создания или ротации секрета.
  ///
  /// In en, this message translates to:
  /// **'Bot credentials'**
  String get integrationsBotCredentialsTitle;

  /// TASK59: предупреждение в диалоге учётных данных бота, что токен и секрет показываются один раз.
  ///
  /// In en, this message translates to:
  /// **'These secrets are shown only once — copy them now.'**
  String get integrationsBotCredentialsOnce;

  /// TASK59: label над bearer-токеном бота (`bot.accessToken`) в диалоге учётных данных.
  ///
  /// In en, this message translates to:
  /// **'Bot token'**
  String get integrationsBotTokenLabel;

  /// TASK59: label над HMAC-секретом webhook-а (`subscription.secret`) в диалоге учётных данных.
  ///
  /// In en, this message translates to:
  /// **'Webhook secret'**
  String get integrationsBotSecretLabel;

  /// TASK59: label над базовым URL API (`apiBase`, напр. https://api.chatista.me) в диалоге учётных данных бота.
  ///
  /// In en, this message translates to:
  /// **'API base'**
  String get integrationsApiBaseLabel;

  /// TASK59: label над идентификатором комнаты в диалоге учётных данных бота.
  ///
  /// In en, this message translates to:
  /// **'Room ID'**
  String get integrationsRoomIdLabel;

  /// TASK59: label над messenger-user-id бота (`bot.messengerUserId`) в диалоге учётных данных.
  ///
  /// In en, this message translates to:
  /// **'Bot user id'**
  String get integrationsBotUserIdLabel;

  /// TASK59: пояснение под полем «Bot user id» — зачем нужен messengerUserId (фильтрация собственных эхо-сообщений бота).
  ///
  /// In en, this message translates to:
  /// **'Use it to filter out the bot\'s own echoed messages.'**
  String get integrationsBotUserIdCaption;

  /// TASK59: label над CSV подписанных webhook-событий (`subscription.eventTypes`) в диалоге учётных данных бота.
  ///
  /// In en, this message translates to:
  /// **'Events'**
  String get integrationsEventsLabel;

  /// TASK59: подсказка copy-paste в диалоге учётных данных бота — отдать данные разработчику вместе со ссылкой на документацию.
  ///
  /// In en, this message translates to:
  /// **'Hand these credentials to your developer together with a link to the documentation.'**
  String get integrationsBotHandoffHint;

  /// TASK59: пункт ⋯-меню — ротация webhook-секрета бот-интеграции (старая подпись перестаёт совпадать, показывается новый секрет).
  ///
  /// In en, this message translates to:
  /// **'Regenerate secret'**
  String get integrationsRotateSecret;

  /// TASK59: заголовок confirm-диалога удаления бот-интеграции.
  ///
  /// In en, this message translates to:
  /// **'Delete bot?'**
  String get integrationsBotDeleteConfirmTitle;

  /// TASK59: тело confirm-диалога удаления бот-интеграции.
  ///
  /// In en, this message translates to:
  /// **'The bot will be removed from the room and its webhook subscription deleted.'**
  String get integrationsBotDeleteConfirmBody;

  /// TASK36: заголовок админки ботов + пункт входа в настройках (виден только админам из BOT_ADMIN_EMAILS).
  ///
  /// In en, this message translates to:
  /// **'Bots'**
  String get botsAdminTitle;

  /// TASK36: пустое состояние списка ботов в админке.
  ///
  /// In en, this message translates to:
  /// **'No bots yet. A bot is a program that posts to chats with its own token.'**
  String get botsAdminEmpty;

  /// TASK36: ошибка загрузки списка ботов / журнала аудита.
  ///
  /// In en, this message translates to:
  /// **'Failed to load bots'**
  String get botsAdminLoadFailed;

  /// TASK36: snackbar о неудавшемся действии админки ботов (создание/ротация/вкл-выкл/добавление в чат).
  ///
  /// In en, this message translates to:
  /// **'Action failed — try again'**
  String get botsAdminActionFailed;

  /// TASK36: кнопка/заголовок диалога создания бота.
  ///
  /// In en, this message translates to:
  /// **'Add bot'**
  String get botsAdminCreate;

  /// TASK36: label поля имени бота (оно же displayName в чатах).
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get botsAdminNameLabel;

  /// TASK36: пример имени бота.
  ///
  /// In en, this message translates to:
  /// **'Deploy notifier'**
  String get botsAdminNameHint;

  /// TASK36: label поля email владельца бота — кто отвечает за бота (идёт в аудит).
  ///
  /// In en, this message translates to:
  /// **'Owner email'**
  String get botsAdminOwnerEmailLabel;

  /// TASK36: пример email владельца бота.
  ///
  /// In en, this message translates to:
  /// **'owner@company.com'**
  String get botsAdminOwnerEmailHint;

  /// TASK36: заголовок группы чекбоксов capabilities в диалоге создания бота.
  ///
  /// In en, this message translates to:
  /// **'What the bot is allowed to do'**
  String get botsAdminCapabilitiesLabel;

  /// TASK36: человекочитаемое название capability read_only.
  ///
  /// In en, this message translates to:
  /// **'Read only'**
  String get botsAdminCapReadOnly;

  /// TASK36: человекочитаемое название capability send_messages.
  ///
  /// In en, this message translates to:
  /// **'Send messages'**
  String get botsAdminCapSendMessages;

  /// TASK36: человекочитаемое название capability manage_room (создание комнат, участники, роли, архив).
  ///
  /// In en, this message translates to:
  /// **'Manage chats'**
  String get botsAdminCapManageRoom;

  /// TASK36: человекочитаемое название capability webhook_target.
  ///
  /// In en, this message translates to:
  /// **'Receive webhooks'**
  String get botsAdminCapWebhookTarget;

  /// TASK36: подзаголовок бота без единого гранта (может только слушать).
  ///
  /// In en, this message translates to:
  /// **'no capabilities'**
  String get botsAdminNoCapabilities;

  /// TASK77 итер.1: подзаголовок бота, который не объявил ни одной slash-команды через setMyCommands — пользователи не увидят его в подсказке по «/».
  ///
  /// In en, this message translates to:
  /// **'no commands declared'**
  String get botsAdminNoCommands;

  /// TASK77 итер.1: строка admin-тайла со списком объявленных ботом команд («/deploy, /status»).
  ///
  /// In en, this message translates to:
  /// **'Commands: {commands}'**
  String botsAdminCommandsLabel(String commands);

  /// TASK77 итер.2: заголовок секции выбора режима чтения в диалоге создания бота.
  ///
  /// In en, this message translates to:
  /// **'What the bot reads'**
  String get botsAdminReadModeLabel;

  /// TASK77 итер.2: режим read_all — trust-сигнал, формулировка должна настораживать (бот видит всю переписку своих чатов).
  ///
  /// In en, this message translates to:
  /// **'Reads ALL messages'**
  String get botsAdminReadModeAll;

  /// TASK77 итер.2: пояснение к режиму read_all (подзаголовок в диалоге создания и в тайле бота).
  ///
  /// In en, this message translates to:
  /// **'The bot sees every message in the chats it belongs to — including messages not addressed to it'**
  String get botsAdminReadModeAllHint;

  /// TASK77 итер.2: режим read_addressed — дефолт для новых ботов (privacy by default).
  ///
  /// In en, this message translates to:
  /// **'Reads only messages addressed to it'**
  String get botsAdminReadModeAddressed;

  /// TASK77 итер.2: пояснение к режиму read_addressed — перечисление того, что считается обращением к боту.
  ///
  /// In en, this message translates to:
  /// **'Mentions, «/» commands, replies to its messages, discussions it takes part in and 1:1 chats. The rest of the conversation is never delivered to the bot'**
  String get botsAdminReadModeAddressedHint;

  /// TASK77 итер.2: пункт ⋯-меню — переключить бота в read_all.
  ///
  /// In en, this message translates to:
  /// **'Allow reading all messages'**
  String get botsAdminReadModeAllowAll;

  /// TASK77 итер.2: пункт ⋯-меню — переключить бота в read_addressed.
  ///
  /// In en, this message translates to:
  /// **'Limit reading to messages addressed to it'**
  String get botsAdminReadModeRestrict;

  /// TASK77 итер.2: заголовок confirm-диалога перед включением read_all.
  ///
  /// In en, this message translates to:
  /// **'Let the bot read everything?'**
  String get botsAdminReadModeConfirmTitle;

  /// TASK77 итер.2: тело confirm-диалога включения read_all — включение всевидящего чтения должно быть осознанным.
  ///
  /// In en, this message translates to:
  /// **'The bot will see every message in the chats it belongs to — including messages not addressed to it. Enable this only for bots you trust.'**
  String get botsAdminReadModeConfirmBody;

  /// TASK36: заголовок диалога с access-токеном бота (после создания или ротации).
  ///
  /// In en, this message translates to:
  /// **'Bot access token'**
  String get botsAdminTokenTitle;

  /// TASK36: предупреждение под токеном — показывается один раз, восстановить нельзя, только ротация.
  ///
  /// In en, this message translates to:
  /// **'Shown once. Save it now — if lost, the only way back is to rotate the token.'**
  String get botsAdminTokenOnce;

  /// TASK36: пункт ⋯-меню — выдать боту новый токен, отозвав прежние (ответ на утечку credential-а).
  ///
  /// In en, this message translates to:
  /// **'Rotate token'**
  String get botsAdminRotateToken;

  /// TASK36: заголовок confirm-диалога ротации токена бота.
  ///
  /// In en, this message translates to:
  /// **'Rotate token?'**
  String get botsAdminRotateConfirmTitle;

  /// TASK36: тело confirm-диалога ротации — предупреждение о простое бота до подстановки нового токена в его программу.
  ///
  /// In en, this message translates to:
  /// **'The current token stops working immediately. The bot will go silent until its program is updated with the new token. The bot itself, its chats and its history are kept.'**
  String get botsAdminRotateConfirmBody;

  /// TASK36: пункт ⋯-меню — включить бота.
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get botsAdminEnable;

  /// TASK36: пункт ⋯-меню — выключить бота (kill-switch: любое gated-действие отклоняется).
  ///
  /// In en, this message translates to:
  /// **'Disable'**
  String get botsAdminDisable;

  /// TASK36: бейдж рядом с именем выключенного бота.
  ///
  /// In en, this message translates to:
  /// **'disabled'**
  String get botsAdminDisabledBadge;

  /// TASK36: пункт ⋯-меню — добавить бота в чат (без членства бот не может постить).
  ///
  /// In en, this message translates to:
  /// **'Add to chat'**
  String get botsAdminAddToRoom;

  /// TASK36: заголовок диалога выбора чата для добавления бота.
  ///
  /// In en, this message translates to:
  /// **'Choose a chat'**
  String get botsAdminAddToRoomTitle;

  /// TASK36: snackbar об успешном добавлении бота в чат.
  ///
  /// In en, this message translates to:
  /// **'Bot added to the chat'**
  String get botsAdminAddedToRoom;

  /// No description provided for @botsAdminAlreadyInRoom.
  ///
  /// In en, this message translates to:
  /// **'Already added'**
  String get botsAdminAlreadyInRoom;

  /// TASK36: пустое состояние списка чатов в диалоге выбора.
  ///
  /// In en, this message translates to:
  /// **'No chats available'**
  String get botsAdminNoRooms;

  /// TASK36: пункт ⋯-меню — журнал событий бота.
  ///
  /// In en, this message translates to:
  /// **'Audit log'**
  String get botsAdminAudit;

  /// TASK36: заголовок листа журнала аудита с именем бота.
  ///
  /// In en, this message translates to:
  /// **'Audit log — {name}'**
  String botsAdminAuditTitle(String name);

  /// TASK36: пустой журнал аудита бота.
  ///
  /// In en, this message translates to:
  /// **'No events yet'**
  String get botsAdminAuditEmpty;

  /// TASK36: инициатор события в журнале, когда действие исходило от самого бота (capability_denied), а не от админа.
  ///
  /// In en, this message translates to:
  /// **'the bot itself'**
  String get botsAdminAuditActorBot;

  /// TASK36: инициатор события в журнале, когда за действием нет человека — бота завела платформа (боты-подпорки Pulse / входящих webhook-ов).
  ///
  /// In en, this message translates to:
  /// **'system'**
  String get botsAdminAuditActorSystem;

  /// TASK36: журнал — действие 'created'.
  ///
  /// In en, this message translates to:
  /// **'Bot created'**
  String get botsAdminAuditCreated;

  /// TASK36: журнал — действие 'token_rotated'.
  ///
  /// In en, this message translates to:
  /// **'Token rotated'**
  String get botsAdminAuditTokenRotated;

  /// TASK36: журнал — действие 'enabled'.
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get botsAdminAuditEnabled;

  /// TASK36: журнал — действие 'disabled'.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get botsAdminAuditDisabled;

  /// TASK36: журнал — действие 'added_to_room'.
  ///
  /// In en, this message translates to:
  /// **'Added to a chat'**
  String get botsAdminAuditAddedToRoom;

  /// TASK36: журнал — действие 'capability_denied': бот попытался сделать то, на что у него нет гранта (сигнал абьюза или неверных грантов).
  ///
  /// In en, this message translates to:
  /// **'Action denied'**
  String get botsAdminAuditCapabilityDenied;

  /// Issue #49: журнал — действие 'removed_from_room' (владелец отозвал бота из комнаты).
  ///
  /// In en, this message translates to:
  /// **'Removed from a chat'**
  String get botsAdminAuditRemovedFromRoom;

  /// Issue #49: журнал — действие 'discoverable_enabled'.
  ///
  /// In en, this message translates to:
  /// **'Made visible in search'**
  String get botsAdminAuditDiscoverableOn;

  /// Issue #49: журнал — действие 'discoverable_disabled'.
  ///
  /// In en, this message translates to:
  /// **'Hidden from search'**
  String get botsAdminAuditDiscoverableOff;

  /// TASK77 итер.2: журнал — действие 'read_mode_set' (сменён режим чтения бота; сам режим — в деталях записи, mode=read_all|read_addressed).
  ///
  /// In en, this message translates to:
  /// **'Reading mode changed'**
  String get botsAdminAuditReadModeSet;

  /// Провижн tenant-а из UI: раньше tenant и продукт заводились только SQL-ом на проде, а экран «Платформа» умел лишь включать issued-token у уже существующего.
  ///
  /// In en, this message translates to:
  /// **'New tenant'**
  String get platformAdminCreateTenant;

  /// Продукт внутри тенанта; его externalKey — тот самый productExternalKey из MessengerAuthContext.
  ///
  /// In en, this message translates to:
  /// **'New product'**
  String get platformAdminCreateProduct;

  /// Ключ попадает в URL-ы, конфиги интеграторов и в localpart matrix-пользователей — отсюда ограничения.
  ///
  /// In en, this message translates to:
  /// **'Key (lowercase latin, digits, _ and -)'**
  String get platformAdminKeyLabel;

  /// Человекочитаемое имя тенанта/продукта.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get platformAdminNameLabel;

  /// Подтверждение создания.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get platformAdminCreateAction;

  /// Отказ сервера InvalidExternalKeyException.
  ///
  /// In en, this message translates to:
  /// **'Invalid key: lowercase latin, digits, _ and -, at least 2 characters'**
  String get platformAdminKeyInvalid;

  /// Дубль tenant-а/продукта: молча вернуть существующий нельзя — вызывающий решил бы, что завёл новый.
  ///
  /// In en, this message translates to:
  /// **'That key is already taken'**
  String get platformAdminAlreadyExists;

  /// Снекбар об успешном создании.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get platformAdminCreated;

  /// No description provided for @platformAdminDeleteProduct.
  ///
  /// In en, this message translates to:
  /// **'Delete product'**
  String get platformAdminDeleteProduct;

  /// No description provided for @platformAdminDeleteProductConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete product “{name}”? Its support team and issued access keys go with it. This cannot be undone.'**
  String platformAdminDeleteProductConfirm(Object name);

  /// No description provided for @platformAdminDeleteProductBusy.
  ///
  /// In en, this message translates to:
  /// **'Product is in use and was not deleted: {what}. Clear that first — otherwise conversations would outlive the product.'**
  String platformAdminDeleteProductBusy(Object what);

  /// No description provided for @platformAdminDeleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted'**
  String get platformAdminDeleted;

  /// No description provided for @platformAdminBusyRooms.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} room} other{{count} rooms}}'**
  String platformAdminBusyRooms(num count);

  /// No description provided for @platformAdminBusyTickets.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} ticket} other{{count} tickets}}'**
  String platformAdminBusyTickets(num count);

  /// No description provided for @platformAdminBusyBots.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} bot} other{{count} bots}}'**
  String platformAdminBusyBots(num count);

  /// No description provided for @platformAdminBusyIdentities.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} user} other{{count} users}}'**
  String platformAdminBusyIdentities(num count);

  /// No description provided for @platformAdminBusyDevices.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} device} other{{count} devices}}'**
  String platformAdminBusyDevices(num count);

  /// No description provided for @platformAdminBusyWebhooks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} webhook} other{{count} webhooks}}'**
  String platformAdminBusyWebhooks(num count);

  /// No description provided for @platformAdminTenantSupport.
  ///
  /// In en, this message translates to:
  /// **'Tenant support'**
  String get platformAdminTenantSupport;

  /// No description provided for @platformAdminTenantSupportHint.
  ///
  /// In en, this message translates to:
  /// **'These people belong to every product team of the tenant. Remove here and they disappear from all of them at once.'**
  String get platformAdminTenantSupportHint;

  /// No description provided for @platformAdminTenantSupportEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nobody — operators are listed per product team'**
  String get platformAdminTenantSupportEmpty;

  /// No description provided for @platformAdminTenantSupportAdd.
  ///
  /// In en, this message translates to:
  /// **'Add to tenant support'**
  String get platformAdminTenantSupportAdd;

  /// No description provided for @platformAdminTenantSupportRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove from tenant support'**
  String get platformAdminTenantSupportRemove;

  /// No description provided for @platformAdminTenantSupportRemoveConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove {name} from tenant support? They will disappear from every product team of this tenant.'**
  String platformAdminTenantSupportRemoveConfirm(Object name);

  /// No description provided for @supportTeamInherited.
  ///
  /// In en, this message translates to:
  /// **'From tenant'**
  String get supportTeamInherited;

  /// No description provided for @supportTeamRemoveInheritedConfirm.
  ///
  /// In en, this message translates to:
  /// **'{name} comes from tenant support. Remove them from this product only? They stay in other products.'**
  String supportTeamRemoveInheritedConfirm(Object name);

  /// Дерево тенант → продукт → команда: у тенанта пока нет продуктов.
  ///
  /// In en, this message translates to:
  /// **'No products'**
  String get platformAdminNoProducts;

  /// У продукта команда поддержки не заведена — обращения принимать некому.
  ///
  /// In en, this message translates to:
  /// **'No support team'**
  String get platformAdminNoSupportTeam;

  /// Размер команды поддержки продукта.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Support: {count} member} other{Support: {count} members}}'**
  String platformAdminSupportTeamSize(int count);

  /// Провижн команды поддержки для продукта в ЧУЖОМ тенанте: обычный createSupportTeam ищет продукт в тенанте вызывающего и для нового тенанта упирается в курицу и яйцо.
  ///
  /// In en, this message translates to:
  /// **'Set up support'**
  String get platformAdminCreateSupportTeam;

  /// Команда уже есть — назначаем владельца (путь восстановления, когда единственный владелец ушёл).
  ///
  /// In en, this message translates to:
  /// **'Change owner'**
  String get platformAdminSetOwner;

  /// Email будущего владельца команды поддержки.
  ///
  /// In en, this message translates to:
  /// **'Owner email'**
  String get platformAdminOwnerEmailLabel;

  /// Резолв идёт EmailAccount → IdentityMapping → MessengerUser с фолбэком в тенант операторов.
  ///
  /// In en, this message translates to:
  /// **'The person must have signed in already: the email is matched against existing users, no account is created'**
  String get platformAdminOwnerEmailHint;

  /// Отдельный текст: это не опечатка в форме, а «человек ещё не заходил», и действие другое.
  ///
  /// In en, this message translates to:
  /// **'User {email} not found — they have never signed in'**
  String platformAdminOwnerNotFound(String email);

  /// Главное действие у продукта с командой: состав. Операторов добавляют постоянно, владельца меняют раз в жизни — поэтому состав кнопкой, а смена владельца в меню.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get platformAdminSupportMembers;

  /// TASK78 п.3: заголовок платформенной админки секретов тенантов + пункт входа в настройках (виден только админам из PLATFORM_ADMIN_EMAILS).
  ///
  /// In en, this message translates to:
  /// **'Platform'**
  String get platformAdminTitle;

  /// TASK78 п.3: пустое состояние списка тенантов (обвязка деградирует отказ/старый сервер в пустой список).
  ///
  /// In en, this message translates to:
  /// **'No tenants — or no access. The list is served only to platform admins.'**
  String get platformAdminEmpty;

  /// TASK78 п.3: snackbar о неудавшемся действии (включение/ротация/отзыв).
  ///
  /// In en, this message translates to:
  /// **'Action failed — try again'**
  String get platformAdminActionFailed;

  /// TASK78 п.3: статус tenant-а — issued-token-режим включён.
  ///
  /// In en, this message translates to:
  /// **'enabled'**
  String get platformAdminStatusEnabled;

  /// TASK78 п.3: статус tenant-а — режим выключен.
  ///
  /// In en, this message translates to:
  /// **'disabled'**
  String get platformAdminStatusDisabled;

  /// TASK78 п.3: подпись «текущий serviceSecret задан» (сам секрет сервер не отдаёт).
  ///
  /// In en, this message translates to:
  /// **'secret set'**
  String get platformAdminSecretSet;

  /// TASK78 п.3: подпись «секрет не задан».
  ///
  /// In en, this message translates to:
  /// **'no secret'**
  String get platformAdminSecretMissing;

  /// TASK78 п.3: grace-окно ротации — до какого момента ещё принимается прежний секрет.
  ///
  /// In en, this message translates to:
  /// **'previous secret valid until {until}'**
  String platformAdminGraceUntil(String until);

  /// TASK78 п.3: действие — включить issued-token-режим и выдать первый serviceSecret.
  ///
  /// In en, this message translates to:
  /// **'Enable & generate secret'**
  String get platformAdminEnableGenerate;

  /// TASK78 п.3: действие — ротировать serviceSecret (старый живёт grace-окно).
  ///
  /// In en, this message translates to:
  /// **'Rotate secret'**
  String get platformAdminRotate;

  /// TASK78 п.3: заголовок диалога ротации.
  ///
  /// In en, this message translates to:
  /// **'Rotate secret?'**
  String get platformAdminRotateTitle;

  /// TASK78 п.3: тело диалога ротации — объяснение grace-окна.
  ///
  /// In en, this message translates to:
  /// **'A new secret will be issued. The old one keeps working for the grace period below, then dies.'**
  String get platformAdminRotateBody;

  /// TASK78 п.3: label поля grace-периода в минутах в диалоге ротации.
  ///
  /// In en, this message translates to:
  /// **'Grace, minutes (max {max})'**
  String platformAdminGraceLabel(int max);

  /// TASK78 п.3: заголовок диалога одноразового показа serviceSecret.
  ///
  /// In en, this message translates to:
  /// **'Tenant service secret'**
  String get platformAdminSecretTitle;

  /// TASK78 п.3: предупреждение под секретом — показ один раз, в БД только sha256.
  ///
  /// In en, this message translates to:
  /// **'The secret is shown ONCE. The server stores only its hash — if lost, the only way back is rotation.'**
  String get platformAdminSecretOnce;

  /// TASK78 п.3: действие — отозвать режим (kill-switch).
  ///
  /// In en, this message translates to:
  /// **'Disable'**
  String get platformAdminDisable;

  /// TASK78 п.3: заголовок confirm-диалога отзыва.
  ///
  /// In en, this message translates to:
  /// **'Disable issued-token mode?'**
  String get platformAdminDisableConfirmTitle;

  /// TASK78 п.3: тело confirm-диалога отзыва — обнуляются оба хэша, продукт сразу теряет доступ.
  ///
  /// In en, this message translates to:
  /// **'Kill-switch: both secret hashes are wiped and the product loses access immediately. Re-enabling issues a brand-new secret.'**
  String get platformAdminDisableConfirmBody;

  /// TASK78 п.3: действие — журнал операций с ключами tenant-а.
  ///
  /// In en, this message translates to:
  /// **'Audit log'**
  String get platformAdminAudit;

  /// TASK78 п.3: заголовок листа аудита tenant-а.
  ///
  /// In en, this message translates to:
  /// **'Audit — {name}'**
  String platformAdminAuditTitle(String name);

  /// TASK78 п.3: пустой журнал аудита.
  ///
  /// In en, this message translates to:
  /// **'No events yet'**
  String get platformAdminAuditEmpty;

  /// TASK78 п.3: журнал — действие 'enabled_and_generated'.
  ///
  /// In en, this message translates to:
  /// **'Enabled, secret generated'**
  String get platformAdminAuditEnabledGenerated;

  /// TASK78 п.3: журнал — действие 'secret_rotated'.
  ///
  /// In en, this message translates to:
  /// **'Secret rotated'**
  String get platformAdminAuditRotated;

  /// TASK78 п.3: журнал — действие 'disabled'.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get platformAdminAuditDisabled;

  /// Issue #49: заголовок экрана «Мои боты» + пункт входа в настройках.
  ///
  /// In en, this message translates to:
  /// **'My bots'**
  String get myBotsTitle;

  /// Issue #49: пустое состояние «Моих ботов» — объясняет, что такое бот (экран виден всем, не только тем, кто уже знает про ботов).
  ///
  /// In en, this message translates to:
  /// **'No bots yet. A bot is a program that posts to chats under its own account using an access token: deploy notifications, reminders, integrations. Create one, add it to your chats — or make it public so others can find it in search.'**
  String get myBotsEmpty;

  /// Issue #49: переключатель видимости бота в поиске (диалог создания).
  ///
  /// In en, this message translates to:
  /// **'Visible in search'**
  String get myBotsDiscoverable;

  /// Issue #49: пояснение к переключателю видимости.
  ///
  /// In en, this message translates to:
  /// **'Anyone can find the bot and add it to their chats'**
  String get myBotsDiscoverableSubtitle;

  /// Issue #49: бейдж discoverable-бота в списке «Моих ботов».
  ///
  /// In en, this message translates to:
  /// **'in search'**
  String get myBotsPublicBadge;

  /// Issue #49: пункт меню — включить видимость бота.
  ///
  /// In en, this message translates to:
  /// **'Show in search'**
  String get myBotsMakeDiscoverable;

  /// Issue #49: пункт меню — выключить видимость бота.
  ///
  /// In en, this message translates to:
  /// **'Hide from search'**
  String get myBotsMakeHidden;

  /// Issue #49: пункт меню — список комнат бота.
  ///
  /// In en, this message translates to:
  /// **'Bot\'s chats'**
  String get myBotsRooms;

  /// Issue #49: заголовок шторки с комнатами бота.
  ///
  /// In en, this message translates to:
  /// **'Chats — {name}'**
  String myBotsRoomsTitle(String name);

  /// Issue #49: пустое состояние списка комнат бота.
  ///
  /// In en, this message translates to:
  /// **'The bot is not in any chats yet'**
  String get myBotsRoomsEmpty;

  /// Issue #49: кнопка отзыва бота из комнаты.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get myBotsRevoke;

  /// Issue #49: заголовок confirm-диалога отзыва.
  ///
  /// In en, this message translates to:
  /// **'Remove bot from this chat?'**
  String get myBotsRevokeConfirmTitle;

  /// Issue #49: тело confirm-диалога отзыва — что именно произойдёт.
  ///
  /// In en, this message translates to:
  /// **'The bot will leave the chat. Its messages stay; the bot can be added back later.'**
  String get myBotsRevokeConfirmBody;

  /// Issue #49: снекбар после успешного отзыва.
  ///
  /// In en, this message translates to:
  /// **'Bot removed from the chat'**
  String get myBotsRevoked;

  /// Issue #49: человекочитаемая ошибка лимита ботов (BotLimitExceededException).
  ///
  /// In en, this message translates to:
  /// **'Bot limit reached ({limit}). Rotate a token or reuse an existing bot instead of creating a new one.'**
  String myBotsLimitReached(int limit);

  /// TASK77 итер.3: заголовок поля описания бота в «Моих ботах» — текст, который читают в каталоге.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get myBotsDescription;

  /// TASK77 итер.3: подсказка «Моих ботов», когда описание не задано.
  ///
  /// In en, this message translates to:
  /// **'No description — the catalog will show this bot without explaining what it does'**
  String get myBotsDescriptionEmpty;

  /// TASK77 итер.3: пункт меню бота — открыть диалог редактирования описания.
  ///
  /// In en, this message translates to:
  /// **'Edit description'**
  String get myBotsEditDescription;

  /// TASK77 итер.3: placeholder текстового поля описания бота.
  ///
  /// In en, this message translates to:
  /// **'What does this bot do'**
  String get myBotsDescriptionHint;

  /// TASK77 итер.3: заголовок мини-каталога ботов, открываемого из настроек чата (гейт — админ чата).
  ///
  /// In en, this message translates to:
  /// **'Add a bot'**
  String get botCatalogTitle;

  /// TASK77 итер.3: вводный текст каталога — режим чтения как главный trust-сигнал.
  ///
  /// In en, this message translates to:
  /// **'The bot will get access to this chat. Check what it reads — that is the main thing to verify before letting someone else\'s program in.'**
  String get botCatalogIntro;

  /// TASK77 итер.3: пустой каталог (в тенанте нет discoverable-ботов).
  ///
  /// In en, this message translates to:
  /// **'No public bots yet. A bot appears in the catalog only when its owner turns on search visibility.'**
  String get botCatalogEmpty;

  /// TASK77 итер.3: ошибка загрузки каталога ботов.
  ///
  /// In en, this message translates to:
  /// **'Could not load the bot catalog'**
  String get botCatalogLoadFailed;

  /// TASK77 итер.3: кнопка подключения бота из каталога в текущий чат.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get botCatalogConnect;

  /// TASK77 итер.3: снекбар после успешного подключения бота из каталога.
  ///
  /// In en, this message translates to:
  /// **'Bot «{name}» connected to the chat'**
  String botCatalogConnected(String name);

  /// TASK77 итер.3: заглушка вместо описания бота в каталоге/карточке.
  ///
  /// In en, this message translates to:
  /// **'The author added no description'**
  String get botCatalogNoDescription;

  /// TASK77 итер.3: заголовок карточки бота (тап по боту в участниках / шапке 1:1).
  ///
  /// In en, this message translates to:
  /// **'Bot'**
  String get botCardTitle;

  /// Заявка #138: пункт меню аватара для бота — вместо «профиля контакта».
  ///
  /// In en, this message translates to:
  /// **'Bot card'**
  String get openBotCardAction;

  /// TASK77 итер.3: владелец бота в карточке — отображаемое имя либо email.
  ///
  /// In en, this message translates to:
  /// **'Owner: {owner}'**
  String botCardOwner(String owner);

  /// TASK77 итер.3: подзаголовок списка slash-команд в карточке бота.
  ///
  /// In en, this message translates to:
  /// **'Commands'**
  String get botCardCommandsTitle;

  /// TASK77 итер.3: кнопка карточки — выбрать чат, куда подключить бота (только чаты, где caller админ).
  ///
  /// In en, this message translates to:
  /// **'Add to a chat…'**
  String get botCardAddToRoom;

  /// TASK77 итер.3: кнопка карточки — отключить бота от текущего чата (гейт — админ чата).
  ///
  /// In en, this message translates to:
  /// **'Disconnect from this chat'**
  String get botCardRemoveFromRoom;

  /// TASK77 итер.3: заголовок confirm-диалога отключения бота от чата.
  ///
  /// In en, this message translates to:
  /// **'Disconnect the bot?'**
  String get botCardRemoveConfirmTitle;

  /// TASK77 итер.3: тело confirm-диалога отключения бота.
  ///
  /// In en, this message translates to:
  /// **'«{name}» will leave the chat and stop receiving its messages. What the bot already wrote stays.'**
  String botCardRemoveConfirmBody(String name);

  /// TASK77 итер.3: подтверждающая кнопка отключения бота от чата.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get botCardRemoveAction;

  /// TASK77 итер.3: снекбар после отключения бота от чата.
  ///
  /// In en, this message translates to:
  /// **'Bot disconnected from the chat'**
  String get botCardRemoved;

  /// TASK77 итер.3: карточка не открылась — бот непубличный и не в общих чатах, либо чужой тенант.
  ///
  /// In en, this message translates to:
  /// **'This bot is not available'**
  String get botCardUnavailable;

  /// TASK77 итер.3: снекбар после подключения бота в выбранный из карточки чат.
  ///
  /// In en, this message translates to:
  /// **'Bot added to «{room}»'**
  String botCardAddedToRoom(String room);

  /// TASK77 итер.3: заголовок пикера чатов в карточке бота.
  ///
  /// In en, this message translates to:
  /// **'Which chat to add it to'**
  String get botCardPickRoomTitle;

  /// TASK77 итер.3: пустой пикер чатов — caller нигде не админ, подключать некуда.
  ///
  /// In en, this message translates to:
  /// **'No chats where you are the owner or an admin — only a chat admin can connect a bot'**
  String get botCardNoAdminRooms;

  /// TASK77 итер.3: заголовок предупреждения о webhook-подписках без botId, которые режим чтения не фильтрует.
  ///
  /// In en, this message translates to:
  /// **'Privacy will not apply everywhere'**
  String get botsPrivacyUnboundTitle;

  /// TASK77 итер.3: честное предупреждение при сужении режима чтения — где приватность не сработает (follow-up итер.2, найденный на проде).
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{One event subscription was created by the platform administrator and is not bound to the bot, so the read mode does not apply to it.} other{{count} event subscriptions were created by the platform administrator and are not bound to the bot, so the read mode does not apply to them.}} History reading is restricted for the bot, but the event stream will keep flowing in full.'**
  String botsPrivacyUnboundBody(int count);

  /// TASK60: заголовок дашборда мониторинга Connect Pulse + пункт входа в настройках.
  ///
  /// In en, this message translates to:
  /// **'Monitoring'**
  String get pulseTitle;

  /// TASK60: state «нет доступа» — сервер отдал MessengerNotAuthenticatedException (email не в PULSE_ADMIN_EMAILS).
  ///
  /// In en, this message translates to:
  /// **'You don\'t have access to monitoring.'**
  String get pulseNoAccess;

  /// TASK60: empty-state дашборда — ни папок, ни мониторов.
  ///
  /// In en, this message translates to:
  /// **'No monitors yet'**
  String get pulseEmpty;

  /// TASK60: ошибка загрузки списка папок/мониторов.
  ///
  /// In en, this message translates to:
  /// **'Failed to load monitoring'**
  String get pulseLoadFailed;

  /// issue #135: транспортный отказ (таймаут/сокет) на загрузке мониторинга. Человеку показываем причину словами, а не текст исключения.
  ///
  /// In en, this message translates to:
  /// **'No connection to the server'**
  String get pulseLoadFailedOffline;

  /// TASK60: снекбар неуспеха мутации (create/rename/delete/pause/rotate/ack).
  ///
  /// In en, this message translates to:
  /// **'Action failed — try again'**
  String get pulseActionFailed;

  /// TASK60: пункт «＋»-меню — создать папку.
  ///
  /// In en, this message translates to:
  /// **'Folder'**
  String get pulseAddFolder;

  /// TASK60: пункт «＋»-меню — создать монитор.
  ///
  /// In en, this message translates to:
  /// **'Monitor'**
  String get pulseAddMonitor;

  /// TASK60: заголовок диалога создания папки.
  ///
  /// In en, this message translates to:
  /// **'New folder'**
  String get pulseNewFolder;

  /// TASK60: заголовок диалога создания монитора.
  ///
  /// In en, this message translates to:
  /// **'New monitor'**
  String get pulseNewMonitor;

  /// TASK60: label поля имени папки/монитора.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get pulseNameLabel;

  /// TASK60: подсказка поля имени папки.
  ///
  /// In en, this message translates to:
  /// **'e.g. Production'**
  String get pulseFolderNameHint;

  /// TASK60: подсказка поля имени монитора.
  ///
  /// In en, this message translates to:
  /// **'e.g. Nightly backup'**
  String get pulseMonitorNameHint;

  /// TASK60: кнопка подтверждения создания папки/монитора/правила.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get pulseCreate;

  /// TASK60: пункт меню / кнопка переименования папки.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get pulseRename;

  /// TASK60: label выбора родительской папки при создании папки/монитора.
  ///
  /// In en, this message translates to:
  /// **'Folder'**
  String get pulseParentFolderLabel;

  /// TASK60: пункт «корень дерева» в выборе папки (folderId/parentId = null).
  ///
  /// In en, this message translates to:
  /// **'Root'**
  String get pulseFolderRoot;

  /// TASK60: label выбора ожидаемого интервала сигналов монитора.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get pulsePeriodLabel;

  /// TASK60: label поля допуска (graceSeconds) сверх периода до перехода в down.
  ///
  /// In en, this message translates to:
  /// **'Grace period (sec)'**
  String get pulseGraceLabel;

  /// TASK60: вариант периода — 60 секунд.
  ///
  /// In en, this message translates to:
  /// **'60 sec'**
  String get pulsePeriod60s;

  /// TASK60: вариант периода — 5 минут.
  ///
  /// In en, this message translates to:
  /// **'5 min'**
  String get pulsePeriod5m;

  /// TASK60: вариант периода — 15 минут.
  ///
  /// In en, this message translates to:
  /// **'15 min'**
  String get pulsePeriod15m;

  /// Вариант периода — 30 минут (шаг планировщиков «раз в полчаса»).
  ///
  /// In en, this message translates to:
  /// **'30 min'**
  String get pulsePeriod30m;

  /// TASK60: вариант периода — 1 час.
  ///
  /// In en, this message translates to:
  /// **'1 hour'**
  String get pulsePeriod1h;

  /// TASK60: вариант периода — 24 часа.
  ///
  /// In en, this message translates to:
  /// **'24 hours'**
  String get pulsePeriod24h;

  /// TASK60: подзаголовок строки монитора — относительное время последнего сигнала.
  ///
  /// In en, this message translates to:
  /// **'signal {when}'**
  String pulseLastSignal(String when);

  /// TASK60: подзаголовок монитора, который ещё ни разу не стучался (lastBeatAt == null).
  ///
  /// In en, this message translates to:
  /// **'no signal yet'**
  String get pulseNoSignal;

  /// TASK60: бейдж статуса late (просрочка в пределах grace).
  ///
  /// In en, this message translates to:
  /// **'late'**
  String get pulseBadgeLate;

  /// TASK60: бейдж статуса down (сигнал не пришёл за period+grace).
  ///
  /// In en, this message translates to:
  /// **'down'**
  String get pulseBadgeDown;

  /// TASK60: бейдж/подпись приостановленного монитора.
  ///
  /// In en, this message translates to:
  /// **'paused'**
  String get pulsePaused;

  /// TASK60: строка периода/допуска в detail-листе монитора.
  ///
  /// In en, this message translates to:
  /// **'Period {period} · grace {grace}s'**
  String pulseDetailPeriodGrace(String period, int grace);

  /// TASK60: label строки последнего сигнала в detail-листе монитора.
  ///
  /// In en, this message translates to:
  /// **'Last signal'**
  String get pulseLastSignalLabel;

  /// TASK60: заголовок секции инцидентов в detail-листе монитора.
  ///
  /// In en, this message translates to:
  /// **'Incidents'**
  String get pulseIncidents;

  /// TASK60: empty-state секции инцидентов.
  ///
  /// In en, this message translates to:
  /// **'No incidents'**
  String get pulseNoIncidents;

  /// TASK60: кнопка «Взять в работу» на непринятом открытом инциденте.
  ///
  /// In en, this message translates to:
  /// **'Take'**
  String get pulseAck;

  /// TASK60: пометка открытого (неразрешённого) инцидента.
  ///
  /// In en, this message translates to:
  /// **'open'**
  String get pulseIncidentOpen;

  /// TASK60: пометка разрешённого инцидента.
  ///
  /// In en, this message translates to:
  /// **'resolved'**
  String get pulseIncidentResolved;

  /// TASK60: пометка инцидента, принятого в работу (ackedAt задан).
  ///
  /// In en, this message translates to:
  /// **'in progress'**
  String get pulseIncidentAcked;

  /// TASK60: действие «Пауза» монитора.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pulsePause;

  /// TASK60: действие «Возобновить» монитора.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get pulseResume;

  /// TASK60: действие ротации beat-токена монитора.
  ///
  /// In en, this message translates to:
  /// **'Regenerate token'**
  String get pulseRotateToken;

  /// TASK60: действие удаления монитора/папки/правила.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get pulseDelete;

  /// TASK60: заголовок confirm-диалога удаления монитора.
  ///
  /// In en, this message translates to:
  /// **'Delete monitor?'**
  String get pulseDeleteMonitorConfirmTitle;

  /// TASK60: тело confirm-диалога удаления монитора.
  ///
  /// In en, this message translates to:
  /// **'The monitor and its beat token will stop working and its history will be removed.'**
  String get pulseDeleteMonitorConfirmBody;

  /// TASK60: заголовок confirm-диалога удаления папки.
  ///
  /// In en, this message translates to:
  /// **'Delete folder?'**
  String get pulseDeleteFolderConfirmTitle;

  /// TASK60: тело confirm-диалога удаления папки (удаляется только пустая).
  ///
  /// In en, this message translates to:
  /// **'Only empty folders can be deleted.'**
  String get pulseDeleteFolderConfirmBody;

  /// TASK60: снекбар — сервер отказал в удалении непустой папки.
  ///
  /// In en, this message translates to:
  /// **'Folder is not empty'**
  String get pulseFolderNotEmpty;

  /// TASK60: заголовок one-time диалога с URL для heartbeat.
  ///
  /// In en, this message translates to:
  /// **'Beat URL'**
  String get pulseBeatUrlLabel;

  /// issue #143: токен показывается отдельным полем — в адрес он больше не входит.
  ///
  /// In en, this message translates to:
  /// **'Token'**
  String get pulseBeatTokenLabel;

  /// TASK60: предупреждение, что beat-токен показывается один раз.
  ///
  /// In en, this message translates to:
  /// **'Copy this now — the token is shown only once.'**
  String get pulseBeatUrlOnce;

  /// TASK60: подпись над готовым curl-сниппетом в one-time диалоге.
  ///
  /// In en, this message translates to:
  /// **'Ready-to-use snippet:'**
  String get pulseCurlHint;

  /// TASK60: tooltip кнопки копирования в буфер.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get pulseCopy;

  /// TASK60: снекбар после копирования beatUrl/curl в буфер.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get pulseCopied;

  /// TASK60: заголовок экрана/кнопки правил оповещения для scope (папка/монитор).
  ///
  /// In en, this message translates to:
  /// **'Alerts'**
  String get pulseAlerts;

  /// TASK60: кнопка добавления правила оповещения.
  ///
  /// In en, this message translates to:
  /// **'Add rule'**
  String get pulseAddRule;

  /// TASK60: empty-state списка правил для scope.
  ///
  /// In en, this message translates to:
  /// **'No alert rules'**
  String get pulseNoRules;

  /// TASK60: label выбора комнаты-получателя карточек алерта.
  ///
  /// In en, this message translates to:
  /// **'Room'**
  String get pulseRoomLabel;

  /// TASK60: плейсхолдер выбора комнаты в диалоге правила.
  ///
  /// In en, this message translates to:
  /// **'Pick a room'**
  String get pulsePickRoom;

  /// TASK60: label выбора минимальной severity правила.
  ///
  /// In en, this message translates to:
  /// **'Minimum severity'**
  String get pulseMinSeverityLabel;

  /// Текущий статус монитора в карточке. Не путать с pulseMinSeverityLabel: тот про ПОРОГ правила оповещения, этот про то, что с монитором сейчас.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get pulseStatusLabel;

  /// TASK60: severity warn (человекочитаемо).
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get pulseSeverityWarn;

  /// TASK60: severity error (человекочитаемо).
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get pulseSeverityError;

  /// TASK60: severity down (человекочитаемо).
  ///
  /// In en, this message translates to:
  /// **'Down'**
  String get pulseSeverityDown;

  /// TASK60: label необязательного поля escalateAfterMinutes.
  ///
  /// In en, this message translates to:
  /// **'Escalate after (min)'**
  String get pulseEscalateAfterLabel;

  /// TASK60: label поля CSV MUID-ов уровня 1 эскалации.
  ///
  /// In en, this message translates to:
  /// **'Responsible (MUID)'**
  String get pulseLevel1Label;

  /// TASK60: подсказка под полем level1UserIds (CSV MUID).
  ///
  /// In en, this message translates to:
  /// **'Comma-separated messenger user ids to DM on escalation.'**
  String get pulseLevel1Helper;

  /// TASK79: кнопка/заголовок раздела участников папки или монитора.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get pulseMembers;

  /// TASK79: заголовок экрана участников с именем объекта.
  ///
  /// In en, this message translates to:
  /// **'Members · {name}'**
  String pulseMembersOf(String name);

  /// TASK79: кнопка добавления участника к папке/монитору.
  ///
  /// In en, this message translates to:
  /// **'Add member'**
  String get pulseAddMember;

  /// TASK79: действие «убрать участника» в списке участников.
  ///
  /// In en, this message translates to:
  /// **'Revoke access'**
  String get pulseRemoveMember;

  /// TASK79: пустой список участников.
  ///
  /// In en, this message translates to:
  /// **'No members yet'**
  String get pulseNoMembers;

  /// TASK79: роль владельца объекта мониторинга.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get pulseRoleOwner;

  /// TASK79: роль администратора объекта мониторинга.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get pulseRoleAdmin;

  /// TASK79: роль наблюдателя — видит статусы и инциденты, ничего не меняет.
  ///
  /// In en, this message translates to:
  /// **'Viewer'**
  String get pulseRoleViewer;

  /// TASK79: подпись выпадашки выбора роли.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get pulseRoleLabel;

  /// TASK79: пометка унаследованного членства — убирать участника надо в папке-предке.
  ///
  /// In en, this message translates to:
  /// **'Inherited from folder'**
  String get pulseRoleInherited;

  /// TASK79: подсказка при попытке изменить унаследованное членство.
  ///
  /// In en, this message translates to:
  /// **'Access comes from a parent folder. Change it there.'**
  String get pulseMemberInheritedHint;

  /// TASK79: сервер отклонил снятие последнего владельца (LastOwnerCannotDemoteException).
  ///
  /// In en, this message translates to:
  /// **'The last owner cannot be removed or demoted.'**
  String get pulseLastOwnerError;

  /// TASK79: заголовок выбора пользователя при добавлении участника.
  ///
  /// In en, this message translates to:
  /// **'Pick a person'**
  String get pulsePickMember;

  /// TASK79: подсказка в поле поиска пользователя.
  ///
  /// In en, this message translates to:
  /// **'Email or nickname'**
  String get pulseMemberSearchHint;

  /// TASK79: поиск пользователей ничего не нашёл.
  ///
  /// In en, this message translates to:
  /// **'Nobody found'**
  String get pulseMemberSearchEmpty;

  /// TASK79: подпись в карточке монитора для роли viewer — управление скрыто.
  ///
  /// In en, this message translates to:
  /// **'You have view-only access'**
  String get pulseReadOnlyHint;

  /// TASK60: строка правила в списке — минимальная severity и комната.
  ///
  /// In en, this message translates to:
  /// **'≥ {severity} → room {room}'**
  String pulseRuleSummary(String severity, String room);

  /// TASK60: действие удаления правила (long-press / ⋯).
  ///
  /// In en, this message translates to:
  /// **'Delete rule'**
  String get pulseDeleteRule;

  /// No description provided for @contactTitle.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get contactTitle;

  /// No description provided for @contactCustomNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Custom name'**
  String get contactCustomNameLabel;

  /// No description provided for @contactCustomNameHelper.
  ///
  /// In en, this message translates to:
  /// **'Only you see it — in the chat list and participants'**
  String get contactCustomNameHelper;

  /// No description provided for @contactNoteLabel.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get contactNoteLabel;

  /// No description provided for @contactNoteHelper.
  ///
  /// In en, this message translates to:
  /// **'Private note about this contact'**
  String get contactNoteHelper;

  /// No description provided for @contactSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get contactSave;

  /// No description provided for @contactSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get contactSaved;

  /// No description provided for @contactSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to save'**
  String get contactSaveFailed;

  /// No description provided for @contactLabelsTitle.
  ///
  /// In en, this message translates to:
  /// **'Labels'**
  String get contactLabelsTitle;

  /// No description provided for @contactNewLabel.
  ///
  /// In en, this message translates to:
  /// **'New label'**
  String get contactNewLabel;

  /// No description provided for @contactNewLabelHint.
  ///
  /// In en, this message translates to:
  /// **'E.g.: office, Moscow…'**
  String get contactNewLabelHint;

  /// No description provided for @contactCreate.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get contactCreate;

  /// No description provided for @contactCreateLabelFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to create label'**
  String get contactCreateLabelFailed;

  /// No description provided for @contactRenameLabelMenu.
  ///
  /// In en, this message translates to:
  /// **'Rename “{name}”'**
  String contactRenameLabelMenu(Object name);

  /// No description provided for @contactRenameLabelTitle.
  ///
  /// In en, this message translates to:
  /// **'Rename label'**
  String get contactRenameLabelTitle;

  /// No description provided for @contactDeleteLabel.
  ///
  /// In en, this message translates to:
  /// **'Delete label'**
  String get contactDeleteLabel;

  /// No description provided for @contactDeleteLabelConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete label “{name}”?'**
  String contactDeleteLabelConfirm(Object name);

  /// No description provided for @contactDeleteLabelBody.
  ///
  /// In en, this message translates to:
  /// **'The label will be removed from all contacts.'**
  String get contactDeleteLabelBody;

  /// No description provided for @contactDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get contactDelete;

  /// No description provided for @contactRenameFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to rename'**
  String get contactRenameFailed;

  /// No description provided for @contactDeleteLabelFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete label'**
  String get contactDeleteLabelFailed;

  /// No description provided for @contactLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load contact'**
  String get contactLoadFailed;

  /// No description provided for @contactBlock.
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get contactBlock;

  /// No description provided for @contactUnblock.
  ///
  /// In en, this message translates to:
  /// **'Unblock'**
  String get contactUnblock;

  /// No description provided for @contactBlocked.
  ///
  /// In en, this message translates to:
  /// **'Blocked'**
  String get contactBlocked;

  /// No description provided for @contactBlockConfirm.
  ///
  /// In en, this message translates to:
  /// **'Block {name}?'**
  String contactBlockConfirm(Object name);

  /// No description provided for @contactBlockBody.
  ///
  /// In en, this message translates to:
  /// **'They won\'t be able to message you, and you both stop getting notifications from each other. You can undo this later.'**
  String get contactBlockBody;

  /// No description provided for @contactBlockFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to block'**
  String get contactBlockFailed;

  /// No description provided for @contactUnblockFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to unblock'**
  String get contactUnblockFailed;

  /// No description provided for @contactUnblocked.
  ///
  /// In en, this message translates to:
  /// **'Unblocked'**
  String get contactUnblocked;

  /// No description provided for @sharedContactListTitle.
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get sharedContactListTitle;

  /// No description provided for @sharedContactListAddAll.
  ///
  /// In en, this message translates to:
  /// **'Add all'**
  String get sharedContactListAddAll;

  /// No description provided for @sharedContactShareLabel.
  ///
  /// In en, this message translates to:
  /// **'Share list'**
  String get sharedContactShareLabel;

  /// No description provided for @sharedContactTitle.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get sharedContactTitle;

  /// No description provided for @sharedContactAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get sharedContactAdd;

  /// No description provided for @sharedContactAlreadyKnown.
  ///
  /// In en, this message translates to:
  /// **'Already in list'**
  String get sharedContactAlreadyKnown;

  /// No description provided for @sharedContactShare.
  ///
  /// In en, this message translates to:
  /// **'Share contact'**
  String get sharedContactShare;

  /// No description provided for @contactAddedToContacts.
  ///
  /// In en, this message translates to:
  /// **'Added to contacts'**
  String get contactAddedToContacts;

  /// No description provided for @contactRequestOfferTitle.
  ///
  /// In en, this message translates to:
  /// **'Can\'t message directly'**
  String get contactRequestOfferTitle;

  /// No description provided for @contactRequestOfferBody.
  ///
  /// In en, this message translates to:
  /// **'{name} limited who can message them. Send a request with your card — they decide whether to reply.'**
  String contactRequestOfferBody(Object name);

  /// No description provided for @contactRequestSend.
  ///
  /// In en, this message translates to:
  /// **'Send request'**
  String get contactRequestSend;

  /// No description provided for @contactRequestSent.
  ///
  /// In en, this message translates to:
  /// **'Request sent'**
  String get contactRequestSent;

  /// No description provided for @contactRequestSendFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t send the request'**
  String get contactRequestSendFailed;

  /// No description provided for @contactRequestCooldown.
  ///
  /// In en, this message translates to:
  /// **'You recently sent a request — try again later'**
  String get contactRequestCooldown;

  /// No description provided for @requestsTitle.
  ///
  /// In en, this message translates to:
  /// **'Message requests'**
  String get requestsTitle;

  /// No description provided for @requestsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No requests'**
  String get requestsEmpty;

  /// No description provided for @requestsEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'When someone who isn\'t in your contacts wants to message you, their request shows up here.'**
  String get requestsEmptyHint;

  /// No description provided for @requestsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load requests'**
  String get requestsLoadFailed;

  /// No description provided for @requestWantsToConnect.
  ///
  /// In en, this message translates to:
  /// **'wants to connect'**
  String get requestWantsToConnect;

  /// No description provided for @requestAccept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get requestAccept;

  /// No description provided for @requestDecline.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get requestDecline;

  /// No description provided for @requestDeclined.
  ///
  /// In en, this message translates to:
  /// **'Request declined'**
  String get requestDeclined;

  /// No description provided for @requestActionFailed.
  ///
  /// In en, this message translates to:
  /// **'Action failed'**
  String get requestActionFailed;

  /// No description provided for @contactSaveToContacts.
  ///
  /// In en, this message translates to:
  /// **'Save to contacts'**
  String get contactSaveToContacts;

  /// No description provided for @contactShareMyCard.
  ///
  /// In en, this message translates to:
  /// **'Share my card'**
  String get contactShareMyCard;

  /// No description provided for @contactShareCardFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t share the card'**
  String get contactShareCardFailed;

  /// No description provided for @chatIntroConnected.
  ///
  /// In en, this message translates to:
  /// **'You\'re now connected — say hello 👋'**
  String get chatIntroConnected;

  /// No description provided for @peopleTitle.
  ///
  /// In en, this message translates to:
  /// **'People'**
  String get peopleTitle;

  /// No description provided for @peopleAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get peopleAll;

  /// No description provided for @peopleEmpty.
  ///
  /// In en, this message translates to:
  /// **'No contacts yet'**
  String get peopleEmpty;

  /// No description provided for @peopleEmptyLabel.
  ///
  /// In en, this message translates to:
  /// **'No one with this label yet — assign labels from a contact\'s profile'**
  String get peopleEmptyLabel;

  /// No description provided for @peopleLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load'**
  String get peopleLoadFailed;

  /// No description provided for @folderPickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Folders for “{name}”'**
  String folderPickerTitle(Object name);

  /// No description provided for @folderPickerEmpty.
  ///
  /// In en, this message translates to:
  /// **'No folders yet — create the first one and this chat will be added to it. One chat can be in several folders.'**
  String get folderPickerEmpty;

  /// No description provided for @folderNewRow.
  ///
  /// In en, this message translates to:
  /// **'New folder…'**
  String get folderNewRow;

  /// No description provided for @folderNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New folder'**
  String get folderNewTitle;

  /// No description provided for @folderNameHint.
  ///
  /// In en, this message translates to:
  /// **'Folder name'**
  String get folderNameHint;

  /// No description provided for @folderCreateFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to create folder'**
  String get folderCreateFailed;

  /// No description provided for @folderRenameMenu.
  ///
  /// In en, this message translates to:
  /// **'Rename “{name}”'**
  String folderRenameMenu(Object name);

  /// No description provided for @folderRenameTitle.
  ///
  /// In en, this message translates to:
  /// **'Rename folder'**
  String get folderRenameTitle;

  /// No description provided for @folderDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete folder'**
  String get folderDelete;

  /// No description provided for @folderDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete folder “{name}”?'**
  String folderDeleteConfirm(Object name);

  /// No description provided for @folderDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Chats will remain — only the folder is deleted.'**
  String get folderDeleteBody;

  /// No description provided for @folderChangeFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to update folder'**
  String get folderChangeFailed;

  /// No description provided for @folderDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete folder'**
  String get folderDeleteFailed;

  /// No description provided for @peopleSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by name or @username'**
  String get peopleSearchHint;

  /// No description provided for @peopleCount.
  ///
  /// In en, this message translates to:
  /// **'Contacts · {count}'**
  String peopleCount(Object count);

  /// No description provided for @peopleNotFound.
  ///
  /// In en, this message translates to:
  /// **'Nothing found'**
  String get peopleNotFound;

  /// No description provided for @peopleWrite.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get peopleWrite;

  /// No description provided for @peopleProfile.
  ///
  /// In en, this message translates to:
  /// **'Contact profile'**
  String get peopleProfile;

  /// No description provided for @folderChatCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{empty} one{{count} chat} other{{count} chats}}'**
  String folderChatCount(num count);

  /// No description provided for @folderDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get folderDone;

  /// No description provided for @folderDoneN.
  ///
  /// In en, this message translates to:
  /// **'Done · {count}'**
  String folderDoneN(Object count);

  /// No description provided for @folderOk.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get folderOk;

  /// No description provided for @folderPickerHeader.
  ///
  /// In en, this message translates to:
  /// **'Add to folder'**
  String get folderPickerHeader;

  /// No description provided for @lastSeenJustNow.
  ///
  /// In en, this message translates to:
  /// **'last seen just now'**
  String get lastSeenJustNow;

  /// No description provided for @lastSeenMinutes.
  ///
  /// In en, this message translates to:
  /// **'last seen {count} min ago'**
  String lastSeenMinutes(Object count);

  /// No description provided for @lastSeenToday.
  ///
  /// In en, this message translates to:
  /// **'last seen today at {time}'**
  String lastSeenToday(Object time);

  /// No description provided for @lastSeenYesterday.
  ///
  /// In en, this message translates to:
  /// **'last seen yesterday at {time}'**
  String lastSeenYesterday(Object time);

  /// No description provided for @lastSeenDate.
  ///
  /// In en, this message translates to:
  /// **'last seen {date}'**
  String lastSeenDate(Object date);

  /// No description provided for @lastSeenOnline.
  ///
  /// In en, this message translates to:
  /// **'online'**
  String get lastSeenOnline;

  /// No description provided for @cardEditorTitle.
  ///
  /// In en, this message translates to:
  /// **'My card'**
  String get cardEditorTitle;

  /// No description provided for @cardSectionStyle.
  ///
  /// In en, this message translates to:
  /// **'Style'**
  String get cardSectionStyle;

  /// No description provided for @cardSectionFields.
  ///
  /// In en, this message translates to:
  /// **'About you'**
  String get cardSectionFields;

  /// No description provided for @cardTemplatePhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get cardTemplatePhoto;

  /// No description provided for @cardTemplateGradient.
  ///
  /// In en, this message translates to:
  /// **'Gradient'**
  String get cardTemplateGradient;

  /// No description provided for @cardTemplateMonogram.
  ///
  /// In en, this message translates to:
  /// **'Monogram'**
  String get cardTemplateMonogram;

  /// No description provided for @cardFontClassic.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get cardFontClassic;

  /// No description provided for @cardFontBold.
  ///
  /// In en, this message translates to:
  /// **'Bold'**
  String get cardFontBold;

  /// No description provided for @cardFontAiry.
  ///
  /// In en, this message translates to:
  /// **'Airy'**
  String get cardFontAiry;

  /// No description provided for @cardFontMono.
  ///
  /// In en, this message translates to:
  /// **'Mono'**
  String get cardFontMono;

  /// No description provided for @cardColorAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get cardColorAuto;

  /// No description provided for @cardPickPhoto.
  ///
  /// In en, this message translates to:
  /// **'Choose photo'**
  String get cardPickPhoto;

  /// No description provided for @cardPhotoUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to upload photo'**
  String get cardPhotoUploadFailed;

  /// No description provided for @cardAboutLabel.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get cardAboutLabel;

  /// No description provided for @cardJobTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Job title'**
  String get cardJobTitleLabel;

  /// No description provided for @cardCompanyLabel.
  ///
  /// In en, this message translates to:
  /// **'Company'**
  String get cardCompanyLabel;

  /// No description provided for @cardPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get cardPhoneLabel;

  /// No description provided for @cardEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get cardEmailLabel;

  /// No description provided for @cardWebsiteLabel.
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get cardWebsiteLabel;

  /// No description provided for @cardVisibilityEveryone.
  ///
  /// In en, this message translates to:
  /// **'Visible to everyone'**
  String get cardVisibilityEveryone;

  /// No description provided for @cardVisibilityContacts.
  ///
  /// In en, this message translates to:
  /// **'Contacts only'**
  String get cardVisibilityContacts;

  /// No description provided for @cardVisibilityHint.
  ///
  /// In en, this message translates to:
  /// **'Fields with a lock are visible only to your contacts (people you share a chat with)'**
  String get cardVisibilityHint;

  /// No description provided for @cardSaved.
  ///
  /// In en, this message translates to:
  /// **'Card saved'**
  String get cardSaved;

  /// No description provided for @cardSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to save card'**
  String get cardSaveFailed;

  /// No description provided for @cardDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete card'**
  String get cardDelete;

  /// No description provided for @cardDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete card?'**
  String get cardDeleteConfirmTitle;

  /// No description provided for @cardDeleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'The design and “about you” fields will be removed. This cannot be undone.'**
  String get cardDeleteConfirmBody;

  /// No description provided for @cardHiddenFieldsNote.
  ///
  /// In en, this message translates to:
  /// **'The full card is visible to contacts'**
  String get cardHiddenFieldsNote;

  /// No description provided for @settingsWhoCanMessageTitle.
  ///
  /// In en, this message translates to:
  /// **'Only contacts can message me'**
  String get settingsWhoCanMessageTitle;

  /// No description provided for @settingsWhoCanMessageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Only people you already share a chat with can start a new chat with you'**
  String get settingsWhoCanMessageSubtitle;

  /// No description provided for @settingsShowCardsOnCallTitle.
  ///
  /// In en, this message translates to:
  /// **'Cards on call screen'**
  String get settingsShowCardsOnCallTitle;

  /// No description provided for @settingsShowCardsOnCallSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show the caller\'s card full-screen on incoming calls'**
  String get settingsShowCardsOnCallSubtitle;

  /// No description provided for @settingsPresenceVisibleTitle.
  ///
  /// In en, this message translates to:
  /// **'Show when I\'m online'**
  String get settingsPresenceVisibleTitle;

  /// No description provided for @settingsPresenceVisibleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Peers can see “online” and “last seen…”. If you turn this off, you won\'t see others\' status either'**
  String get settingsPresenceVisibleSubtitle;

  /// No description provided for @peopleSelectedCount.
  ///
  /// In en, this message translates to:
  /// **'Selected: {count}'**
  String peopleSelectedCount(int count);

  /// No description provided for @peopleAssignLabelAction.
  ///
  /// In en, this message translates to:
  /// **'Label'**
  String get peopleAssignLabelAction;

  /// No description provided for @peopleBatchLabelTitle.
  ///
  /// In en, this message translates to:
  /// **'Assign label · {count}'**
  String peopleBatchLabelTitle(int count);

  /// TASK64. Chip for the base profile when its language is unknown (profileLocale is null). When it is known, profileLangDefault is used instead.
  ///
  /// In en, this message translates to:
  /// **'Primary'**
  String get profileLangBase;

  /// TASK64. Chip for the base profile: it is what everyone falls back to, and the locale tells the owner which language it is written in.
  ///
  /// In en, this message translates to:
  /// **'Default · {locale}'**
  String profileLangDefault(String locale);

  /// TASK64. Long-press action on a language chip: this version becomes the base one everybody sees when their own language is missing.
  ///
  /// In en, this message translates to:
  /// **'Make the default profile'**
  String get profileLangMakeDefault;

  /// TASK64. Subtitle under profileLangMakeDefault explaining who is affected.
  ///
  /// In en, this message translates to:
  /// **'People whose language is not filled in will see this version'**
  String get profileLangMakeDefaultHint;

  /// TASK64. Long-press action on a language chip: drop this translation entirely.
  ///
  /// In en, this message translates to:
  /// **'Delete the {locale} version'**
  String profileLangDelete(String locale);

  /// TASK64. Snack bar shown after a translation was removed.
  ///
  /// In en, this message translates to:
  /// **'{locale} version deleted'**
  String profileLangDeleted(String locale);

  /// TASK64. Snack bar shown after the base profile language was switched.
  ///
  /// In en, this message translates to:
  /// **'Default profile updated'**
  String get profileLangDefaultUpdated;

  /// TASK64. Snack bar shown when making a language default or deleting it failed.
  ///
  /// In en, this message translates to:
  /// **'Could not complete the action'**
  String get profileLangActionFailed;

  /// TASK64. Chip that opens the language picker for the profile.
  ///
  /// In en, this message translates to:
  /// **'+ Language'**
  String get profileLangAdd;

  /// TASK64. Title of the language picker dialog.
  ///
  /// In en, this message translates to:
  /// **'Add profile language'**
  String get profileLangAddTitle;

  /// No description provided for @profileLangHelper.
  ///
  /// In en, this message translates to:
  /// **'People using {locale} will see these fields. Empty fields fall back to the English or primary version.'**
  String profileLangHelper(String locale);

  /// No description provided for @profileLangSaved.
  ///
  /// In en, this message translates to:
  /// **'{locale} version saved'**
  String profileLangSaved(String locale);

  /// No description provided for @roomCustomNameAction.
  ///
  /// In en, this message translates to:
  /// **'Custom chat name'**
  String get roomCustomNameAction;

  /// No description provided for @roomCustomNameHint.
  ///
  /// In en, this message translates to:
  /// **'Visible only to you — others see the regular name'**
  String get roomCustomNameHint;

  /// No description provided for @roomCustomNameReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get roomCustomNameReset;

  /// No description provided for @roomAdminWriteBanAction.
  ///
  /// In en, this message translates to:
  /// **'Forbid writing'**
  String get roomAdminWriteBanAction;

  /// No description provided for @roomAdminWriteUnbanAction.
  ///
  /// In en, this message translates to:
  /// **'Allow writing'**
  String get roomAdminWriteUnbanAction;

  /// No description provided for @roomAdminWriteBanDurationTitle.
  ///
  /// In en, this message translates to:
  /// **'Forbid writing for…'**
  String get roomAdminWriteBanDurationTitle;

  /// No description provided for @roomAdminWriteBanHour.
  ///
  /// In en, this message translates to:
  /// **'1 hour'**
  String get roomAdminWriteBanHour;

  /// No description provided for @roomAdminWriteBanDay.
  ///
  /// In en, this message translates to:
  /// **'1 day'**
  String get roomAdminWriteBanDay;

  /// No description provided for @roomAdminWriteBanWeek.
  ///
  /// In en, this message translates to:
  /// **'7 days'**
  String get roomAdminWriteBanWeek;

  /// No description provided for @roomAdminWriteBanForever.
  ///
  /// In en, this message translates to:
  /// **'Forever'**
  String get roomAdminWriteBanForever;

  /// No description provided for @roomAdminWriteBannedUntil.
  ///
  /// In en, this message translates to:
  /// **'Forbidden until {until}'**
  String roomAdminWriteBannedUntil(String until);

  /// No description provided for @writeBannedForeverSnack.
  ///
  /// In en, this message translates to:
  /// **'An admin has forbidden you from writing in this chat'**
  String get writeBannedForeverSnack;

  /// No description provided for @writeBannedUntilSnack.
  ///
  /// In en, this message translates to:
  /// **'You cannot write in this chat until {until}'**
  String writeBannedUntilSnack(String until);

  /// TASK82: row-button on the task anchor bubble — opens the task discussion thread; {count} is the number of replies.
  ///
  /// In en, this message translates to:
  /// **'Discussion ({count})'**
  String threadOpenDiscussion(int count);

  /// TASK82: fallback title of the thread screen when the task subject is unknown.
  ///
  /// In en, this message translates to:
  /// **'Task discussion'**
  String get threadScreenTitle;

  /// TASK82: empty state of the task thread feed.
  ///
  /// In en, this message translates to:
  /// **'No replies yet. Ask a question about the task here.'**
  String get threadScreenEmpty;

  /// TASK83: tooltip on the task badge shown on the source message; {status} is the localized stage label.
  ///
  /// In en, this message translates to:
  /// **'Task: {status}'**
  String taskBadgeTooltip(String status);

  /// TASK83: task stage when a TaskLink exists but no ticket (task filed externally, work not started).
  ///
  /// In en, this message translates to:
  /// **'Filed'**
  String get taskStageCreated;

  /// TASK83: task stage 'new' (filed, not yet triaged).
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get taskStageNew;

  /// TASK83: task stage 'in_progress'.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get taskStageInProgress;

  /// TASK83: task stage 'accepted' (done / accepted).
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get taskStageAccepted;

  /// TASK83: task stage 'rejected' (closed without completion).
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get taskStageRejected;

  /// No description provided for @taskStageAwaitingUser.
  ///
  /// In en, this message translates to:
  /// **'Awaiting your reply'**
  String get taskStageAwaitingUser;

  /// No description provided for @taskStageOnHold.
  ///
  /// In en, this message translates to:
  /// **'On hold'**
  String get taskStageOnHold;

  /// TASK84: title of the Tasks screen (tasks from all my active rooms).
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get tasksScreenTitle;

  /// TASK84: tab showing tasks from all my active rooms.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get tasksTabAll;

  /// TASK84: tab showing only tasks I filed (createdBy == me).
  ///
  /// In en, this message translates to:
  /// **'Initiated by me'**
  String get tasksTabInitiator;

  /// TASK84: empty state of the All tab.
  ///
  /// In en, this message translates to:
  /// **'No tasks in your rooms yet.'**
  String get tasksEmptyAll;

  /// TASK84: empty state of the Initiated-by-me tab.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t filed any tasks yet.'**
  String get tasksEmptyInitiator;

  /// TASK84: error shown when the tasks list fails to load.
  ///
  /// In en, this message translates to:
  /// **'Failed to load tasks'**
  String get tasksLoadError;

  /// TASK88: short label shown next to the task badge on a source message (in the stage color).
  ///
  /// In en, this message translates to:
  /// **'Task'**
  String get taskLabel;

  /// TASK88: title of the Tasks screen scoped to one room (tap on the header task icon); {room} is the room name.
  ///
  /// In en, this message translates to:
  /// **'Tasks: {room}'**
  String tasksScreenTitleForRoom(String room);

  /// TASK91: button that closes an in-app announcement.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get announcementDismiss;

  /// TASK91: button that opens the screen an announcement points to.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get announcementOpen;

  /// TASK91: button that opens the external link an announcement points to. Separate from announcementOpen because it leaves the app for a browser.
  ///
  /// In en, this message translates to:
  /// **'Go'**
  String get announcementFollowLink;

  /// Overlay shown while dragging files over the chat (desktop drag-and-drop).
  ///
  /// In en, this message translates to:
  /// **'Drop files to attach'**
  String get attachmentDropHint;

  /// issue #62: admin-controlled visibility of the group member list.
  ///
  /// In en, this message translates to:
  /// **'Hide member list'**
  String get participantsHiddenToggle;

  /// issue #62: admin-controlled visibility of the group member list.
  ///
  /// In en, this message translates to:
  /// **'Only admins will see who is in the group'**
  String get participantsHiddenHint;

  /// issue #62: admin-controlled visibility of the group member list.
  ///
  /// In en, this message translates to:
  /// **'The admin has hidden the member list'**
  String get participantsHiddenNotice;

  /// TASK75: empty state of the support inbox (no open support chats, or none match the project filter).
  ///
  /// In en, this message translates to:
  /// **'No requests'**
  String get supportInboxEmpty;

  /// Issue #79: in-app banner text when message preview is off, and title fallback when neither room name nor sender name is known.
  ///
  /// In en, this message translates to:
  /// **'New message'**
  String get inAppBannerNewMessage;

  /// Issue #79: in-app banner body for a message with no text (image, file, voice).
  ///
  /// In en, this message translates to:
  /// **'Attachment'**
  String get inAppBannerAttachment;

  /// Issue #76: message action in a group chat — open (or create) a one-to-one chat with the author of this message.
  ///
  /// In en, this message translates to:
  /// **'Direct message'**
  String get messageActionDirectMessage;

  /// Issue #76: opening the one-to-one chat with the message author failed (network / server).
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the chat — try again'**
  String get messageActionDirectMessageFailed;

  /// No description provided for @platformAdminTeams.
  ///
  /// In en, this message translates to:
  /// **'Tenant teams'**
  String get platformAdminTeams;

  /// No description provided for @platformAdminTeamsHint.
  ///
  /// In en, this message translates to:
  /// **'Company directory. People in one team can see each other, so a newcomer needs nobody\'s address. A team does not open private card fields and does not override «who can message me».'**
  String get platformAdminTeamsHint;

  /// No description provided for @platformAdminTeamsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No teams yet — a newcomer will see an empty people list'**
  String get platformAdminTeamsEmpty;

  /// No description provided for @platformAdminTeamCreate.
  ///
  /// In en, this message translates to:
  /// **'New team'**
  String get platformAdminTeamCreate;

  /// No description provided for @platformAdminTeamName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get platformAdminTeamName;

  /// No description provided for @platformAdminTeamDescription.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get platformAdminTeamDescription;

  /// No description provided for @platformAdminTeamNameTaken.
  ///
  /// In en, this message translates to:
  /// **'A team with this name already exists'**
  String get platformAdminTeamNameTaken;

  /// No description provided for @platformAdminTeamDelete.
  ///
  /// In en, this message translates to:
  /// **'Disband team'**
  String get platformAdminTeamDelete;

  /// No description provided for @platformAdminTeamDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Disband «{name}»? Members will stop seeing each other through this team. Chats and history remain.'**
  String platformAdminTeamDeleteConfirm(String name);

  /// No description provided for @platformAdminTeamMembers.
  ///
  /// In en, this message translates to:
  /// **'Members: {count}'**
  String platformAdminTeamMembers(int count);

  /// No description provided for @platformAdminTeamMemberAdd.
  ///
  /// In en, this message translates to:
  /// **'Add to team'**
  String get platformAdminTeamMemberAdd;

  /// No description provided for @platformAdminTeamMemberRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove from team'**
  String get platformAdminTeamMemberRemove;

  /// No description provided for @platformAdminTeamMemberRemoveConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove {name} from the team? They will disappear from other people\'s lists — unless they are known for another reason (a shared chat, another shared team).'**
  String platformAdminTeamMemberRemoveConfirm(String name);

  /// No description provided for @platformAdminTeamMemberAddWarning.
  ///
  /// In en, this message translates to:
  /// **'They will see the whole team, and the whole team will see them.'**
  String get platformAdminTeamMemberAddWarning;

  /// No description provided for @platformAdminTeamFull.
  ///
  /// In en, this message translates to:
  /// **'The team is already at its member limit'**
  String get platformAdminTeamFull;

  /// No description provided for @platformAdminTeamMembersEmpty.
  ///
  /// In en, this message translates to:
  /// **'Empty — this team introduces nobody'**
  String get platformAdminTeamMembersEmpty;

  /// Этап 3 DESIGN_TEAMS_AND_CONTACT_SHARING: свои команды пользователя.
  ///
  /// In en, this message translates to:
  /// **'Teams'**
  String get myTeamsTitle;

  /// No description provided for @myTeamsHint.
  ///
  /// In en, this message translates to:
  /// **'A team is a list of people without a chat: members see each other. You can only add people you already know. A team does not open private contact card fields and does not override the «who can message me» setting.'**
  String get myTeamsHint;

  /// No description provided for @myTeamsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No teams yet. Gather people you already know — they will see each other without starting a group chat.'**
  String get myTeamsEmpty;

  /// No description provided for @myTeamsOrgBadge.
  ///
  /// In en, this message translates to:
  /// **'Company team'**
  String get myTeamsOrgBadge;

  /// No description provided for @myTeamsCreate.
  ///
  /// In en, this message translates to:
  /// **'New team'**
  String get myTeamsCreate;

  /// No description provided for @myTeamsName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get myTeamsName;

  /// No description provided for @myTeamsDescription.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get myTeamsDescription;

  /// No description provided for @myTeamsMembers.
  ///
  /// In en, this message translates to:
  /// **'Members: {count}'**
  String myTeamsMembers(int count);

  /// No description provided for @myTeamsMembersEmpty.
  ///
  /// In en, this message translates to:
  /// **'Empty — this team introduces nobody'**
  String get myTeamsMembersEmpty;

  /// No description provided for @myTeamsMemberAdd.
  ///
  /// In en, this message translates to:
  /// **'Add to team'**
  String get myTeamsMemberAdd;

  /// No description provided for @myTeamsMemberAddWarning.
  ///
  /// In en, this message translates to:
  /// **'They will see everyone in the team, and everyone will see them.'**
  String get myTeamsMemberAddWarning;

  /// No description provided for @myTeamsMemberRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove from team'**
  String get myTeamsMemberRemove;

  /// No description provided for @myTeamsMemberRemoveConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove {name} from the team? They will disappear from other members\' people list — unless something else connects them (a shared chat, another shared team).'**
  String myTeamsMemberRemoveConfirm(String name);

  /// No description provided for @myTeamsDelete.
  ///
  /// In en, this message translates to:
  /// **'Disband team'**
  String get myTeamsDelete;

  /// No description provided for @myTeamsDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Disband «{name}»? Members will stop seeing each other through this team. Chats and history stay.'**
  String myTeamsDeleteConfirm(String name);

  /// No description provided for @myTeamsLeave.
  ///
  /// In en, this message translates to:
  /// **'Leave team'**
  String get myTeamsLeave;

  /// No description provided for @myTeamsLeaveConfirm.
  ///
  /// In en, this message translates to:
  /// **'Leave «{name}»? Other members will disappear from your people list — those you are not connected to otherwise.'**
  String myTeamsLeaveConfirm(String name);

  /// Главное правило этапа 3: в свою команду добавляют только знакомых. Отказ обязан объяснять причину, иначе читается как поломка.
  ///
  /// In en, this message translates to:
  /// **'You do not know this person yet. Get acquainted first: a shared chat, a shared company team, or «Add to contacts».'**
  String get myTeamsPeerUnknown;

  /// No description provided for @myTeamsFull.
  ///
  /// In en, this message translates to:
  /// **'This team already has the maximum number of members'**
  String get myTeamsFull;

  /// No description provided for @myTeamsAccessDenied.
  ///
  /// In en, this message translates to:
  /// **'Only the team owner manages its members'**
  String get myTeamsAccessDenied;

  /// No description provided for @myTeamsActionFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not complete the action'**
  String get myTeamsActionFailed;

  /// §5 «мост к командам»: метка личная и разовая, команда — общая и живая.
  ///
  /// In en, this message translates to:
  /// **'Create a team from this label'**
  String get peopleTeamFromLabel;

  /// No description provided for @peopleTeamFromLabelDone.
  ///
  /// In en, this message translates to:
  /// **'Team «{name}»: {count} added'**
  String peopleTeamFromLabelDone(String name, int count);

  /// No description provided for @contactKnownVia.
  ///
  /// In en, this message translates to:
  /// **'Known via'**
  String get contactKnownVia;

  /// No description provided for @contactKnownViaTeam.
  ///
  /// In en, this message translates to:
  /// **'from team «{name}»'**
  String contactKnownViaTeam(String name);

  /// No description provided for @contactKnownViaSharedRoom.
  ///
  /// In en, this message translates to:
  /// **'a shared chat'**
  String get contactKnownViaSharedRoom;

  /// No description provided for @contactKnownViaManual.
  ///
  /// In en, this message translates to:
  /// **'added by you'**
  String get contactKnownViaManual;

  /// Issue #86: заголовок состояния «пуш-токен не получен» — в настройках уведомлений и в баннере над списком чатов.
  ///
  /// In en, this message translates to:
  /// **'Notifications are not connected'**
  String get pushStatusNotConnectedTitle;

  /// Issue #86: причина — разрешение не выдано; лечится системными настройками.
  ///
  /// In en, this message translates to:
  /// **'This app is not allowed to show notifications. Until you allow it, new messages are only visible while the app is open.'**
  String get pushStatusPermissionDenied;

  /// Issue #86: причина — разрешение есть, а токена нет; лечится сетью/entitlements, кнопка «разрешить» бесполезна.
  ///
  /// In en, this message translates to:
  /// **'Permission is granted, but the device did not register with the delivery service. Usually the network is at fault: Wi-Fi blocks port 5223 to push.apple.com — try mobile data and restart the app.'**
  String get pushStatusTokenUnavailable;

  /// No description provided for @pushStatusOpenSystemSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get pushStatusOpenSystemSettings;

  /// No description provided for @pushStatusBannerText.
  ///
  /// In en, this message translates to:
  /// **'Notifications are not connected — nothing will arrive in the background'**
  String get pushStatusBannerText;

  /// No description provided for @pushStatusBannerDismiss.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get pushStatusBannerDismiss;

  /// Issue #102: заголовок экрана обрезки аватара.
  ///
  /// In en, this message translates to:
  /// **'Avatar'**
  String get avatarCropTitle;

  /// Issue #102: подтвердить обрезку и вернуть байты вызывающему.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get avatarCropDone;

  /// Issue #102: поворот на 90° — снимок с телефона часто приезжает лежащим.
  ///
  /// In en, this message translates to:
  /// **'Rotate'**
  String get avatarCropRotate;

  /// Issue #102: обрезка не удалась (битый файл); экран остаётся открытым.
  ///
  /// In en, this message translates to:
  /// **'Could not crop the image'**
  String get avatarCropFailed;

  /// Мониторинг: карточка монитора в правой панели широкой раскладки.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get commonBack;

  /// Issue #103: редактор фото перед отправкой.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get photoEditTitle;

  /// Issue #103: редактор фото перед отправкой.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get photoEditDone;

  /// Issue #103: редактор фото перед отправкой.
  ///
  /// In en, this message translates to:
  /// **'Crop'**
  String get photoEditCrop;

  /// Issue #103: редактор фото перед отправкой.
  ///
  /// In en, this message translates to:
  /// **'Draw'**
  String get photoEditDraw;

  /// Issue #103: редактор фото перед отправкой.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get photoEditUndo;

  /// Issue #103: редактор фото перед отправкой.
  ///
  /// In en, this message translates to:
  /// **'Brush'**
  String get photoEditToolBrush;

  /// Issue #103: редактор фото перед отправкой.
  ///
  /// In en, this message translates to:
  /// **'Arrow'**
  String get photoEditToolArrow;

  /// Issue #103: редактор фото перед отправкой.
  ///
  /// In en, this message translates to:
  /// **'Frame'**
  String get photoEditToolRect;

  /// Issue #103: редактор фото перед отправкой.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get photoEditToolText;

  /// Issue #103: редактор фото перед отправкой.
  ///
  /// In en, this message translates to:
  /// **'Caption'**
  String get photoEditTextTitle;

  /// Issue #103: редактор фото перед отправкой.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get photoEditTextOk;

  /// Issue #103: редактор фото перед отправкой.
  ///
  /// In en, this message translates to:
  /// **'Could not crop the image'**
  String get photoEditFailed;

  /// TASK94: выбор рода монитора в диалоге создания.
  ///
  /// In en, this message translates to:
  /// **'Monitor type'**
  String get pulseKindLabel;

  /// TASK94: род монитора heartbeat.
  ///
  /// In en, this message translates to:
  /// **'Heartbeat — the service signals us'**
  String get pulseKindHeartbeat;

  /// TASK94: род монитора tlsProbe.
  ///
  /// In en, this message translates to:
  /// **'TLS probe — we check the certificate'**
  String get pulseKindTlsProbe;

  /// TASK94: адрес подключения пробы.
  ///
  /// In en, this message translates to:
  /// **'Host or IP'**
  String get pulseProbeHostLabel;

  /// TASK94: порт цели пробы.
  ///
  /// In en, this message translates to:
  /// **'Port'**
  String get pulseProbePortLabel;

  /// TASK94: имя, передаваемое в SNI и проверяемое в сертификате.
  ///
  /// In en, this message translates to:
  /// **'Server name (SNI)'**
  String get pulseProbeSniLabel;

  /// TASK94: пояснение, зачем SNI отдельным полем.
  ///
  /// In en, this message translates to:
  /// **'Separate from the address: DNS may point to another server'**
  String get pulseProbeSniHelp;

  /// TASK94: таймаут одной попытки пробы.
  ///
  /// In en, this message translates to:
  /// **'Timeout, s'**
  String get pulseProbeTimeoutLabel;

  /// TASK94: режим валидации сертификата.
  ///
  /// In en, this message translates to:
  /// **'Validation'**
  String get pulseProbeValidationLabel;

  /// TASK94: режим publicPki.
  ///
  /// In en, this message translates to:
  /// **'Public CA'**
  String get pulseProbeValidationPublic;

  /// TASK94: режим pinnedSelfSigned.
  ///
  /// In en, this message translates to:
  /// **'Pinned thumbprint'**
  String get pulseProbeValidationPinned;

  /// TASK94: pin для самоподписанных сертификатов.
  ///
  /// In en, this message translates to:
  /// **'Expected thumbprint (SHA-256)'**
  String get pulseProbeThumbprintLabel;

  /// TASK94: порог предупреждения по остатку срока.
  ///
  /// In en, this message translates to:
  /// **'Warn before, days'**
  String get pulseProbeWarnDaysLabel;

  /// TASK94: порог ошибки по остатку срока.
  ///
  /// In en, this message translates to:
  /// **'Error before, days'**
  String get pulseProbeErrorDaysLabel;

  /// TASK94: заголовок карточки сертификата.
  ///
  /// In en, this message translates to:
  /// **'Certificate'**
  String get pulseCertificateTitle;

  /// TASK94: карточка пуста до первой проверки.
  ///
  /// In en, this message translates to:
  /// **'No checks yet'**
  String get pulseCertNoData;

  /// TASK94: поле карточки.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get pulseCertSubject;

  /// TASK94: поле карточки.
  ///
  /// In en, this message translates to:
  /// **'Issuer'**
  String get pulseCertIssuer;

  /// TASK94: поле карточки.
  ///
  /// In en, this message translates to:
  /// **'Names (SAN)'**
  String get pulseCertSans;

  /// TASK94: поле карточки.
  ///
  /// In en, this message translates to:
  /// **'Valid until'**
  String get pulseCertValidUntil;

  /// TASK94: поле карточки.
  ///
  /// In en, this message translates to:
  /// **'Days left'**
  String get pulseCertDaysLeftLabel;

  /// TASK94: поле карточки.
  ///
  /// In en, this message translates to:
  /// **'Thumbprint'**
  String get pulseCertThumbprint;

  /// TASK94: время установления TLS-сессии.
  ///
  /// In en, this message translates to:
  /// **'Handshake'**
  String get pulseCertLatency;

  /// TASK94: адрес, с которым реально соединялись.
  ///
  /// In en, this message translates to:
  /// **'Connected to'**
  String get pulseCertAddress;

  /// TASK94: время последней попытки проверки.
  ///
  /// In en, this message translates to:
  /// **'Last attempt'**
  String get pulseCertLastCheck;

  /// TASK94: когда сертификат последний раз был в порядке.
  ///
  /// In en, this message translates to:
  /// **'Last success'**
  String get pulseCertLastSuccess;

  /// TASK94: причина отказа/замечание по сертификату.
  ///
  /// In en, this message translates to:
  /// **'Problem'**
  String get pulseCertProblem;

  /// TASK94: ручной запуск проверки.
  ///
  /// In en, this message translates to:
  /// **'Check now'**
  String get pulseProbeRunNow;

  /// TASK94: строка host:port + SNI в карточке монитора.
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get pulseProbeTargetLabel;

  /// TASK94 MR2: набор рубежей напоминаний о сроке (CSV).
  ///
  /// In en, this message translates to:
  /// **'Reminder thresholds, days'**
  String get pulseReminderThresholdsLabel;

  /// TASK94 MR2: пояснение к полю рубежей.
  ///
  /// In en, this message translates to:
  /// **'One card at each first crossing. Empty — no reminders'**
  String get pulseReminderThresholdsHelp;

  /// TASK94 MR2: последний пройденный рубеж в карточке.
  ///
  /// In en, this message translates to:
  /// **'Last reminder'**
  String get pulseReminderLastLabel;

  /// TASK94 MR2: рубежей ещё не проходили.
  ///
  /// In en, this message translates to:
  /// **'none yet'**
  String get pulseReminderNone;

  /// TASK94 MR3: ключ набора endpoint одного сертификата.
  ///
  /// In en, this message translates to:
  /// **'Certificate set (optional)'**
  String get pulseProbeSetKeyLabel;

  /// TASK94 MR3: пояснение к полю набора.
  ///
  /// In en, this message translates to:
  /// **'Same key on endpoints that must serve the same certificate'**
  String get pulseProbeSetKeyHelp;

  /// TASK94: подпись пробы в списке — когда была последняя проверка.
  ///
  /// In en, this message translates to:
  /// **'checked {when}'**
  String pulseProbeCheckedAgo(String when);

  /// TASK94: проба ни разу не выполнялась.
  ///
  /// In en, this message translates to:
  /// **'no checks yet'**
  String get pulseProbeNoChecks;

  /// TASK94: подпись пробы в списке — остаток срока и дата истечения.
  ///
  /// In en, this message translates to:
  /// **'{days} d until {date}'**
  String pulseCertLeftUntil(int days, String date);

  /// TASK94: подпись пробы в списке, если срок уже вышел.
  ///
  /// In en, this message translates to:
  /// **'certificate expired'**
  String get pulseCertExpiredShort;

  /// TASK94: действие переноса монитора между папками.
  ///
  /// In en, this message translates to:
  /// **'Move to folder'**
  String get pulseMoveMonitor;

  /// TASK94: заголовок диалога выбора папки.
  ///
  /// In en, this message translates to:
  /// **'Move monitor'**
  String get pulseMoveMonitorTitle;

  /// TASK94 §2: заголовок экрана allowlist.
  ///
  /// In en, this message translates to:
  /// **'Allowed probe targets'**
  String get pulseAllowlistTitle;

  /// TASK94 §2: пустой список.
  ///
  /// In en, this message translates to:
  /// **'No allowed targets yet'**
  String get pulseAllowlistEmpty;

  /// TASK94 §2: кнопка добавления строки.
  ///
  /// In en, this message translates to:
  /// **'Allow target'**
  String get pulseAllowlistAdd;

  /// TASK94 §2: поле адреса.
  ///
  /// In en, this message translates to:
  /// **'Address or network'**
  String get pulseAllowlistAddress;

  /// TASK94 §2: длина префикса; пусто — точный адрес.
  ///
  /// In en, this message translates to:
  /// **'Mask, bits'**
  String get pulseAllowlistPrefix;

  /// TASK94 §2: пояснение к строке.
  ///
  /// In en, this message translates to:
  /// **'Why (visible in a year)'**
  String get pulseAllowlistNote;

  /// TASK94 §2: удаление строки.
  ///
  /// In en, this message translates to:
  /// **'Remove from list'**
  String get pulseAllowlistRemove;

  /// TASK94 §2: что произойдёт после удаления строки.
  ///
  /// In en, this message translates to:
  /// **'Probes to this target will start failing with «target not allowed». Monitors are not paused.'**
  String get pulseAllowlistRemoveBody;

  /// issue #116: блок чисел в карточке монитора.
  ///
  /// In en, this message translates to:
  /// **'Values'**
  String get pulseValues;

  /// issue #116: чисел не присылали.
  ///
  /// In en, this message translates to:
  /// **'No numbers sent yet'**
  String get pulseValuesEmpty;

  /// issue #116: экран порогов.
  ///
  /// In en, this message translates to:
  /// **'Value thresholds'**
  String get pulseValueThresholds;

  /// issue #116: кнопка добавления.
  ///
  /// In en, this message translates to:
  /// **'Add threshold'**
  String get pulseValueThresholdAdd;

  /// issue #116: имя значения (ключ порога).
  ///
  /// In en, this message translates to:
  /// **'Value name'**
  String get pulseValueName;

  /// issue #116: нижняя жёлтая граница.
  ///
  /// In en, this message translates to:
  /// **'Warn below'**
  String get pulseValueWarnBelow;

  /// issue #116: нижняя красная граница.
  ///
  /// In en, this message translates to:
  /// **'Error below'**
  String get pulseValueErrorBelow;

  /// issue #116: верхняя жёлтая граница.
  ///
  /// In en, this message translates to:
  /// **'Warn above'**
  String get pulseValueWarnAbove;

  /// issue #116: верхняя красная граница.
  ///
  /// In en, this message translates to:
  /// **'Error above'**
  String get pulseValueErrorAbove;

  /// issue #116: подсказка про стороны.
  ///
  /// In en, this message translates to:
  /// **'At least one bound. Free disk space alarms from below, backup age from above, temperature from both.'**
  String get pulseValueThresholdHint;

  /// issue #116: у значения нет порога.
  ///
  /// In en, this message translates to:
  /// **'no threshold'**
  String get pulseValueNoThreshold;

  /// issue #116: удаление порога.
  ///
  /// In en, this message translates to:
  /// **'Remove threshold'**
  String get pulseValueRemoveThreshold;

  /// issue #120: раздел здоровья доставки.
  ///
  /// In en, this message translates to:
  /// **'Notification delivery'**
  String get deliveryHealthTitle;

  /// issue #120: пустое состояние.
  ///
  /// In en, this message translates to:
  /// **'No delivery data'**
  String get deliveryHealthEmpty;

  /// issue #120: счётчики устройств по каналам.
  ///
  /// In en, this message translates to:
  /// **'devices: {fcm} FCM · {rustore} RuStore · {voip} VoIP'**
  String deliveryHealthDevices(int fcm, int rustore, int voip);

  /// issue #120: сколько регистраций протухло.
  ///
  /// In en, this message translates to:
  /// **'not refreshed: {count}'**
  String deliveryHealthStale(int count);

  /// issue #120: устройств не было вовсе.
  ///
  /// In en, this message translates to:
  /// **'no registrations yet'**
  String get deliveryHealthNever;

  /// issue #120: вердикт ok.
  ///
  /// In en, this message translates to:
  /// **'delivery works'**
  String get deliveryHealthOk;

  /// issue #120: вердикт noDevices.
  ///
  /// In en, this message translates to:
  /// **'no devices — the app does not register tokens'**
  String get deliveryHealthNoDevices;

  /// issue #120: вердикт noCredentials.
  ///
  /// In en, this message translates to:
  /// **'no sending keys — nothing to deliver with'**
  String get deliveryHealthNoCredentials;

  /// issue #120: вердикт stale.
  ///
  /// In en, this message translates to:
  /// **'all registrations are stale'**
  String get deliveryHealthStaleAll;

  /// issue #120: какие ключи настроены.
  ///
  /// In en, this message translates to:
  /// **'keys: {list}'**
  String deliveryHealthKeys(String list);

  /// issue #120: ключей нет вовсе.
  ///
  /// In en, this message translates to:
  /// **'no keys'**
  String get deliveryHealthNoKeys;

  /// issue #108: правка адреса/порта/SNI пробы.
  ///
  /// In en, this message translates to:
  /// **'Change target'**
  String get pulseProbeEditTarget;

  /// issue #108: что произойдёт при смене цели.
  ///
  /// In en, this message translates to:
  /// **'Observations of the previous target are cleared: certificate, thumbprint and dates belonged to it. Incident history and members stay.'**
  String get pulseProbeEditTargetBody;

  /// issue #187: button on the monitor card — edit name, period and grace.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get pulseEditMonitor;

  /// issue #187: title of the edit dialog.
  ///
  /// In en, this message translates to:
  /// **'Monitor settings'**
  String get pulseEditMonitorTitle;

  /// issue #187: what happens after saving.
  ///
  /// In en, this message translates to:
  /// **'New values apply from the next check — nothing needs restarting.'**
  String get pulseEditMonitorBody;

  /// issue #187: heartbeat only — the period is the sender's schedule, not a free setting.
  ///
  /// In en, this message translates to:
  /// **'The period must match how often the service sends a signal: set it shorter and the monitor turns red over a healthy service.'**
  String get pulseEditMonitorHeartbeatHint;

  /// issue #187: confirm button of the edit dialog.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get pulseEditMonitorSave;

  /// issue #108: поле адреса цели.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get pulseProbeHost;

  /// issue #108: поле имени в SNI.
  ///
  /// In en, this message translates to:
  /// **'SNI name'**
  String get pulseProbeSni;

  /// issue #108: массовое добавление целей текстом.
  ///
  /// In en, this message translates to:
  /// **'Paste a list'**
  String get pulseAllowlistPaste;

  /// issue #108: формат вставляемого списка.
  ///
  /// In en, this message translates to:
  /// **'One target per line: 78.37.191.63:8896. IPv6 in brackets: [2001:db8::1]:443'**
  String get pulseAllowlistPasteHint;

  /// issue #108: сколько целей разобрано из вставки.
  ///
  /// In en, this message translates to:
  /// **'Targets parsed: {count}'**
  String pulseAllowlistPasteCount(int count);

  /// issue #108: сколько строк разобрать не удалось.
  ///
  /// In en, this message translates to:
  /// **'Lines not parsed: {count}'**
  String pulseAllowlistPasteBad(int count);

  /// issue #108: итог массового добавления.
  ///
  /// In en, this message translates to:
  /// **'Added {added}, already there {existing}, rejected {failed}'**
  String pulseAllowlistPasteResult(int added, int existing, int failed);

  /// TASK94 §2: отказ на ввод адреса из запрещённого диапазона.
  ///
  /// In en, this message translates to:
  /// **'Address not allowed: {reason}'**
  String pulseAllowlistRejected(String reason);

  /// TASK94: период проверки — неделя (сертификаты живут месяцами).
  ///
  /// In en, this message translates to:
  /// **'every 7 days'**
  String get pulsePeriod7d;

  /// No description provided for @messageActionReport.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get messageActionReport;

  /// No description provided for @crmTitle.
  ///
  /// In en, this message translates to:
  /// **'CRM'**
  String get crmTitle;

  /// No description provided for @crmSteps.
  ///
  /// In en, this message translates to:
  /// **'My steps'**
  String get crmSteps;

  /// No description provided for @crmPipeline.
  ///
  /// In en, this message translates to:
  /// **'Pipeline'**
  String get crmPipeline;

  /// No description provided for @crmCompanies.
  ///
  /// In en, this message translates to:
  /// **'Companies'**
  String get crmCompanies;

  /// No description provided for @crmToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get crmToday;

  /// No description provided for @crmOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get crmOverdue;

  /// No description provided for @crmWeek.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get crmWeek;

  /// No description provided for @crmPending.
  ///
  /// In en, this message translates to:
  /// **'Clarify'**
  String get crmPending;

  /// No description provided for @crmDone.
  ///
  /// In en, this message translates to:
  /// **'Done → next'**
  String get crmDone;

  /// No description provided for @crmReschedule.
  ///
  /// In en, this message translates to:
  /// **'Reschedule'**
  String get crmReschedule;

  /// No description provided for @crmAgent.
  ///
  /// In en, this message translates to:
  /// **'Talk to agent'**
  String get crmAgent;

  /// No description provided for @crmUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Could not load. Try again.'**
  String get crmUnavailable;

  /// No description provided for @crmDenied.
  ///
  /// In en, this message translates to:
  /// **'No access'**
  String get crmDenied;

  /// No description provided for @crmEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get crmEmpty;

  /// No description provided for @crmConflict.
  ///
  /// In en, this message translates to:
  /// **'Data changed. Refresh the card.'**
  String get crmConflict;

  /// No description provided for @crmMine.
  ///
  /// In en, this message translates to:
  /// **'Mine'**
  String get crmMine;

  /// No description provided for @crmAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get crmAll;

  /// No description provided for @crmClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get crmClosed;

  /// No description provided for @crmList.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get crmList;

  /// No description provided for @crmKanban.
  ///
  /// In en, this message translates to:
  /// **'Kanban'**
  String get crmKanban;

  /// No description provided for @crmNewDeal.
  ///
  /// In en, this message translates to:
  /// **'New deal'**
  String get crmNewDeal;

  /// No description provided for @crmAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get crmAmount;

  /// No description provided for @crmCurrency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get crmCurrency;

  /// No description provided for @crmOwner.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get crmOwner;

  /// No description provided for @crmStage.
  ///
  /// In en, this message translates to:
  /// **'Stage'**
  String get crmStage;

  /// No description provided for @crmNextStep.
  ///
  /// In en, this message translates to:
  /// **'Next step'**
  String get crmNextStep;

  /// No description provided for @crmDue.
  ///
  /// In en, this message translates to:
  /// **'Due'**
  String get crmDue;

  /// No description provided for @crmContacts.
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get crmContacts;

  /// No description provided for @crmActivities.
  ///
  /// In en, this message translates to:
  /// **'Activities'**
  String get crmActivities;

  /// No description provided for @crmDocuments.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get crmDocuments;

  /// No description provided for @crmDealChat.
  ///
  /// In en, this message translates to:
  /// **'Deal chat'**
  String get crmDealChat;

  /// No description provided for @crmFutbolistaStub.
  ///
  /// In en, this message translates to:
  /// **'Futbolista · not linked'**
  String get crmFutbolistaStub;

  /// No description provided for @crmLinkOrganizer.
  ///
  /// In en, this message translates to:
  /// **'Link organizer'**
  String get crmLinkOrganizer;

  /// No description provided for @crmNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get crmNotes;

  /// No description provided for @crmActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get crmActivity;

  /// No description provided for @crmMeeting.
  ///
  /// In en, this message translates to:
  /// **'Meeting'**
  String get crmMeeting;

  /// No description provided for @crmCall.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get crmCall;

  /// No description provided for @crmMessage.
  ///
  /// In en, this message translates to:
  /// **'Conversation'**
  String get crmMessage;

  /// No description provided for @crmNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get crmNote;

  /// No description provided for @crmWhen.
  ///
  /// In en, this message translates to:
  /// **'When'**
  String get crmWhen;

  /// No description provided for @crmOutcome.
  ///
  /// In en, this message translates to:
  /// **'Outcome'**
  String get crmOutcome;

  /// No description provided for @crmSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get crmSave;

  /// No description provided for @crmCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get crmCancel;

  /// No description provided for @crmYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get crmYes;

  /// No description provided for @crmNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get crmNo;

  /// No description provided for @crmCloseReason.
  ///
  /// In en, this message translates to:
  /// **'Closing reason'**
  String get crmCloseReason;

  /// No description provided for @crmSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get crmSaved;

  /// No description provided for @crmQueued.
  ///
  /// In en, this message translates to:
  /// **'Activity queued. Will send when connection returns.'**
  String get crmQueued;

  /// No description provided for @crmOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline · cached copy'**
  String get crmOffline;

  /// No description provided for @crmNewContact.
  ///
  /// In en, this message translates to:
  /// **'New contact'**
  String get crmNewContact;

  /// No description provided for @crmCompany.
  ///
  /// In en, this message translates to:
  /// **'Company'**
  String get crmCompany;

  /// No description provided for @crmSegment.
  ///
  /// In en, this message translates to:
  /// **'Segment'**
  String get crmSegment;

  /// No description provided for @crmTitleField.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get crmTitleField;

  /// No description provided for @crmThroughAgent.
  ///
  /// In en, this message translates to:
  /// **'via agent'**
  String get crmThroughAgent;

  /// No description provided for @crmPersonalAgent.
  ///
  /// In en, this message translates to:
  /// **'CRM agent · just you and agent'**
  String get crmPersonalAgent;

  /// No description provided for @crmMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get crmMore;

  /// No description provided for @crmSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get crmSearch;

  /// No description provided for @crmPdHidden.
  ///
  /// In en, this message translates to:
  /// **'Personal data hidden'**
  String get crmPdHidden;

  /// No description provided for @crmProposalStatus.
  ///
  /// In en, this message translates to:
  /// **'Status: {status}'**
  String crmProposalStatus(String status);

  /// No description provided for @crmProposed.
  ///
  /// In en, this message translates to:
  /// **'Awaiting confirmation'**
  String get crmProposed;

  /// No description provided for @crmApplied.
  ///
  /// In en, this message translates to:
  /// **'Applied'**
  String get crmApplied;

  /// No description provided for @crmRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get crmRejected;

  /// No description provided for @crmStale.
  ///
  /// In en, this message translates to:
  /// **'Data changed'**
  String get crmStale;

  /// No description provided for @crmSuperseded.
  ///
  /// In en, this message translates to:
  /// **'Replaced by a new proposal'**
  String get crmSuperseded;

  /// No description provided for @crmExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get crmExpired;

  /// No description provided for @crmAgentRoom.
  ///
  /// In en, this message translates to:
  /// **'CRM agent'**
  String get crmAgentRoom;

  /// No description provided for @crmActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get crmActive;

  /// No description provided for @crmPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get crmPaused;

  /// No description provided for @crmClosedCompany.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get crmClosedCompany;

  /// No description provided for @crmOrganizer.
  ///
  /// In en, this message translates to:
  /// **'Organizer'**
  String get crmOrganizer;

  /// No description provided for @crmArena.
  ///
  /// In en, this message translates to:
  /// **'Arena'**
  String get crmArena;

  /// No description provided for @crmClub.
  ///
  /// In en, this message translates to:
  /// **'Club'**
  String get crmClub;

  /// No description provided for @crmFederation.
  ///
  /// In en, this message translates to:
  /// **'Federation'**
  String get crmFederation;

  /// No description provided for @crmContest.
  ///
  /// In en, this message translates to:
  /// **'Contest'**
  String get crmContest;

  /// No description provided for @crmSponsor.
  ///
  /// In en, this message translates to:
  /// **'Sponsor'**
  String get crmSponsor;

  /// No description provided for @crmMedia.
  ///
  /// In en, this message translates to:
  /// **'Media'**
  String get crmMedia;

  /// No description provided for @crmForeignPartner.
  ///
  /// In en, this message translates to:
  /// **'External partner'**
  String get crmForeignPartner;

  /// No description provided for @crmOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get crmOther;

  /// No description provided for @crmOpenDocument.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get crmOpenDocument;

  /// No description provided for @crmOpenDeal.
  ///
  /// In en, this message translates to:
  /// **'Open deal'**
  String get crmOpenDeal;

  /// No description provided for @crmProposalTitle.
  ///
  /// In en, this message translates to:
  /// **'Proposal #{id}'**
  String crmProposalTitle(int id);

  /// No description provided for @crmExpiresAt.
  ///
  /// In en, this message translates to:
  /// **'Expires {date}'**
  String crmExpiresAt(String date);

  /// No description provided for @crmReplySent.
  ///
  /// In en, this message translates to:
  /// **'Reply sent — waiting for the server'**
  String get crmReplySent;

  /// No description provided for @crmYesterday.
  ///
  /// In en, this message translates to:
  /// **'yesterday'**
  String get crmYesterday;

  /// No description provided for @crmOverdueDays.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, one{{days} day overdue} other{{days} days overdue}}'**
  String crmOverdueDays(int days);

  /// No description provided for @crmChangeStage.
  ///
  /// In en, this message translates to:
  /// **'Change stage'**
  String get crmChangeStage;

  /// No description provided for @crmNoCompanies.
  ///
  /// In en, this message translates to:
  /// **'Create a company before adding a deal'**
  String get crmNoCompanies;

  /// No description provided for @crmNewCompany.
  ///
  /// In en, this message translates to:
  /// **'New company'**
  String get crmNewCompany;

  /// No description provided for @crmNoOpenStages.
  ///
  /// In en, this message translates to:
  /// **'This pipeline has no open stage. Contact your CRM administrator.'**
  String get crmNoOpenStages;

  /// No description provided for @crmChooseCompany.
  ///
  /// In en, this message translates to:
  /// **'Choose company'**
  String get crmChooseCompany;

  /// No description provided for @crmQueueExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired queued activities removed: {count}. Please recreate them.'**
  String crmQueueExpired(int count);

  /// No description provided for @crmAgentPrivacy.
  ///
  /// In en, this message translates to:
  /// **'only you and the agent · your permissions'**
  String get crmAgentPrivacy;

  /// No description provided for @crmHeaderSteps.
  ///
  /// In en, this message translates to:
  /// **'steps'**
  String get crmHeaderSteps;

  /// No description provided for @crmWhatHappened.
  ///
  /// In en, this message translates to:
  /// **'What happened'**
  String get crmWhatHappened;

  /// No description provided for @crmDoneShort.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get crmDoneShort;

  /// No description provided for @crmLead.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get crmLead;

  /// No description provided for @crmAssignee.
  ///
  /// In en, this message translates to:
  /// **'Assignee'**
  String get crmAssignee;

  /// No description provided for @crmDeals.
  ///
  /// In en, this message translates to:
  /// **'Deals'**
  String get crmDeals;

  /// No description provided for @crmLatestActivities.
  ///
  /// In en, this message translates to:
  /// **'Latest activities'**
  String get crmLatestActivities;

  /// No description provided for @crmPhonePresent.
  ///
  /// In en, this message translates to:
  /// **'phone available'**
  String get crmPhonePresent;

  /// No description provided for @crmEmailPresent.
  ///
  /// In en, this message translates to:
  /// **'email available'**
  String get crmEmailPresent;

  /// No description provided for @crmPdNotice.
  ///
  /// In en, this message translates to:
  /// **'Phone and email require personal data access; every disclosure is audited.'**
  String get crmPdNotice;

  /// No description provided for @crmStageAge.
  ///
  /// In en, this message translates to:
  /// **'{days} days in stage'**
  String crmStageAge(int days);

  /// No description provided for @crmDragHint.
  ///
  /// In en, this message translates to:
  /// **'Drag between stages to change stage. Won and lost require a reason. Paused and lost are in Closed.'**
  String get crmDragHint;

  /// No description provided for @crmOpenTotal.
  ///
  /// In en, this message translates to:
  /// **'in open deals'**
  String get crmOpenTotal;

  /// No description provided for @crmFutbolistaNotice.
  ///
  /// In en, this message translates to:
  /// **'This company is not linked to a Futbolista organizer. Once linked, only tournament, match and player aggregates will appear here.'**
  String get crmFutbolistaNotice;

  /// No description provided for @crmAddDeal.
  ///
  /// In en, this message translates to:
  /// **'+ Deal'**
  String get crmAddDeal;

  /// No description provided for @crmAddContact.
  ///
  /// In en, this message translates to:
  /// **'+ Contact'**
  String get crmAddContact;

  /// No description provided for @crmTournaments.
  ///
  /// In en, this message translates to:
  /// **'tournaments'**
  String get crmTournaments;

  /// No description provided for @crmMatches.
  ///
  /// In en, this message translates to:
  /// **'matches'**
  String get crmMatches;

  /// No description provided for @crmPlayers.
  ///
  /// In en, this message translates to:
  /// **'players'**
  String get crmPlayers;

  /// No description provided for @crmAggregatesOnly.
  ///
  /// In en, this message translates to:
  /// **'Aggregates only, no personal data · TASK103'**
  String get crmAggregatesOnly;
}

class _NsgL10nDelegate extends LocalizationsDelegate<NsgL10n> {
  const _NsgL10nDelegate();

  @override
  Future<NsgL10n> load(Locale locale) {
    return SynchronousFuture<NsgL10n>(lookupNsgL10n(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_NsgL10nDelegate old) => false;
}

NsgL10n lookupNsgL10n(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return NsgL10nEn();
    case 'ru':
      return NsgL10nRu();
  }

  throw FlutterError(
    'NsgL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
