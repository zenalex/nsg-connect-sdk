import '../crm/crm_room_controller.dart';
import '../nsg_messenger.dart';
import 'dart:async' show unawaited;
import '../crm/crm_proposal_card.dart';
import '../crm/crm_rpc.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show Clipboard, ClipboardData;
import 'package:nsg_connect_client/nsg_connect_client.dart'
    show AttachmentRef, ParticipantKind, RoomParticipant;
import 'package:url_launcher/url_launcher.dart';

import '../i18n/generated/nsg_l10n.dart';
import '../messenger_runtime.dart';
import '../rooms/member_labels.dart' show visibleMemberLabel;
import '../theme/highlight_surface.dart';
import '../theme/nsg_messenger_theme.dart';
import '../utils/relative_time.dart';
import 'attachments/attachment_bubble.dart';
import 'shared_contact_data.dart';
import 'attachments/mxc_image_provider.dart';
import '../widgets/nsg_avatar_image.dart';
import 'chat_message.dart';
import 'forward_source.dart';
import 'link_preview_card.dart';
import 'link_preview_store.dart';
import 'markdown_spans.dart';
import 'status_card_data.dart';
import 'sticker_bubble.dart';
import 'sticker_data.dart';

/// Рендер одного [ChatMessage] в чате (TASK15 Chunk 2).
///
/// Layout:
///   * own bubble справа (primary container);
///   * peer bubble слева (surface variant);
///   * timestamp (timeago short form) под сообщением;
///   * status icon у own (pending/sent/failed);
///   * на failed — tap по retry-button зовёт [onRetry].
///
/// Avatar / display name peer-а на TASK15 не отображаются — это
/// требует знание [RoomDetails.participants], которые ChatScreen
/// уже подгружает; на MVP достаточно left/right выравнивания. Avatars
/// добавит TASK22 (white-label) или TASK37 (group threading), когда
/// participant-rendering станет частью UI-пути.
class MessageBubble extends StatelessWidget {
  const MessageBubble({
    super.key,
    required this.message,
    required this.isOwn,
    required this.onRetry,
    this.onCrmReply,
    this.crmRoom,
    this.crmReadStatus,
    this.thumbnailRpc,
    this.fullSizeRpc,
    this.onLongPress,
    this.findReplyTarget,
    this.onReplyChipTap,
    this.onForwardedHeaderTap,
    this.participantsByMessengerId,
    this.participantsByMatrixId,
    this.readByPeerCount = 0,
    this.isGroupChat = false,
    this.onTapReadStatus,
    this.reactions = const <ReactionGroup>[],
    this.onToggleReaction,
    this.showSenderAvatar = false,
    this.showSenderName = false,
    this.onOpenImage,
    this.albumTiles,
    this.albumCaption,
    this.selectionMode = false,
    this.selected = false,
    this.onToggleSelect,
    this.onSenderAvatarTap,
    this.threadReplyCount,
    this.onOpenThread,
    this.onOpenTask,
    this.linkPreviews,
  });

  /// **issue #90**: превью первой ссылки сообщения — карточка с заголовком
  /// и картинкой с сайта. `null` → ссылки остаются обычным текстом, как
  /// раньше (так же ведут себя все экраны и тесты, которым превью не нужны).
  ///
  /// Данные приносит СЕРВЕР: клиент по ссылке не ходит (см.
  /// `LinkPreviewService` — иначе ссылка-ловушка собрала бы IP каждого,
  /// кто открыл переписку).
  final LinkPreviewStore? linkPreviews;

  final CrmRoomController? crmRoom;
  final Future<Map<String, dynamic>> Function(int)? crmReadStatus;
  final ChatMessage message;
  final bool isOwn;

  /// **Пересылка (мультивыбор)**: режим выбора сообщений (Telegram-style).
  /// Когда `true` — тап по пузырю ТОГГЛИТ выбор ([onToggleSelect]) вместо
  /// обычных действий (открыть картинку / retry), long-press подавлен, а
  /// слева от строки рисуется чекбокс-кружок. Вне режима (`false`) —
  /// поведение без изменений.
  final bool selectionMode;

  /// **Пересылка (мультивыбор)**: выбран ли этот пузырь. Влияет на
  /// подсветку фона строки и иконку чекбокса (галочка ↔ пустой кружок).
  /// Игнорируется вне [selectionMode].
  final bool selected;

  /// **Пересылка (мультивыбор)**: тап по пузырю в [selectionMode] — тоггл
  /// выбора. `null` → строка невыбираема (пузырь всё равно перехватывает
  /// тапы в режиме, но no-op).
  final VoidCallback? onToggleSelect;

  /// **Альбом**: если задано (≥2 плиток), bubble рисует мозаику этих
  /// плиток вместо одиночного [AttachmentBubble], а [albumCaption] —
  /// как единственную подпись. Плитки смешанные: загруженные
  /// ([UploadedTile]) и грузящиеся ([UploadingTile], блюр + прогресс).
  /// ChatScreen собирает их из подряд идущих сообщений с одним `albumId`
  /// и рендерит на одном (anchor) bubble, остальные члены альбома в
  /// списке скрывает. Null → обычное сообщение.
  final List<AlbumTile>? albumTiles;
  final String? albumCaption;

  /// Tap по картинке-вложению → host открывает галерею всех картинок чата
  /// с листанием (ChatScreen). Null → одиночный полноэкранный просмотр.
  final void Function(AttachmentRef tapped)? onOpenImage;

  /// Зовётся при тапе по retry-button у failed bubble. На sent/pending —
  /// not invoked. ChatScreen перенаправляет в `controller.retry(txnId)`.
  final void Function(ChatMessage failed) onRetry;
  final Future<void> Function(String text, String eventId)? onCrmReply;

  /// **TASK19 Chunk 3**: RPC для рендеринга attachment thumbnail/full
  /// в media-сообщениях. Required когда `message.attachment != null`;
  /// если null — bubble просто пропускает attachment render. Production
  /// flow: ChatScreen берёт из runtime singleton.
  final DownloadAttachmentThumbnailRpc? thumbnailRpc;
  final DownloadAttachmentRpc? fullSizeRpc;

  /// **TASK37 Chunk 2**: long-press → message action sheet (Edit/Delete/
  /// Copy). Tombstone (`isDeleted`) — long-press disabled (no actions
  /// available). Пендинг/failed — long-press disabled (нет stable
  /// matrixEventId-а до RPC return).
  ///
  /// **Issue #6**: на desktop/web тот же колбэк вызывается правым кликом
  /// мыши (secondary tap) — с теми же гардами.
  final void Function(ChatMessage)? onLongPress;

  /// **TASK16-A**: lookup для reply chip rendering.
  /// `message.replyToMessageId != null` → bubble зовёт closure для
  /// поиска target в `state.messages`. Cache miss (`null`) → placeholder
  /// chip «Original message unavailable» (per Q1 — БЕЗ fetch+scroll
  /// в MVP). ChatScreen wraps `MessagesController.findByEventId`.
  final ChatMessage? Function(String matrixEventId)? findReplyTarget;

  /// **TASK16-A**: tap по reply chip → best-effort scroll-to-original.
  /// Если null — chip non-tappable (display only). ChatScreen передаёт
  /// closure, который пробует найти original в текущем listview-е и
  /// scroll-ится к его позиции; если не виден — silent no-op (MVP).
  final void Function(String matrixEventId)? onReplyChipTap;

  /// **Issue #41**: тап по шапке «Переслано от X» → открыть первоисточник.
  /// Если null ИЛИ у сообщения нет [ChatMessage.forwardedSource] — шапка
  /// рисуется как раньше, БЕЗ признаков кликабельности (тот же принцип, что
  /// у reply-chip: `tappable = target != null && onTap != null`). Обещать
  /// переход, которого не будет, хуже, чем не обещать вовсе — а координат
  /// нет у всех сообщений, пересланных до issue #41.
  final void Function(ForwardSource source)? onForwardedHeaderTap;

  /// **TASK16-A**: participants комнаты, indexed by `messengerUserId` —
  /// нужен для:
  ///   * resolve sender displayName при rendering reply chip header;
  ///   * mention highlighting (filter `@<token>` matches).
  /// `null` → bubble fallback на raw matrix ids / no-mention-styling
  /// (тестовый/MVP path без RoomDetails).
  final Map<int, RoomParticipant>? participantsByMessengerId;

  /// **TASK16-A**: alternative index by `matrixUserId` для resolve-а
  /// reply target sender display name (target.senderMatrixUserId →
  /// participant). Передаётся вместе с messengerId map (оба строятся
  /// в ChatScreen один раз).
  final Map<String, RoomParticipant>? participantsByMatrixId;

  /// **B11 read receipts**: сколько peer-ов прочитали это сообщение.
  /// 0 (default) → одна галочка «sent». 1+ → две синие галочки «read».
  /// Только для own messages — peer-bubbles не показывают индикатор.
  final int readByPeerCount;

  /// **B11 read receipts (groups)**: если `true`, в `_StatusIcon` для
  /// own sent-bubble показывается `Icons.visibility` + counter вместо
  /// `done_all`. Для direct-чатов (`false`) поведение прежнее:
  /// серая ✓ → синяя ✓✓ при прочтении peer-ом.
  final bool isGroupChat;

  /// **B11 read receipts (groups)**: tap по counter-у — открывает
  /// bottom-sheet со списком «Прочитали / Не прочитали». Если `null`
  /// или `isGroupChat=false` — counter non-tappable (status icon
  /// остаётся декоративным).
  final VoidCallback? onTapReadStatus;

  /// **Emoji reactions**: агрегированные группы реакций (emoji × count)
  /// под bubble. Пустой list → чипы не рендерятся. Свои реакции
  /// (`group.mine`) подсвечены accent-цветом.
  final List<ReactionGroup> reactions;

  /// **Emoji reactions**: tap по чипу → toggle своей реакции с этим
  /// emoji-ключом. Если `null` — чипы display-only (не tappable).
  final void Function(String key)? onToggleReaction;

  /// **B16-ext (phase 2)**: показать аватар отправителя слева от bubble.
  /// Только для peer-сообщений в group-чатах (`!isOwn && isGroupChat`).
  /// ChatScreen ставит `true` на нижнем сообщении серии одного отправителя
  /// (Telegram-style); на остальных group-peer bubble-ах рендерится
  /// spacer той же ширины — для выравнивания. Для own/direct — игнор.
  final bool showSenderAvatar;

  /// **Issue #39**: подпись отправителя ПЕРВОЙ строкой внутри peer-пузыря
  /// (Telegram-style: accent-имя над телом сообщения). Ставится на верхнем
  /// сообщении серии одного отправителя — ChatScreen считает признак и
  /// включает его везде, где собеседников может быть больше одного
  /// (группа/команда/support/бот), а не только в `RoomType.group`.
  ///
  /// Если участник помечен `ParticipantKind.bot` — рядом с именем
  /// рисуется иконка робота и бейдж «Бот», чтобы в поддержке было видно,
  /// где автоответ, а где живой оператор. Для own-пузырей игнорируется.
  final bool showSenderName;

  /// **TASK69 2C**: тап по аватару отправителя (group peer-bubble) → передаёт
  /// `senderMatrixUserId` наверх. ChatScreen резолвит участника и предлагает
  /// «Упомянуть». `null` → аватар не кликабелен (прежнее поведение).
  final void Function(String senderMatrixUserId)? onSenderAvatarTap;

  /// **TASK82**: число ответов в треде, корнем которого является ЭТО
  /// сообщение (якорь задачи). Сводку присылает сервер только для корней
  /// с ≥1 ответом — `null`/`0` значит «тред показывать нечего», и строка
  /// «Обсуждение (N)» не рисуется.
  ///
  /// Приходит параметром, а не читается из `message`, по той же причине,
  /// что `reactions`/`readByPeerCount`: bubble остаётся «глупым» —
  /// решение «показывать ли ссылку здесь» принимает экран. Внутри самого
  /// треда ([ThreadScreen]) якорь рисуется БЕЗ ссылки — иначе тред
  /// открывал бы сам себя.
  final int? threadReplyCount;

  /// **TASK82**: тап по строке «Обсуждение (N)» → открыть тред задачи.
  /// `null` → строка не рисуется вовсе (обещать переход, которого нет,
  /// хуже, чем не обещать — тот же принцип, что у reply-chip-а).
  final VoidCallback? onOpenThread;

  /// **TASK83 значок задачи**: тап по значку задачи на ИСХОДНОМ сообщении.
  /// Прокидываем корень треда и URL, а КУДА вести (тред vs issue) решает
  /// экран: `taskThreadRootEventId != null` → тред задачи, иначе → `taskUrl`
  /// во внешнем браузере. `null` → значок не рисуется (нет обработчика —
  /// нечем открыть; тот же принцип-гейт, что у [onOpenThread]).
  ///
  /// Значок сам берёт данные из [ChatMessage] (`taskStage`/`taskUrl`/
  /// `taskThreadRootEventId`) — bubble остаётся «глупым», а маршрутизацию
  /// (и её тесты) держит экран.
  /// **Issue #99**: вместе с маршрутом отдаём и ИМЯ задачи (`taskKey` /
  /// `taskTitle`) — иначе экран, открывая тред, назвать задачу не может, и
  /// шапка получается безымянной. Пузырь остаётся «глупым»: он не решает,
  /// куда вести, только передаёт то, что знает о задаче.
  final void Function(
    String? threadRootEventId,
    String? url, {
    String? taskKey,
    String? taskTitle,
  })?
  onOpenTask;

  /// Ширина левого gutter-а под аватар (avatar + gap). Держим в одном
  /// месте, чтобы avatar и spacer совпадали.
  static const double _kAvatarSize = 28;
  static const double _kAvatarGap = 8;

  /// Левый gutter peer-bubble в group-чате: аватар отправителя на нижнем
  /// сообщении серии (`showSenderAvatar`), иначе spacer той же ширины.
  ///
  /// **TASK69 2C**: если задан [onSenderAvatarTap] — аватар кликабелен (тап →
  /// «Упомянуть» этого участника, гейт/меню — на стороне ChatScreen). В режиме
  /// выбора ([selectionMode]) тап по аватару не перехватываем.
  /// Человекочитаемое имя отправителя. Приоритет — как задокументировано в
  /// [ChatMessage.senderDisplayName]:
  ///   1) `senderDisplayName` — server-fresh, корректно даже для ex-members
  ///      И в контекстах без participants-карты (лента треда, поиск, пины —
  ///      там `participantsByMatrixId` не прокидывается, иначе имя падало бы
  ///      до matrix-localpart, напр. `nsg-nsg-…` вместо «Chatista Support Bot»);
  ///   2) `participants[mxid].displayName` — резерв, если серверное поле null;
  ///   3) matrix-localpart (`@bob:home` → `bob`); 4) сырой mxid.
  /// Общий резолвер для аватара и подписи (issue #39), чтобы не расходились.
  String _resolveSenderName() {
    final serverDn = message.senderDisplayName;
    if (serverDn != null && serverDn.isNotEmpty) return serverDn;
    final p = participantsByMatrixId?[message.senderMatrixUserId];
    final dn = p?.displayName;
    if (dn != null && dn.isNotEmpty) return dn;
    return _matrixLocalpart(message.senderMatrixUserId) ??
        message.senderMatrixUserId;
  }

  /// **Issue #39**: отправитель — бот/интеграция/системный аккаунт, а не
  /// живой человек. Признак приходит с сервера в
  /// `RoomParticipant.participantKind`; `null` (старый сервер / участник
  /// не в комнатном контексте) трактуем как обычного пользователя.
  bool get _senderIsBot {
    final kind =
        participantsByMatrixId?[message.senderMatrixUserId]?.participantKind;
    return kind == ParticipantKind.bot ||
        kind == ParticipantKind.integration ||
        kind == ParticipantKind.aiAgent;
  }

  Widget _buildLeadingAvatar() {
    if (!showSenderAvatar) {
      return const SizedBox(width: _kAvatarSize + _kAvatarGap);
    }
    final p = participantsByMatrixId?[message.senderMatrixUserId];
    final name = _resolveSenderName();
    Widget avatar = NsgAvatarImage(
      mxcUrl: p?.avatarUrl,
      fallbackName: name,
      size: _kAvatarSize,
    );
    final tap = onSenderAvatarTap;
    if (tap != null && !selectionMode) {
      avatar = GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => tap(message.senderMatrixUserId),
        child: avatar,
      );
    }
    return Padding(
      padding: const EdgeInsets.only(right: _kAvatarGap),
      child: avatar,
    );
  }

  Future<Map<String, dynamic>> _readCrmProposalStatus(int id) async {
    final client = MessengerRuntime.instance.clientOrNull;
    if (client == null) throw StateError('CRM unavailable');
    return CrmRpc(client.crm).proposalStatus(id);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    // TASK22 Chunk 2: domain tokens — host-app может override через
    // `NsgMessengerTheme.bubbleTokens`. Fallback на константы из
    // TASK15 Chunk 2 (никаких visual breaking changes для existing
    // tests / customer integrations без override).
    final tokens =
        theme.extension<NsgMessageBubbleTokens>() ??
        NsgMessageBubbleTokens.fallback;

    // **Читаемость поверх обоев.** В glass-темах пузырь полупрозрачный
    // (свой — акцент под 33%, чужой — белый под 18%) и лежит прямо на
    // обоях, а обои неравномерные: внизу экрана, где как раз свежие
    // сообщения, у палитр самые светлые пятна — светлый текст на
    // посветлевшем пузыре переставал читаться.
    //
    // Накладываем пузырь на опорный тёмный тон палитры (`bubbleInk`) —
    // он становится непрозрачным, и контраст больше не зависит от того,
    // какое пятно обоев оказалось под сообщением. «Стекло» остаётся
    // видно вокруг пузырей, в шапке и в поле ввода — то есть там, где
    // под ним нет текста.
    final rawBubble = isOwn
        ? colors.primaryContainer
        : tokens.peerBubble ?? colors.surfaceContainerHighest;
    final ink = tokens.bubbleInk;
    // **issue #151**: стикер рисуется без пузыря — так его и ожидают
    // увидеть. Фон и отступы снимаем здесь, саму картинку рисует
    // `StickerBubble`.
    final isSticker =
        message.msgType == kStickerMsgType &&
        message.sticker != null &&
        message.attachment != null &&
        thumbnailRpc != null &&
        fullSizeRpc != null;

    final bubbleColor = ink == null
        ? rawBubble
        : Color.alphaBlend(rawBubble, ink);
    final textColor = isOwn ? colors.onPrimaryContainer : colors.onSurface;

    // **Акцент поверх акцента.** Тот же корень, вид сбоку: в glass-темах
    // `primary` — ЭТО цвет обоев (у sunset и ember нижние пятна ровно он),
    // а свой пузырь — тот же акцент под 33%. Ссылки, упоминания, имя
    // автора, шапка цитаты красились чистым `primary` — выходило
    // «оранжевое по оранжевому». Оттенок сохраняем, светлоту двигаем к
    // цвету текста ровно настолько, чтобы взять порог контраста.
    final accent = readableAccent(
      colors.primary,
      bubbleColor,
      toward: textColor,
    );
    // Цитата лежит на своей (более тёмной) плашке — акцент для неё
    // считаем от ЕЁ фона, иначе в светлых темах он оказывается ярче, чем
    // нужно, а в тёмных — тусклее.
    final quoteSurface = highlightSurface(
      bubbleColor,
      theme.brightness,
      strength: HighlightStrength.subtle,
    );
    final quoteAccent = readableAccent(
      colors.primary,
      quoteSurface,
      toward: textColor,
    );

    final align = isOwn ? CrossAxisAlignment.end : CrossAxisAlignment.start;
    final mainAlign = isOwn ? MainAxisAlignment.end : MainAxisAlignment.start;

    final lang = Localizations.maybeLocaleOf(context)?.languageCode ?? 'en';
    // RelativeTimeText сам пересчитывает строку каждую минуту — без него
    // bubble замораживал бы «только что» до следующего setState от
    // родителя (см. doc у `RelativeTimeText`).
    final l = NsgL10n.of(context);
    // TASK37: tombstone — italic «Message deleted» placeholder. Body
    // cleared, attachment hidden, long-press disabled. Telegram-style.
    final isTombstone = message.isDeleted;
    final tombstoneColor = textColor.withValues(alpha: 0.55);
    // TASK37: long-press на ОТПРАВЛЕННОМ — полный набор действий; для них
    // нужен stable matrixEventId. Tombstone — нет actions (Edit/Delete
    // already-deleted).
    //
    // **OUTBOX**: своё ещё-не-ушедшее сообщение тоже long-press-абельно.
    // Иначе строку персистентной очереди нечем было ни повторить (кнопка
    // «!» есть только у failed, а зависший в бэкоффе item — pending), ни
    // отменить — файл из Share Extension висел «в отправке» неделями.
    // Шит сам покажет для него компактный набор (повторить / отменить
    // отправку / копировать) — см. `showMessageActionSheet`.
    final canLongPress =
        !selectionMode &&
        onLongPress != null &&
        !isTombstone &&
        ((message.isSent && message.matrixEventId != null) ||
            (isOwn && !message.isSent && message.clientTxnId != null));

    final Widget content = Padding(
      // TASK22 Phase2 Chunk 1: vertical = interBubbleSpacing / 2 — соседние
      // bubble-ы дают суммарный gap == full interBubbleSpacing. Horizontal
      // остаётся hardcoded — TODO(task22-phase3): tokenize bubble-row margin.
      padding: EdgeInsets.symmetric(
        horizontal: 12,
        vertical: tokens.interBubbleSpacing / 2,
      ),
      child: Row(
        mainAxisAlignment: mainAlign,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // B16-ext (phase 2): аватар отправителя слева — только peer-bubble
          // в group-чате. На не-последних сообщениях серии — spacer (выравнивание).
          if (!isOwn && isGroupChat) _buildLeadingAvatar(),
          Flexible(
            child: Column(
              crossAxisAlignment: align,
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onLongPress: canLongPress
                      ? () => onLongPress!(message)
                      : null,
                  // Issue #6: правый клик мыши (desktop/web) открывает то же
                  // меню действий, что и long-press. Гард ОБЩИЙ
                  // (canLongPress): sent + не-tombstone + вне selectionMode.
                  // На touch-платформах secondary tap не случается, поэтому
                  // обработчик безопасен без платформенных if-ов.
                  onSecondaryTapUp: canLongPress
                      ? (_) => onLongPress!(message)
                      : null,
                  child: Container(
                    constraints: BoxConstraints(
                      maxWidth:
                          MediaQuery.of(context).size.width *
                          tokens.maxWidthFraction,
                    ),
                    padding: isSticker ? EdgeInsets.zero : tokens.padding,
                    decoration: BoxDecoration(
                      color: isSticker ? Colors.transparent : bubbleColor,
                      borderRadius: isOwn
                          ? tokens.radiusOwn
                          : tokens.radiusPeer,
                    ),
                    child: Column(
                      crossAxisAlignment: align,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // **TASK83 значок задачи**: у ИСХОДНОГО сообщения —
                        // компактный значок цвета стадии в ВЕРХНЕМ углу пузыря
                        // (cross-axis align: у своих справа, у чужих слева).
                        // Намеренно наверху, тогда как тред-ссылка «Обсуждение
                        // (N)» — внизу: разные вертикальные края, поэтому даже
                        // на сообщении, которое разом и якорь треда, и источник
                        // задачи, они не наедут (см. TASK83, «конфликт
                        // с thread-link»). Рисуется только когда есть данные
                        // задачи И обработчик перехода.
                        if (message.hasTaskBadge && onOpenTask != null)
                          _TaskBadge(
                            stage: message.taskStage,
                            color: taskStageColor(message.taskStage, theme),
                            onTap: () => onOpenTask!(
                              message.taskThreadRootEventId,
                              message.taskUrl,
                              taskKey: message.taskKey,
                              taskTitle: message.taskTitle,
                            ),
                          ),
                        // **Issue #39**: «кто написал» — самой первой строкой
                        // пузыря, ДО forwarded/reply-шапок. Раньше подпись
                        // не рисовалась нигде (в группах был только аватар),
                        // из-за чего support-лента читалась как монолог.
                        if (!isOwn && showSenderName)
                          _SenderNameLabel(
                            name: _resolveSenderName(),
                            // **#5663**: роль отправителя в ЭТОЙ комнате.
                            memberLabel: visibleMemberLabel(
                              participantsByMatrixId?[message
                                  .senderMatrixUserId],
                            ),
                            isBot: _senderIsBot,
                            botLabel: l.supportTeamBotBadge,
                            accentColor: accent,
                          ),
                        if (isTombstone)
                          Text(
                            l.messageDeletedPlaceholder,
                            style: TextStyle(
                              color: tombstoneColor,
                              fontStyle: FontStyle.italic,
                            ),
                          )
                        else ...[
                          // **Пересылка (forward)**: шапка «Переслано от X»
                          // самой первой в bubble (как в Telegram).
                          if (message.isForwarded)
                            _ForwardedHeader(
                              name: message.forwardedFromName!,
                              // Issue #41: кликабельна только когда есть И
                              // координаты первоисточника, И обработчик.
                              source: message.forwardedSource,
                              onTap: onForwardedHeaderTap,
                              accentColor: accent,
                            ),
                          // TASK16-A: reply chip ПЕРЕД attachment/body.
                          if (message.replyToMessageId != null)
                            _ReplyChip(
                              replyToMessageId: message.replyToMessageId!,
                              findReplyTarget: findReplyTarget,
                              onTap: onReplyChipTap,
                              participantsByMatrixId: participantsByMatrixId,
                              textColor: textColor,
                              accentColor: quoteAccent,
                              quoteSurface: quoteSurface,
                            ),
                          // **TASK58 (автопост статусов)**: сообщение с
                          // msgType `nsg.status_card` И распарсенной карточкой
                          // рендерится как card-виджет (цветная рамка по level,
                          // заголовок, текст, поля, ссылка). Если карточки нет
                          // (битый content / старый сервер) — падаем в обычный
                          // body-fallback ниже (unknown msgType уже так делает).
                          // **Поделиться контактом**: карточка человека с
                          // кнопкой «Добавить». Если карточка не
                          // распарсилась (битый content / старый сервер) —
                          // падаем в обычный body-фолбэк «Контакт: Имя».
                          if (message.sharedContactList != null)
                            _SharedContactListBubble(
                              list: message.sharedContactList!,
                              textColor: textColor,
                              background: highlightSurface(
                                bubbleColor,
                                theme.brightness,
                              ),
                            )
                          else if (message.sharedContact != null)
                            _SharedContactBubble(
                              contact: message.sharedContact!,
                              textColor: textColor,
                              background: highlightSurface(
                                bubbleColor,
                                theme.brightness,
                              ),
                            )
                          else if (isSticker)
                            StickerBubble(
                              sticker: message.sticker!,
                              attachment: message.attachment!,
                              thumbnailRpc: thumbnailRpc!,
                              fullSizeRpc: fullSizeRpc!,
                              textColor: textColor,
                            )
                          else if (message.crmProposalId != null &&
                              message.matrixEventId != null &&
                              onCrmReply != null)
                            CrmProposalCard(
                              proposalId: message.crmProposalId!,
                              body: message.body,
                              eventId: message.matrixEventId!,
                              readStatus:
                                  crmReadStatus ?? _readCrmProposalStatus,
                              room: crmRoom,
                              textColor: colors.brightness == Brightness.dark
                                  ? colors.onPrimary
                                  : colors.onSecondaryContainer,
                              reply: onCrmReply!,
                            )
                          else if (message.crmEventDealId != null)
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  message.body,
                                  style: TextStyle(color: textColor),
                                ),
                                TextButton(
                                  onPressed: () => NsgMessenger.openDeal(
                                    context,
                                    message.crmEventDealId!,
                                  ),
                                  child: Text(NsgL10n.of(context).crmOpenDeal),
                                ),
                              ],
                            )
                          else if (message.msgType == 'nsg.status_card' &&
                              message.statusCard != null)
                            _StatusCardBubble(
                              card: message.statusCard!,
                              baseTextColor: textColor,
                            )
                          // TASK19 Chunk 3: render attachment ПЕРЕД body — UI
                          // convention (image/file сверху, text comment снизу).
                          // Если RPC не передан (text-only screen / test без
                          // mock) — пропускаем attachment, body остаётся.
                          // **Альбом**: мозаика вложений + единственная
                          // подпись. Иначе — обычный путь (одиночное
                          // вложение + body).
                          else if (albumTiles != null &&
                              albumTiles!.isNotEmpty &&
                              thumbnailRpc != null &&
                              fullSizeRpc != null) ...[
                            AlbumMosaic(
                              tiles: albumTiles!,
                              thumbnailRpc: thumbnailRpc!,
                              fullSizeRpc: fullSizeRpc!,
                              textColor: textColor,
                              onOpenImage: onOpenImage,
                            ),
                            if ((albumCaption ?? '').trim().isNotEmpty)
                              _BodyText(
                                highlightColor: highlightSurface(
                                  bubbleColor,
                                  theme.brightness,
                                ),
                                body: albumCaption!.trim(),
                                mentionedMessengerUserIds: null,
                                participantsByMessengerId:
                                    participantsByMessengerId,
                                textColor: textColor,
                                mentionColor: accent,
                              ),
                          ] else ...[
                            // **Оптимистичный альбом**: одиночное грузящееся
                            // фото (attachment ещё null, есть локальные байты)
                            // — блюр + прогресс.
                            if (message.isUploadingImage)
                              UploadingImagePreview(
                                bytes: message.localImageBytes!,
                                textColor: textColor,
                              )
                            else if (message.attachment != null &&
                                thumbnailRpc != null &&
                                fullSizeRpc != null)
                              AttachmentBubble(
                                attachment: message.attachment!,
                                thumbnailRpc: thumbnailRpc!,
                                fullSizeRpc: fullSizeRpc!,
                                textColor: textColor,
                                onOpenImage: onOpenImage,
                              ),
                            // Body fallback — для media часто filename
                            // (server-side `defaultAttachmentBody`); скрываем
                            // если body == filename (уже показан в _FileRow).
                            if (_shouldRenderBodyText(message)) ...[
                              _BodyText(
                                highlightColor: highlightSurface(
                                  bubbleColor,
                                  theme.brightness,
                                ),
                                body: message.body,
                                mentionedMessengerUserIds:
                                    message.mentionedMessengerUserIds,
                                participantsByMessengerId:
                                    participantsByMessengerId,
                                textColor: textColor,
                                mentionColor: accent,
                              ),
                              // **issue #90**: карточка ссылки — ПОД текстом.
                              // Сообщение важнее превью: человек написал
                              // текст, а карточка к нему приложение.
                              if (linkPreviews != null)
                                LinkPreviewSection(
                                  store: linkPreviews!,
                                  body: message.body,
                                  textColor: textColor,
                                  accentColor: accent,
                                ),
                            ],
                          ],
                        ],
                        // **TASK82**: строка-кнопка «Обсуждение (N)» на
                        // якоре задачи — вход в тред. Рисуется и на
                        // tombstone-е: переписка задачи переживает
                        // удаление якорного сообщения.
                        if ((threadReplyCount ?? 0) > 0 && onOpenThread != null)
                          _ThreadLink(
                            replyCount: threadReplyCount!,
                            onTap: onOpenThread!,
                            accentColor: accent,
                          ),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            RelativeTimeText(
                              timestamp: message.serverTimestamp.toLocal(),
                              lang: lang,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: onHighlight(textColor, secondary: true),
                                fontSize: 11,
                              ),
                            ),
                            // TASK37: «edited» badge. Не показываем для
                            // tombstone (deleted overrides everything).
                            if (message.isEdited && !isTombstone) ...[
                              const SizedBox(width: 4),
                              Text(
                                '· ${l.messageEditedBadge}',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: onHighlight(
                                    textColor,
                                    secondary: true,
                                  ),
                                  fontSize: 11,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ],
                            if (isOwn && !isTombstone) ...[
                              const SizedBox(width: 6),
                              _StatusIcon(
                                status: message.status,
                                color: textColor,
                                size: tokens.statusIconSize,
                                onRetry: () => onRetry(message),
                                retryTooltip: l.commonRetry,
                                readByPeerCount: readByPeerCount,
                                isGroupChat: isGroupChat,
                                onTapReadStatus: onTapReadStatus,
                                accentColor: accent,
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                // **Emoji reactions**: чипы под bubble (emoji × count).
                // Hidden когда нет реакций или это tombstone.
                if (!isTombstone && reactions.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: _ReactionChips(
                      reactions: reactions,
                      onToggle: onToggleReaction,
                      align: align,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );

    // **Пересылка (мультивыбор)**: вне режима — пузырь как есть. В режиме —
    // строка становится единой selection-мишенью: слева чекбокс-кружок,
    // подсветка фона у выбранных, тап по всей строке тогглит выбор. Внутренние
    // жесты (открыть картинку / retry / реакции / long-press) подавляем через
    // AbsorbPointer, чтобы тап всегда означал «выбрать», а не действие.
    if (!selectionMode) return content;
    final selectFill = selected
        ? colors.primary.withValues(alpha: 0.12)
        : Colors.transparent;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onToggleSelect,
      child: Container(
        color: selectFill,
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 8),
              child: Icon(
                selected ? Icons.check_circle : Icons.radio_button_unchecked,
                color: selected
                    ? colors.primary
                    : colors.onSurfaceVariant.withValues(alpha: 0.7),
              ),
            ),
            Expanded(child: AbsorbPointer(child: content)),
          ],
        ),
      ),
    );
  }
}

/// **Emoji reactions**: горизонтальный Wrap чипов «emoji × count» под
/// bubble. Свои реакции (`group.mine`) подсвечены accent-цветом + рамкой.
/// Tap → toggle через [onToggle].
class _ReactionChips extends StatelessWidget {
  const _ReactionChips({
    required this.reactions,
    required this.onToggle,
    required this.align,
  });

  final List<ReactionGroup> reactions;
  final void Function(String key)? onToggle;
  final CrossAxisAlignment align;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Wrap(
      spacing: 4,
      runSpacing: 4,
      alignment: align == CrossAxisAlignment.end
          ? WrapAlignment.end
          : WrapAlignment.start,
      children: [
        for (final r in reactions)
          _ReactionChip(
            group: r,
            mineColor: colors.primaryContainer,
            mineBorder: colors.primary,
            plainColor: colors.surfaceContainerHighest,
            textColor: colors.onSurface,
            onTap: onToggle == null ? null : () => onToggle!(r.key),
          ),
      ],
    );
  }
}

class _ReactionChip extends StatelessWidget {
  const _ReactionChip({
    required this.group,
    required this.mineColor,
    required this.mineBorder,
    required this.plainColor,
    required this.textColor,
    required this.onTap,
  });

  final ReactionGroup group;
  final Color mineColor;
  final Color mineBorder;
  final Color plainColor;
  final Color textColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final chip = Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: group.mine ? mineColor : plainColor,
        borderRadius: BorderRadius.circular(12),
        border: group.mine ? Border.all(color: mineBorder, width: 1) : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(group.key, style: const TextStyle(fontSize: 13)),
          const SizedBox(width: 4),
          Text(
            '${group.count}',
            style: TextStyle(
              color: textColor.withValues(alpha: 0.85),
              fontSize: 12,
              fontWeight: group.mine ? FontWeight.w700 : FontWeight.w500,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
    if (onTap == null) return chip;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: chip,
    );
  }
}

/// Не рендерим body text для attachment-message если body совпадает с
/// filename (default Matrix convention — body для clients без attachment
/// rendering = filename). UI уже показал filename внутри FileRow или
/// игнорирует для image preview, дублирование добавляет noise.
bool _shouldRenderBodyText(ChatMessage m) {
  if (m.body.isEmpty) return false;
  final attachment = m.attachment;
  if (attachment == null) return true; // plain text — render всегда.
  // Defaults: для image/video — body == filename → hide.
  // Для file — body == filename → также hide (FileRow показал).
  if (m.body == attachment.originalFilename) return false;
  // User добавил отдельный comment к media (Matrix supports — caller
  // подставил `body` отличный от filename) — rendering нужен.
  return true;
}

class _StatusIcon extends StatelessWidget {
  const _StatusIcon({
    required this.status,
    required this.color,
    required this.size,
    required this.onRetry,
    required this.retryTooltip,
    this.readByPeerCount = 0,
    this.isGroupChat = false,
    this.onTapReadStatus,
    this.accentColor,
  });

  final ChatMessageStatus status;
  final Color color;
  final double size;
  final VoidCallback onRetry;
  final String retryTooltip;

  /// **B11 read receipts**: 0 → одна серая галочка (sent); 1+ → две
  /// синие (read). Только для status=sent; pending/failed игнорируют.
  final int readByPeerCount;

  /// **B11 group receipts**: если `true`, sent-status рендерится как
  /// глаз + цифра (вместо ✓/✓✓). Цвет глаза синий если count > 0,
  /// серый иначе. Tap по группе глаз+число → [onTapReadStatus].
  final bool isGroupChat;
  final VoidCallback? onTapReadStatus;
  final Color? accentColor;

  @override
  Widget build(BuildContext context) {
    // Exhaustive switch по enum — если в будущем добавится status, dart
    // analyzer заставит обновить ветку (см. ревью 7038189 #3 про
    // sealed-enum compile guarantees).
    switch (status) {
      case ChatMessageStatus.pending:
        return SizedBox(
          width: size - 2,
          height: size - 2,
          child: CircularProgressIndicator(
            strokeWidth: 1.5,
            color: color.withValues(alpha: 0.7),
          ),
        );
      case ChatMessageStatus.sent:
        // **B11 group**: для group-чатов — глаз + count. Tap → bottom-
        // sheet «прочитали / не прочитали». Counter всегда виден
        // (даже 0), чтобы юзер мог открыть детальный список и убедиться
        // что никто ещё не открыл.
        if (isGroupChat) {
          final hasReaders = readByPeerCount > 0;
          final iconColor = hasReaders
              ? (accentColor ?? Colors.lightBlueAccent.shade400)
              : color.withValues(alpha: 0.7);
          final indicator = Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '$readByPeerCount',
                  style: TextStyle(
                    color: iconColor,
                    fontSize: size - 4,
                    fontWeight: FontWeight.w600,
                    fontFeatures: const [FontFeature.tabularFigures()],
                    height: 1.0,
                  ),
                ),
                const SizedBox(width: 3),
                Icon(Icons.visibility, size: size, color: iconColor),
              ],
            ),
          );
          if (onTapReadStatus == null) return indicator;
          return InkWell(
            onTap: onTapReadStatus,
            borderRadius: BorderRadius.circular(6),
            child: indicator,
          );
        }
        // **B11 direct**: read → две синие галочки (Telegram-style).
        if (readByPeerCount > 0) {
          return Icon(
            Icons.done_all,
            size: size,
            color: Colors.lightBlueAccent.shade400,
          );
        }
        return Icon(
          Icons.check,
          size: size,
          color: color.withValues(alpha: 0.7),
        );
      case ChatMessageStatus.failed:
        return Tooltip(
          message: retryTooltip,
          child: InkWell(
            onTap: onRetry,
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.all(2),
              child: Icon(
                Icons.error_outline,
                size: size + 2,
                color: Theme.of(context).colorScheme.error,
              ),
            ),
          ),
        );
    }
  }
}

/// **Issue #39**: подпись «кто написал» первой строкой peer-пузыря.
///
/// До этого имя отправителя не показывалось нигде — в группах был только
/// аватар слева, а в support-комнате и его нет, поэтому лента бота,
/// операторов и самого пользователя читалась как сплошной монолог.
///
/// Ботам ([isBot]) рисуем иконку робота + бейдж «Бот» — в поддержке важно
/// с первого взгляда отличить автоответ от живого оператора.
class _SenderNameLabel extends StatelessWidget {
  const _SenderNameLabel({
    required this.name,
    this.memberLabel,
    required this.isBot,
    required this.botLabel,
    required this.accentColor,
  });

  final String name;

  /// **#5663**: подпись участника в этой комнате («Тренер „Зенит-2014“»,
  /// «Родитель игрока Сидоров С.»). Строкой ПОД именем; null — как раньше.
  final String? memberLabel;
  final bool isBot;

  /// Локализованное «Бот» (переиспользуем `supportTeamBotBadge` — тот же
  /// смысл, что и в экране команды поддержки).
  final String botLabel;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    final nameRow = _buildNameRow();
    final label = memberLabel;
    if (label == null) return nameRow;
    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          nameRow,
          Text(
            label,
            key: const Key('senderMemberLabel'),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: accentColor.withValues(alpha: 0.75),
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNameRow() {
    return Padding(
      padding: EdgeInsets.only(bottom: memberLabel == null ? 2 : 0),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isBot) ...[
            Icon(Icons.smart_toy_outlined, size: 13, color: accentColor),
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: accentColor,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          if (isBot) ...[
            const SizedBox(width: 4),
            DecoratedBox(
              decoration: BoxDecoration(
                color: accentColor.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Text(
                  botLabel,
                  style: TextStyle(
                    color: accentColor,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// **TASK16-A**: chip над body bubble, показывающий original message
/// **Пересылка (forward)**: шапка «Переслано от X» в bubble пересланного
/// сообщения (как в Telegram). Icon + accent-italic имя первого автора.
///
/// **Issue #41**: если известны координаты первоисточника ([source]) и хост
/// дал обработчик ([onTap]) — шапка становится кнопкой перехода к исходному
/// сообщению (подчёркивание + курсор-рука). Иначе рисуется ровно как раньше:
/// у сообщений, пересланных ДО issue #41, координат в content-е нет, и
/// кликабельный вид обещал бы переход, которого не произойдёт.
class _ForwardedHeader extends StatelessWidget {
  const _ForwardedHeader({
    required this.name,
    required this.accentColor,
    this.source,
    this.onTap,
  });

  final String name;
  final Color accentColor;
  final ForwardSource? source;
  final void Function(ForwardSource source)? onTap;

  @override
  Widget build(BuildContext context) {
    final l = NsgL10n.of(context);
    // Тот же гейт, что у `_ReplyChip`: нет цели ИЛИ нет обработчика —
    // не притворяемся кликабельными.
    final src = source;
    final tappable = src != null && onTap != null;
    final label = Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.forward, size: 13, color: accentColor),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              l.messageForwardedFrom(name),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: accentColor,
                fontSize: 12,
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.w600,
                // Единственное визуальное отличие кликабельной шапки —
                // подчёркивание: «здесь можно нажать».
                decoration: tappable ? TextDecoration.underline : null,
                decorationColor: accentColor,
              ),
            ),
          ),
        ],
      ),
    );

    if (!tappable) return label;
    return InkWell(
      onTap: () => onTap!(src),
      borderRadius: BorderRadius.circular(4),
      child: label,
    );
  }
}

/// **TASK82**: строка-кнопка «Обсуждение (N) →» под телом якорного
/// сообщения задачи. Тап открывает [ThreadScreen] с лентой треда.
///
/// Сделана по образцу [_ReplyChip]: акцентная строка внутри пузыря, а не
/// отдельная кнопка под ним — визуально она принадлежит карточке задачи,
/// а не ленте. Ключ [Key] стабильный (`threadLink`) — виджет-тесты ищут
/// вход в тред по нему, не завися от текста и локали.
class _ThreadLink extends StatelessWidget {
  const _ThreadLink({
    required this.replyCount,
    required this.onTap,
    required this.accentColor,
  });

  final int replyCount;
  final VoidCallback onTap;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    final l = NsgL10n.of(context);
    return InkWell(
      key: const Key('threadLink'),
      onTap: onTap,
      borderRadius: BorderRadius.circular(4),
      child: Padding(
        padding: const EdgeInsets.only(top: 6, bottom: 2),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.forum_outlined, size: 14, color: accentColor),
            const SizedBox(width: 4),
            Text(
              l.threadOpenDiscussion(replyCount),
              style: TextStyle(
                color: accentColor,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 2),
            Icon(Icons.chevron_right, size: 14, color: accentColor),
          ],
        ),
      ),
    );
  }
}

/// **TASK83 значок задачи**: цвет значка по стадии тикета. Маппинг — в SDK, а
/// не в данных: цвета это тема, сервер отдаёт стадию строкой.
///   * `in_progress` — янтарный (в работе);
///   * `accepted` — зелёный (принято/выполнено);
///   * `rejected` — красный (закрыто без выполнения);
///   * `new` и **null** (TaskLink без тикета — «задача заведена») —
///     нейтральный/приглушённый: задача есть, работа ещё не началась.
///
/// `in_progress`/`accepted`/`rejected` намеренно совпадают по цвету с бейджами
/// экрана «Мои обращения» ([_stageStyle] в `my_tickets_screen.dart`), чтобы
/// один и тот же статус читался одинаково; `new` здесь приглушён (а не синий,
/// как там), чтобы значок на своём сообщении не «кричал» до начала работы.
Color taskStageColor(String? stage, ThemeData theme) => switch (stage) {
  'in_progress' => Colors.orange,
  'accepted' => Colors.green,
  'rejected' => Colors.redAccent,
  // **issue #98** «ждёт ответа» — индиго, и он тут единственный, кто зовёт
  // ДЕЙСТВОВАТЬ: мяч на стороне заявителя. Янтарный (как `in_progress`) сказал
  // бы «работа идёт» — ровно наоборот; красный (как `rejected`) читался бы как
  // отказ. Индиго — тот же, что у бейджа «Ждём ответа» в «Моих обращениях»
  // ([_stageStyle]), чтобы один статус читался одинаково на обоих экранах.
  'awaiting_user' => Colors.indigo,
  // **issue #98** «приостановлена» — приглушённый, но отличный от «заведена»:
  // работа стоит осознанно, кричать не о чем.
  'on_hold' => Colors.blueGrey,
  // 'new' и всё неизвестное/пустое → нейтральный «заведена».
  _ => theme.colorScheme.onSurfaceVariant,
};

/// **TASK83**: человекочитаемая подпись стадии для тултипа значка (ru/en через
/// [NsgL10n]). null/неизвестное → «заведена» (TaskLink есть, тикета нет).
String taskStageLabel(String? stage, NsgL10n l) => switch (stage) {
  'new' => l.taskStageNew,
  'in_progress' => l.taskStageInProgress,
  'accepted' => l.taskStageAccepted,
  'rejected' => l.taskStageRejected,
  // **issue #98**: «ждём ответа заявителя» и «отложено» — состояния, в которых
  // работа стоит. Раньше оба показывались как «В работе» (у задачи есть
  // исполнитель), и человек ждал нас, пока мы ждали его.
  'awaiting_user' => l.taskStageAwaitingUser,
  'on_hold' => l.taskStageOnHold,
  _ => l.taskStageCreated,
};

/// **TASK83 значок задачи** на ИСХОДНОМ сообщении: компактный чип задачи
/// цвета стадии в углу пузыря. Тап ведёт в обсуждение задачи (или в issue —
/// решает экран, см. [MessageBubble.onOpenTask]).
///
/// **TASK88**: рядом с иконкой — короткая подпись «Задача» ([NsgL10n.taskLabel])
/// в цвет стадии, чтобы функцию было видно, а не угадывать. Полная подпись
/// стадии — по-прежнему в тултипе («Задача: <статус>»). Компактно (Row
/// `mainAxisSize.min`), не ломая перенос пузыря и соседство с «Обсуждение (N)».
/// Ключи [Key] стабильны: `taskBadge` (сам чип, тесты ищут значок), а
/// `taskBadgeLabel` (подпись) — не завися от иконки/локали.
class _TaskBadge extends StatelessWidget {
  const _TaskBadge({
    required this.stage,
    required this.color,
    required this.onTap,
  });

  final String? stage;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = NsgL10n.of(context);
    final label = taskStageLabel(stage, l);
    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: Tooltip(
        message: l.taskBadgeTooltip(label),
        child: InkWell(
          key: const Key('taskBadge'),
          onTap: onTap,
          borderRadius: BorderRadius.circular(10),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.assignment_outlined, size: 14, color: color),
                const SizedBox(width: 4),
                Text(
                  l.taskLabel,
                  key: const Key('taskBadgeLabel'),
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: color,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// для reply. Lookup через `findReplyTarget(replyToMessageId)`:
///   * found → header `<senderDisplayName>`, preview body (1 line, эллипсис).
///   * miss → italic placeholder «Original message unavailable» (per Q1
///     — без fetch+scroll-to-original в MVP; Phase2 backlog).
class _ReplyChip extends StatelessWidget {
  const _ReplyChip({
    required this.replyToMessageId,
    required this.findReplyTarget,
    required this.onTap,
    required this.participantsByMatrixId,
    required this.textColor,
    required this.accentColor,
    required this.quoteSurface,
  });

  final String replyToMessageId;
  final ChatMessage? Function(String)? findReplyTarget;
  final void Function(String)? onTap;
  final Map<String, RoomParticipant>? participantsByMatrixId;
  final Color textColor;
  final Color accentColor;

  /// Непрозрачная подложка цитаты — считается от фона пузыря.
  final Color quoteSurface;

  @override
  Widget build(BuildContext context) {
    final l = NsgL10n.of(context);
    final target = findReplyTarget?.call(replyToMessageId);

    final String header;
    final String preview;
    if (target == null) {
      header = '';
      preview = l.replyChipUnavailable;
    } else {
      final p = participantsByMatrixId?[target.senderMatrixUserId];
      header = p?.displayName ?? target.senderMatrixUserId;
      // Tombstone target → preview = «Message deleted» italic-style;
      // attachment-only без body — fallback на filename/generic.
      if (target.isDeleted) {
        preview = l.messageDeletedPlaceholder;
      } else if (target.body.isNotEmpty) {
        preview = target.body;
      } else if (target.attachment != null) {
        preview = target.attachment!.originalFilename;
      } else {
        preview = '';
      }
    }

    final tappable = target != null && onTap != null;
    final chip = Container(
      margin: const EdgeInsets.only(bottom: 4),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        border: Border(left: BorderSide(color: accentColor, width: 3)),
        // Подложка цитаты — от фона пузыря, а не от цвета текста: второе
        // тянуло фон К тексту и съедало контраст (жалоба на читаемость).
        color: quoteSurface,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (header.isNotEmpty)
            Text(
              header,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: accentColor,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          Text(
            preview,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: textColor.withValues(alpha: 0.75),
              fontSize: 12,
              fontStyle: target == null ? FontStyle.italic : FontStyle.normal,
            ),
          ),
        ],
      ),
    );

    if (!tappable) return chip;
    return InkWell(
      onTap: () => onTap!(replyToMessageId),
      borderRadius: BorderRadius.circular(4),
      child: chip,
    );
  }
}

/// **TASK16-A**: render body с подсветкой mentions.
///
/// Algorithm:
///   * Если `mentionedMessengerUserIds` empty/null — plain Text.
///   * Build `displayName → resolved` set из mentioned participants.
///   * Scan body regex `@[A-Za-z0-9_.\-]+` → каждый token, если matches
///     одно из mentioned displayNames (case-insensitive) — wrap в
///     accent-coloured TextSpan; иначе — plain. Anti false-positive:
///     literal `@foo` в тексте без mention intent остаётся не-styled.
///
/// **Self-mention**: на MVP rendering uniform для всех mentioned
/// (Q sign-off — own self-mention identical visually). Push-route
/// usage отдельно (TASK20 push routing).
/// Максимальное число строк для свёрнутого bubble.
///
/// При превышении показывается ссылка «Показать полностью» (см.
/// `l.messageShowMore`); по tap-у — `_expanded = true`, bubble
/// разворачивается inline. Telegram Web / Slack convention.
///
/// 12 строк — баланс: длинное сообщение не растягивает список на весь
/// экран (вытесняя соседние bubble-ы и ломая scroll-position), но и
/// не превращается в нечитаемый огрызок.
const int _kBodyMaxLinesCollapsed = 12;

/// Пороговая длина body, ниже которой пропускаем `TextPainter`-probe
/// и сразу рендерим без collapse. Дёшево по CPU + 99% сообщений
/// короче.
const int _kBodyProbeMinChars = 250;

/// **issue #80**: блок кода отдельным виджетом — с горизонтальной
/// прокруткой и кнопкой «копировать».
///
/// Прокрутка, а не перенос: в коде отступы значат смысл, и перенос по
/// ширине пузыря ломал выравнивание. `softWrap: false` здесь обязателен —
/// без него `SingleChildScrollView` нечего прокручивать, текст свернётся
/// по ширине сам.
///
/// Кнопка «копировать» вместо прежнего тапа по тексту: тап по коду теперь
/// нужен для прокрутки, и совмещать их значило бы копировать при каждой
/// попытке проскроллить.
class _CodeBlockView extends StatelessWidget {
  const _CodeBlockView({
    required this.code,
    required this.textColor,
    required this.background,
    required this.onCopy,
    this.maxLines,
  });

  final String code;
  final Color textColor;
  final Color background;
  final VoidCallback onCopy;

  /// Ограничение высоты в свёрнутом виде. `null` — показываем целиком.
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    final l = NsgL10n.of(context);
    final style = codeBlockTextStyle(TextStyle(color: textColor));
    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Stack(
        children: [
          Padding(
            // Справа больше — под кнопку копирования, чтобы она не легла
            // поверх кода.
            padding: const EdgeInsets.fromLTRB(8, 6, 36, 6),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Text(
                code,
                softWrap: false,
                maxLines: maxLines,
                overflow: maxLines == null
                    ? TextOverflow.clip
                    : TextOverflow.fade,
                style: style,
              ),
            ),
          ),
          Positioned(
            top: 0,
            right: 0,
            child: IconButton(
              icon: const Icon(Icons.copy_rounded, size: 16),
              color: textColor.withValues(alpha: 0.7),
              tooltip: l.messageActionCopy,
              visualDensity: VisualDensity.compact,
              padding: const EdgeInsets.all(4),
              constraints: const BoxConstraints(),
              onPressed: onCopy,
            ),
          ),
        ],
      ),
    );
  }
}

class _BodyText extends StatefulWidget {
  const _BodyText({
    required this.body,
    required this.mentionedMessengerUserIds,
    required this.participantsByMessengerId,
    required this.textColor,
    required this.mentionColor,
    required this.highlightColor,
  });

  final String body;
  final List<int>? mentionedMessengerUserIds;
  final Map<int, RoomParticipant>? participantsByMessengerId;
  final Color textColor;
  final Color mentionColor;

  /// Непрозрачная подложка код-плашек. Считается от фона ПУЗЫРЯ (см.
  /// `highlightSurface`), а не от цвета текста: подложка от цвета текста
  /// в тёмной теме сливалась с ним — чем плотнее, тем хуже читалось.
  final Color highlightColor;

  @override
  State<_BodyText> createState() => _BodyTextState();
}

class _BodyTextState extends State<_BodyText> {
  bool _expanded = false;

  // Unicode property classes для cyrillic / других non-ASCII displaynames
  // (типичный RU customer base: @александр, @дмитрий). ASCII-only regex
  // silently дроп-нул бы highlighting, server-side mention уже resolved.
  static final RegExp _mentionToken = RegExp(
    r'@[\p{L}\p{N}_.\-]+',
    unicode: true,
  );

  @override
  void didUpdateWidget(covariant _BodyText oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Сообщение отредактировали → не сохраняем `_expanded=true` от
    // предыдущего body (новое может быть короче или вообще другое).
    if (oldWidget.body != widget.body) {
      _expanded = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    // **issue #80**: блоки кода рисуем ОТДЕЛЬНЫМИ виджетами — только так у
    // них может быть горизонтальная прокрутка (в коде отступы значат
    // смысл, а перенос по ширине пузыря их ломал). Внутри текста это
    // невозможно: виджет там — `WidgetSpan`, а он ломает `TextPainter`,
    // которым пузырь мерит длинное сообщение для сворачивания.
    //
    // Сообщение БЕЗ ограждений идёт прежним путём, буква в букву: у 99%
    // сообщений кода нет, и платить за него перестройкой рендера незачем.
    final chunks = splitBodyIntoChunks(widget.body);
    if (chunks.any((c) => c is BodyCodeChunk)) {
      return _buildChunked(context, chunks);
    }
    final span = _buildSpan(context);
    // Короткие сообщения — render без layout-probe (дёшево по CPU).
    if (widget.body.length < _kBodyProbeMinChars) {
      return Text.rich(span);
    }
    if (_expanded) {
      return Text.rich(span);
    }
    final l = NsgL10n.of(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final tp = TextPainter(
          text: span,
          textDirection: TextDirection.ltr,
          maxLines: _kBodyMaxLinesCollapsed,
        )..layout(maxWidth: constraints.maxWidth);
        if (!tp.didExceedMaxLines) {
          return Text.rich(span);
        }
        // Overflow: render обрезанный + tappable «Показать полностью».
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text.rich(
              span,
              maxLines: _kBodyMaxLinesCollapsed,
              overflow: TextOverflow.fade,
            ),
            const SizedBox(height: 4),
            InkWell(
              onTap: () => setState(() => _expanded = true),
              borderRadius: BorderRadius.circular(4),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                child: Text(
                  l.messageShowMore,
                  style: TextStyle(
                    color: widget.mentionColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  /// Тело с блоками кода: колонка из кусков.
  ///
  /// Сворачивание считается ПО ТЕКСТОВЫМ кускам и по числу строк кода:
  /// мерить колонку целиком нечем (`TextPainter` знает только текст), а
  /// без ограничения длинный код растянул бы ленту на весь экран — ровно
  /// то, ради чего сворачивание и вводили.
  Widget _buildChunked(BuildContext context, List<BodyChunk> chunks) {
    final l = NsgL10n.of(context);
    final textLength = chunks.whereType<BodyTextChunk>().fold<int>(
      0,
      (sum, c) => sum + c.text.length,
    );
    final longCode = chunks.whereType<BodyCodeChunk>().any(
      (c) => c.code.split('\n').length > _kBodyMaxLinesCollapsed,
    );
    final collapsible =
        !_expanded && (longCode || textLength >= _kBodyProbeMinChars);

    final parts = <Widget>[];
    for (final chunk in chunks) {
      switch (chunk) {
        case BodyTextChunk(:final text):
          // Пустые куски между блоками не рисуем: они дали бы лишний
          // отступ там, где человек его не ставил.
          if (text.trim().isEmpty) continue;
          parts.add(
            Text.rich(
              _spanForText(context, text),
              maxLines: collapsible ? _kBodyMaxLinesCollapsed : null,
              overflow: collapsible ? TextOverflow.fade : TextOverflow.clip,
            ),
          );
        case BodyCodeChunk(:final code):
          parts.add(
            _CodeBlockView(
              code: code,
              textColor: widget.textColor,
              background: widget.highlightColor,
              maxLines: collapsible ? _kBodyMaxLinesCollapsed : null,
              onCopy: () => _copyCode(context, code),
            ),
          );
      }
    }
    if (collapsible) {
      parts.addAll([
        const SizedBox(height: 4),
        InkWell(
          onTap: () => setState(() => _expanded = true),
          borderRadius: BorderRadius.circular(4),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
            child: Text(
              l.messageShowMore,
              style: TextStyle(
                color: widget.mentionColor,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ]);
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < parts.length; i++) ...[
          if (i > 0) const SizedBox(height: 4),
          parts[i],
        ],
      ],
    );
  }

  /// Span для ОДНОГО текстового куска — та же сборка, что у целого тела
  /// (markdown + mentions), только вход другой.
  TextSpan _spanForText(BuildContext context, String text) =>
      _buildSpan(context, override: text);

  /// Собрать `TextSpan` с подсветкой mentions. Выделено отдельным
  /// методом потому что зовётся и из `Text.rich`, и из `TextPainter`
  /// при probe-е.
  ///
  /// **B19 markdown integration**: сначала прогоняем body через
  /// `parseMarkdownToSpans` (inline bold/italic/code/strike/link),
  /// затем рекурсивно проходим по результирующим leaf-spans и
  /// подсвечиваем mentions. Code-spans (моноширинные) НЕ парсятся
  /// на mentions — это даёт ожидаемое поведение «внутри `code`
  /// ничего не магическое».
  TextSpan _buildSpan(BuildContext context, {String? override}) {
    final base = TextStyle(color: widget.textColor);
    final mdSpans = parseMarkdownToSpans(
      override ?? widget.body,
      baseStyle: base,
      accentColor: widget.mentionColor,
      codeBackground: widget.highlightColor,
      // **issue #56**: тап по блоку кода копирует его — самое частое, что
      // с присланным кодом делают. Кнопки у блока нет намеренно (замер
      // текста в пузыре, см. `parseMarkdownToSpans`), поэтому подтверждаем
      // снекбаром: без отклика тап выглядел бы как «ничего не произошло».
      onCodeBlockTap: (code) => _copyCode(context, code),
    );

    final ids = widget.mentionedMessengerUserIds;
    final byId = widget.participantsByMessengerId;
    if (ids == null || ids.isEmpty || byId == null) {
      return TextSpan(children: mdSpans);
    }

    // Build resolved displayNames lowercase set.
    final allowed = <String>{};
    for (final id in ids) {
      final p = byId[id];
      if (p == null) continue;
      final dn = p.displayName;
      if (dn != null && dn.isNotEmpty) {
        allowed.add(dn.toLowerCase());
      }
      final localpart = _matrixLocalpart(p.matrixUserId);
      if (localpart != null) allowed.add(localpart.toLowerCase());
    }
    if (allowed.isEmpty) return TextSpan(children: mdSpans);

    // Акцент приходит уже подогнанным под ФОН ПУЗЫРЯ (см. `readableAccent`
    // в `MessageBubble.build`) — упоминание лежит прямо на нём, плашки под
    // ним нет. Раньше здесь мерили контраст от подложки КОДА: величина
    // мимо, и на своём пузыре упоминание сливалось с фоном.
    final mentionStyle = base.copyWith(
      color: widget.mentionColor,
      fontWeight: FontWeight.w600,
    );
    return TextSpan(
      children: _applyMentionsRecursive(
        mdSpans,
        allowed: allowed,
        mentionStyle: mentionStyle,
      ),
    );
  }

  /// Скопировать блок кода в буфер обмена + подтвердить снекбаром.
  void _copyCode(BuildContext context, String code) {
    if (code.isEmpty) return;
    final messenger = ScaffoldMessenger.maybeOf(context);
    final l = NsgL10n.of(context);
    unawaited(Clipboard.setData(ClipboardData(text: code)));
    messenger?.showSnackBar(
      SnackBar(
        content: Text(l.messageCopiedSnack),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  /// Walk-tree: для каждого leaf TextSpan с `.text` — split по
  /// `_mentionToken`, заменяем allowed-mentions на highlighted spans.
  /// Composite spans (с `children`) — рекурсия. Code/link/etc spans с
  /// fontFamily=monospace или TapGestureRecognizer мы НЕ трогаем
  /// (`code` — конвенция «raw text»; link — уже tappable, дополнительный
  /// highlight конфликтует).
  List<InlineSpan> _applyMentionsRecursive(
    List<InlineSpan> spans, {
    required Set<String> allowed,
    required TextStyle mentionStyle,
  }) {
    final result = <InlineSpan>[];
    for (final span in spans) {
      if (span is! TextSpan) {
        result.add(span);
        continue;
      }
      // Composite: рекурсия на children.
      if (span.children != null && span.children!.isNotEmpty) {
        result.add(
          TextSpan(
            style: span.style,
            children: _applyMentionsRecursive(
              span.children!,
              allowed: allowed,
              mentionStyle: mentionStyle,
            ),
          ),
        );
        continue;
      }
      // Skip code-spans (fontFamily = monospace).
      if (span.style?.fontFamily == 'monospace') {
        result.add(span);
        continue;
      }
      // Skip link-spans (имеют recognizer).
      if (span.recognizer != null) {
        result.add(span);
        continue;
      }
      final text = span.text;
      if (text == null || text.isEmpty) {
        result.add(span);
        continue;
      }
      result.addAll(
        _splitMentionsInText(text, span.style, allowed, mentionStyle),
      );
    }
    return result;
  }

  /// Split `text` по `_mentionToken`, эмитим plain/highlighted spans.
  List<InlineSpan> _splitMentionsInText(
    String text,
    TextStyle? baseStyle,
    Set<String> allowed,
    TextStyle mentionStyle,
  ) {
    final out = <InlineSpan>[];
    var cursor = 0;
    for (final match in _mentionToken.allMatches(text)) {
      if (match.start > cursor) {
        out.add(
          TextSpan(text: text.substring(cursor, match.start), style: baseStyle),
        );
      }
      final token = text.substring(match.start, match.end);
      final query = token.substring(1).toLowerCase();
      if (allowed.contains(query)) {
        out.add(TextSpan(text: token, style: mentionStyle));
      } else {
        out.add(TextSpan(text: token, style: baseStyle));
      }
      cursor = match.end;
    }
    if (cursor < text.length) {
      out.add(TextSpan(text: text.substring(cursor), style: baseStyle));
    }
    return out;
  }
}

/// **TASK58 (автопост статусов)**: рендер структурированной статус-карточки
/// (`msgType == 'nsg.status_card'`). Левая цветная рамка по [StatusCardLevel]
/// (info=primary, success=green, warn=orange, error=colorScheme.error);
/// заголовок bold в цвет level; текст; поля label/value; ссылка «Открыть».
///
/// Ссылка открывается через url_launcher (SDK уже зависит от него — см.
/// markdown-link tap). Если запуск не удался — тихий no-op (URL берётся из
/// внешнего процесса, не гарантированно валиден; краш недопустим).
/// **Карточка человека, которой поделились** (`nsg.contact_card`).
///
/// Смысл — снять боль «людей не найти, не зная email»: получателю
/// достаточно нажать «Добавить», ничего не переписывая с голоса.
///
/// Добавление — односторонний жест: я кладу человека в СВОИ контакты.
/// Ему это ничего не открывает и разрешения не спрашивает, поэтому
/// подтверждения здесь нет — оно бы только мешало.
class _SharedContactBubble extends StatefulWidget {
  const _SharedContactBubble({
    required this.contact,
    required this.textColor,
    required this.background,
  });

  final SharedContactData contact;
  final Color textColor;
  final Color background;

  @override
  State<_SharedContactBubble> createState() => _SharedContactBubbleState();
}

class _SharedContactBubbleState extends State<_SharedContactBubble> {
  bool _added = false;
  bool _busy = false;

  Future<void> _add() async {
    if (_busy || _added) return;
    setState(() => _busy = true);
    final l = NsgL10n.of(context);
    final messenger = ScaffoldMessenger.maybeOf(context);
    try {
      await MessengerRuntime.instance.contacts.addContact(
        widget.contact.messengerUserId,
      );
      if (!mounted) return;
      setState(() => _added = true);
      messenger?.showSnackBar(
        SnackBar(content: Text(l.contactAddedToContacts)),
      );
    } catch (_) {
      if (!mounted) return;
      // Отказ чаще всего означает «человека больше нет / он недоступен» —
      // общий текст, потому что различать причины здесь нечем.
      messenger?.showSnackBar(
        SnackBar(content: Text(l.supportTeamActionFailed)),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = NsgL10n.of(context);
    final theme = Theme.of(context);
    final name =
        widget.contact.displayName ?? '#${widget.contact.messengerUserId}';
    return Container(
      margin: const EdgeInsets.only(top: 2, bottom: 2),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: widget.background,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 18,
            child: const Icon(Icons.person_outline, size: 20),
          ),
          const SizedBox(width: 10),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l.sharedContactTitle,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: widget.textColor.withValues(alpha: 0.7),
                  ),
                ),
                Text(
                  name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: widget.textColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          if (_added)
            Text(
              l.sharedContactAlreadyKnown,
              style: theme.textTheme.labelSmall?.copyWith(
                color: widget.textColor.withValues(alpha: 0.7),
              ),
            )
          else
            TextButton(
              onPressed: _busy ? null : _add,
              child: Text(l.sharedContactAdd),
            ),
        ],
      ),
    );
  }
}

/// **Список людей** (`nsg.contact_list`) — «поделились меткой».
///
/// Каждого можно добавить по отдельности, а можно всех разом: список
/// присылают, когда вводят человека в проект, и добавлять по одному
/// десяток имён — это та же боль, только мельче.
class _SharedContactListBubble extends StatelessWidget {
  const _SharedContactListBubble({
    required this.list,
    required this.textColor,
    required this.background,
  });

  final SharedContactListData list;
  final Color textColor;
  final Color background;

  Future<void> _addAll(BuildContext context) async {
    final l = NsgL10n.of(context);
    final messenger = ScaffoldMessenger.maybeOf(context);
    var added = 0;
    for (final c in list.contacts) {
      try {
        await MessengerRuntime.instance.contacts.addContact(c.messengerUserId);
        added++;
      } catch (_) {
        // Один недоступный человек не должен отменять остальных: список
        // мог устареть с момента отправки.
        continue;
      }
    }
    messenger?.showSnackBar(
      SnackBar(
        content: Text(
          added > 0 ? l.contactAddedToContacts : l.supportTeamActionFailed,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = NsgL10n.of(context);
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.only(top: 2, bottom: 2),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            list.label == null
                ? l.sharedContactListTitle
                : '${l.sharedContactListTitle}: ${list.label}',
            style: theme.textTheme.labelMedium?.copyWith(
              color: textColor.withValues(alpha: 0.8),
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          for (final c in list.contacts)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: _SharedContactBubble(
                contact: c,
                textColor: textColor,
                background: Colors.transparent,
              ),
            ),
          if (list.contacts.length > 1)
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () => _addAll(context),
                child: Text(l.sharedContactListAddAll),
              ),
            ),
        ],
      ),
    );
  }
}

class _StatusCardBubble extends StatelessWidget {
  const _StatusCardBubble({required this.card, required this.baseTextColor});

  final StatusCardData card;
  final Color baseTextColor;

  Color _levelColor(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    switch (card.level) {
      case StatusCardLevel.info:
        return colors.primary;
      case StatusCardLevel.success:
        return const Color(0xFF2E7D32); // green 800
      case StatusCardLevel.warn:
        return const Color(0xFFE65100); // orange 900
      case StatusCardLevel.error:
        return colors.error;
    }
  }

  Future<void> _openLink(String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) return;
    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      // best-effort — внешний URL может быть невалиден/без хендлера.
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = NsgL10n.of(context);
    final accent = _levelColor(context);
    final labelColor = baseTextColor.withValues(alpha: 0.6);
    final link = card.link;

    return Container(
      margin: const EdgeInsets.only(bottom: 2),
      padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
      decoration: BoxDecoration(
        border: Border(left: BorderSide(color: accent, width: 3)),
        color: accent.withValues(alpha: 0.06),
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(6),
          bottomRight: Radius.circular(6),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (card.title != null && card.title!.isNotEmpty)
            Text(
              card.title!,
              style: TextStyle(
                color: accent,
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ),
          if (card.text != null && card.text!.isNotEmpty) ...[
            if (card.title != null && card.title!.isNotEmpty)
              const SizedBox(height: 4),
            Text(card.text!, style: TextStyle(color: baseTextColor)),
          ],
          if (card.fields.isNotEmpty) ...[
            const SizedBox(height: 6),
            for (final f in card.fields)
              Padding(
                padding: const EdgeInsets.only(bottom: 2),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${f.name}: ',
                      style: TextStyle(
                        color: labelColor,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        f.value,
                        style: TextStyle(color: baseTextColor, fontSize: 13),
                      ),
                    ),
                  ],
                ),
              ),
          ],
          if (link != null) ...[
            const SizedBox(height: 6),
            InkWell(
              onTap: () => _openLink(link.url),
              borderRadius: BorderRadius.circular(4),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.open_in_new, size: 15, color: accent),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(
                        link.label ?? l.statusCardOpenLink,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: accent,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// `@user:server` → `user`. Возвращает `null` если строка не
/// matrix-id-shaped (no leading `@` или нет `:`).
String? _matrixLocalpart(String matrixUserId) {
  if (!matrixUserId.startsWith('@')) return null;
  final colonIdx = matrixUserId.indexOf(':');
  if (colonIdx <= 1) return null;
  return matrixUserId.substring(1, colonIdx);
}
