/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:serverpod_client/serverpod_client.dart' as _i1;
import 'enums/room_type.dart' as _i2;
import 'enums/participant_kind.dart' as _i3;

/// Lightweight DTO для `listRooms` — оптимизирован под рендер списка
/// чатов в SDK без отдельного RPC за каждой комнатой. См. TASK13.
///
/// Не table — это transient DTO, собирается в RoomService из Room +
/// RoomMembership с join-ом.
abstract class RoomSummary implements _i1.SerializableModel {
  RoomSummary._({
    required this.id,
    this.name,
    this.avatarUrl,
    this.lastMessagePreview,
    this.lastMessageThreadRootEventId,
    this.lastMessageAt,
    required this.unreadCount,
    required this.archived,
    required this.muted,
    this.pinnedAt,
    this.productId,
    this.productEntityType,
    this.productEntityId,
    required this.roomType,
    this.directPeerMessengerUserId,
    this.directPeerKind,
    this.supportRequesterName,
    this.productKey,
    this.productName,
    this.supportTicketStage,
    this.supportAwaitingSince,
    this.dismissedUntilMessage,
    this.supportViewerIsRequester,
    this.autoCleanupTtlSeconds,
    this.supportOperatorRequestedAt,
    this.supportOperatorRequestReason,
    this.supportBotAttended,
    this.supportRequesterRole,
    this.supportRequesterNick,
    this.supportRequesterPhone,
    this.supportRequesterEmail,
    this.managedFeedbackId,
    this.managedThreadRootEventId,
  });

  factory RoomSummary({
    required int id,
    String? name,
    String? avatarUrl,
    String? lastMessagePreview,
    String? lastMessageThreadRootEventId,
    DateTime? lastMessageAt,
    required int unreadCount,
    required bool archived,
    required bool muted,
    DateTime? pinnedAt,
    int? productId,
    String? productEntityType,
    String? productEntityId,
    required _i2.RoomType roomType,
    int? directPeerMessengerUserId,
    _i3.ParticipantKind? directPeerKind,
    String? supportRequesterName,
    String? productKey,
    String? productName,
    String? supportTicketStage,
    DateTime? supportAwaitingSince,
    bool? dismissedUntilMessage,
    bool? supportViewerIsRequester,
    int? autoCleanupTtlSeconds,
    DateTime? supportOperatorRequestedAt,
    String? supportOperatorRequestReason,
    bool? supportBotAttended,
    String? supportRequesterRole,
    String? supportRequesterNick,
    String? supportRequesterPhone,
    String? supportRequesterEmail,
    String? managedFeedbackId,
    String? managedThreadRootEventId,
  }) = _RoomSummaryImpl;

  factory RoomSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomSummary(
      id: jsonSerialization['id'] as int,
      name: jsonSerialization['name'] as String?,
      avatarUrl: jsonSerialization['avatarUrl'] as String?,
      lastMessagePreview: jsonSerialization['lastMessagePreview'] as String?,
      lastMessageThreadRootEventId:
          jsonSerialization['lastMessageThreadRootEventId'] as String?,
      lastMessageAt: jsonSerialization['lastMessageAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastMessageAt'],
            ),
      unreadCount: jsonSerialization['unreadCount'] as int,
      archived: _i1.BoolJsonExtension.fromJson(jsonSerialization['archived']),
      muted: _i1.BoolJsonExtension.fromJson(jsonSerialization['muted']),
      pinnedAt: jsonSerialization['pinnedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['pinnedAt']),
      productId: jsonSerialization['productId'] as int?,
      productEntityType: jsonSerialization['productEntityType'] as String?,
      productEntityId: jsonSerialization['productEntityId'] as String?,
      roomType: _i2.RoomType.fromJson(
        (jsonSerialization['roomType'] as String),
      ),
      directPeerMessengerUserId:
          jsonSerialization['directPeerMessengerUserId'] as int?,
      directPeerKind: jsonSerialization['directPeerKind'] == null
          ? null
          : _i3.ParticipantKind.fromJson(
              (jsonSerialization['directPeerKind'] as String),
            ),
      supportRequesterName:
          jsonSerialization['supportRequesterName'] as String?,
      productKey: jsonSerialization['productKey'] as String?,
      productName: jsonSerialization['productName'] as String?,
      supportTicketStage: jsonSerialization['supportTicketStage'] as String?,
      supportAwaitingSince: jsonSerialization['supportAwaitingSince'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(
              jsonSerialization['supportAwaitingSince'],
            ),
      dismissedUntilMessage: jsonSerialization['dismissedUntilMessage'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(
              jsonSerialization['dismissedUntilMessage'],
            ),
      supportViewerIsRequester:
          jsonSerialization['supportViewerIsRequester'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(
              jsonSerialization['supportViewerIsRequester'],
            ),
      autoCleanupTtlSeconds: jsonSerialization['autoCleanupTtlSeconds'] as int?,
      supportOperatorRequestedAt:
          jsonSerialization['supportOperatorRequestedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(
              jsonSerialization['supportOperatorRequestedAt'],
            ),
      supportOperatorRequestReason:
          jsonSerialization['supportOperatorRequestReason'] as String?,
      supportBotAttended: jsonSerialization['supportBotAttended'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(
              jsonSerialization['supportBotAttended'],
            ),
      supportRequesterRole:
          jsonSerialization['supportRequesterRole'] as String?,
      supportRequesterNick:
          jsonSerialization['supportRequesterNick'] as String?,
      supportRequesterPhone:
          jsonSerialization['supportRequesterPhone'] as String?,
      supportRequesterEmail:
          jsonSerialization['supportRequesterEmail'] as String?,
      managedFeedbackId: jsonSerialization['managedFeedbackId'] as String?,
      managedThreadRootEventId:
          jsonSerialization['managedThreadRootEventId'] as String?,
    );
  }

  int id;

  /// Computed name: для direct — display peer-а; для group/product —
  /// Room.name; null если ничего не задано (SDK покажет fallback).
  String? name;

  /// Computed avatarUrl: для direct — peer.avatarUrl; для group —
  /// общая аватарка комнаты (TASK19 / null на MVP).
  String? avatarUrl;

  /// Превью последнего сообщения, обрезано до 120 символов
  /// в RoomLastMessageWatcher. Для не-text типов (m.image / m.file) —
  /// placeholder типа `📷 image` / `📎 filename`.
  String? lastMessagePreview;

  /// **issue #92**: корень треда, если превью выше — реплика ОБСУЖДЕНИЯ
  /// задачи, а не сообщение ленты. Не null → тап по строке списка чатов
  /// обязан открыть тред (комната ложится под ним, чтобы «назад» вело в
  /// переписку) — ровно тот же маршрут, что уже сделан для тапа по пушу.
  /// null → обычное сообщение ленты, открываем комнату как раньше.
  String? lastMessageThreadRootEventId;

  DateTime? lastMessageAt;

  /// Per-user unread (TASK18). На TASK13 MVP всегда 0 — поле в DTO
  /// есть для стабильности контракта.
  int unreadCount;

  /// Per-user архив (RoomMembership.archived).
  bool archived;

  /// Per-user mute (RoomMembership.mutedUntil > now).
  bool muted;

  /// **issue #253**: когда viewer закрепил чат; null — не закреплён.
  /// Закреплённые идут в начале списка в порядке закрепления.
  DateTime? pinnedAt;

  int? productId;

  /// Привязка к product entity ('team' / 'support_ticket' / etc).
  String? productEntityType;

  String? productEntityId;

  _i2.RoomType roomType;

  /// **TASK63**: id собеседника для direct-комнат (null для остальных
  /// типов). Клиенту нужен для входа в «профиль контакта» (alias /
  /// заметка / метки) прямо из списка чатов или шапки диалога.
  int? directPeerMessengerUserId;

  /// **TASK77 довесок A — бот-бейдж.** Тип peer-а в direct-комнате
  /// (`RoomMembership.participantKind`): по нему список чатов рисует плашку
  /// «Бот», не догружая участников комнаты. Анти-имперсонация: пользователь
  /// видит, что переписывается с программой, ещё до открытия чата.
  /// null — peer-человек, не-direct комната или старая запись без kind.
  _i3.ParticipantKind? directPeerKind;

  /// **TASK75 — support-инбокс.** Ниже поля значимы ТОЛЬКО для
  /// support-комнат (roomType == support); у прочих типов остаются
  /// null / default. Server резолвит их в `RoomService._toSummary`,
  /// чтобы оператор не парсил строку «Поддержка — <ФИО>».
  ///
  /// ФИО заявителя (создателя обращения — owner-membership.displayName).
  /// Primary-строка кастомного рендера support-строки. null, если owner
  /// не резолвится — клиент откатывается на `name`.
  String? supportRequesterName;

  /// `Product.externalKey` продукта комнаты (резолв productId→Product).
  /// Fallback-подпись проекта в support-строке.
  String? productKey;

  /// `Product.displayName` продукта комнаты. Вторичная (мелкая) подпись
  /// проекта в support-строке.
  String? productName;

  /// **TASK75** стадия тикета обращения (`TicketService.effectiveStage`):
  /// `new` / `in_progress` / `accepted` / `rejected`. По ней клиент красит
  /// цветовую метку строки support-инбокса — той же семантикой, что значок
  /// задачи в ленте (TASK83), чтобы один статус не был двух цветов.
  /// null — тикета у комнаты ещё нет (обращение открыто, но заявитель не
  /// написал ни одного сообщения: тикет создаётся лениво) либо комната
  /// не support.
  String? supportTicketStage;

  /// `Room.awaitingOperatorSince` — момент, с которого support-чат ждёт
  /// ответа человека-оператора (null = никто не ждёт / оператор ответил).
  /// Клиент рисует «светофор»-маркер по давности ожидания (SLA).
  DateTime? supportAwaitingSince;

  /// **TASK75** per-operator «закрыть до ответа»: viewer скрыл этот
  /// support-чат у себя до следующего сообщения заявителя
  /// (`RoomMembership.dismissedUntilMessage`). Клиент прячет dismissed
  /// из support-списка; авто-сброс на сервере при сообщении заявителя.
  /// Nullable (не required в конструкторе) — старый сервер/клиент-скью
  /// трактует null как false; сервер всегда проставляет реальное значение.
  bool? dismissedUntilMessage;

  /// **Системные папки продуктов**: смотрящий — ЗАЯВИТЕЛЬ этого обращения
  /// (`viewerMembership.role == 'owner'`), а не оператор поддержки.
  ///
  /// Клиенту это нужно для РАСКЛАДКИ, а не для отображения: собственное
  /// обращение лежит в корне списка и названо по продукту, а обращения, где
  /// смотрящий — оператор, собираются в системную папку продукта и названы
  /// по заявителям. Одним `supportRequesterName` эти два случая не
  /// различить: он заполнен с обеих сторон, а сравнивать его со своим
  /// именем — гадание (тёзки, alias, перевод профиля).
  ///
  /// Сервер и так вычисляет этот признак в `_toSummary` для
  /// perspective-именования — отдаём уже посчитанное, лишних запросов нет.
  ///
  /// Nullable из-за скью версий: старый сервер пришлёт null. Клиент
  /// трактует null как «не заявитель» — тогда обращение попадёт в папку
  /// продукта (косметически неверно для заявителя), тогда как обратный
  /// дефолт вывалил бы ВЕСЬ операторский инбокс в корень списка.
  /// Для не-support комнат всегда null.
  bool? supportViewerIsRequester;

  /// **TASK68**: TTL автоочистки в секундах (`Room.autoCleanupTtlSeconds`).
  /// null = выключено. В списке чатов SDK рисует по нему бейдж «⏱ неделя»
  /// на строках self-чатов, не дёргая getRoom за каждой комнатой.
  int? autoCleanupTtlSeconds;

  /// **Поддержка с ботом**: когда бот передал чат человеку (null — не
  /// передавал или бота в комнате нет), и с какой причиной.
  DateTime? supportOperatorRequestedAt;

  String? supportOperatorRequestReason;

  /// В комнате состоит бот: разговор по умолчанию ведёт он. null — не
  /// support-комната (или старый сервер).
  bool? supportBotAttended;

  /// Роль заявителя в продукте (`parent`/`coach`/`player`/`organizer`/…
  /// или свободная подпись) — из claim-а `role` при входе через продукт.
  String? supportRequesterRole;

  /// Контакты заявителя (claims `nick`/`phone`/`email` при входе в продукт):
  /// поиск и подсказка в инбоксе оператора. Только support-комнаты.
  String? supportRequesterNick;

  String? supportRequesterPhone;

  String? supportRequesterEmail;

  /// **#5567 — строка обращения организатора.** Только для комнат пары
  /// `managed:organizerSupport`; у остальных null. `feedbackId` ветки
  /// обращения (`managed_threads`), к которой относится последнее сообщение
  /// комнаты, иначе самой новой ветки. По нему продукт отмечает «Решено» и
  /// открывает исходное обращение; выводить его из названия или превью нельзя.
  /// null — веток ещё нет или старый сервер.
  String? managedFeedbackId;

  /// Корень той же ветки: строка открывает её тред, как у issue #92.
  String? managedThreadRootEventId;

  /// Returns a shallow copy of this [RoomSummary]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  RoomSummary copyWith({
    int? id,
    String? name,
    String? avatarUrl,
    String? lastMessagePreview,
    String? lastMessageThreadRootEventId,
    DateTime? lastMessageAt,
    int? unreadCount,
    bool? archived,
    bool? muted,
    DateTime? pinnedAt,
    int? productId,
    String? productEntityType,
    String? productEntityId,
    _i2.RoomType? roomType,
    int? directPeerMessengerUserId,
    _i3.ParticipantKind? directPeerKind,
    String? supportRequesterName,
    String? productKey,
    String? productName,
    String? supportTicketStage,
    DateTime? supportAwaitingSince,
    bool? dismissedUntilMessage,
    bool? supportViewerIsRequester,
    int? autoCleanupTtlSeconds,
    DateTime? supportOperatorRequestedAt,
    String? supportOperatorRequestReason,
    bool? supportBotAttended,
    String? supportRequesterRole,
    String? supportRequesterNick,
    String? supportRequesterPhone,
    String? supportRequesterEmail,
    String? managedFeedbackId,
    String? managedThreadRootEventId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomSummary',
      'id': id,
      if (name != null) 'name': name,
      if (avatarUrl != null) 'avatarUrl': avatarUrl,
      if (lastMessagePreview != null) 'lastMessagePreview': lastMessagePreview,
      if (lastMessageThreadRootEventId != null)
        'lastMessageThreadRootEventId': lastMessageThreadRootEventId,
      if (lastMessageAt != null) 'lastMessageAt': lastMessageAt?.toJson(),
      'unreadCount': unreadCount,
      'archived': archived,
      'muted': muted,
      if (pinnedAt != null) 'pinnedAt': pinnedAt?.toJson(),
      if (productId != null) 'productId': productId,
      if (productEntityType != null) 'productEntityType': productEntityType,
      if (productEntityId != null) 'productEntityId': productEntityId,
      'roomType': roomType.toJson(),
      if (directPeerMessengerUserId != null)
        'directPeerMessengerUserId': directPeerMessengerUserId,
      if (directPeerKind != null) 'directPeerKind': directPeerKind?.toJson(),
      if (supportRequesterName != null)
        'supportRequesterName': supportRequesterName,
      if (productKey != null) 'productKey': productKey,
      if (productName != null) 'productName': productName,
      if (supportTicketStage != null) 'supportTicketStage': supportTicketStage,
      if (supportAwaitingSince != null)
        'supportAwaitingSince': supportAwaitingSince?.toJson(),
      if (dismissedUntilMessage != null)
        'dismissedUntilMessage': dismissedUntilMessage,
      if (supportViewerIsRequester != null)
        'supportViewerIsRequester': supportViewerIsRequester,
      if (autoCleanupTtlSeconds != null)
        'autoCleanupTtlSeconds': autoCleanupTtlSeconds,
      if (supportOperatorRequestedAt != null)
        'supportOperatorRequestedAt': supportOperatorRequestedAt?.toJson(),
      if (supportOperatorRequestReason != null)
        'supportOperatorRequestReason': supportOperatorRequestReason,
      if (supportBotAttended != null) 'supportBotAttended': supportBotAttended,
      if (supportRequesterRole != null)
        'supportRequesterRole': supportRequesterRole,
      if (supportRequesterNick != null)
        'supportRequesterNick': supportRequesterNick,
      if (supportRequesterPhone != null)
        'supportRequesterPhone': supportRequesterPhone,
      if (supportRequesterEmail != null)
        'supportRequesterEmail': supportRequesterEmail,
      if (managedFeedbackId != null) 'managedFeedbackId': managedFeedbackId,
      if (managedThreadRootEventId != null)
        'managedThreadRootEventId': managedThreadRootEventId,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoomSummaryImpl extends RoomSummary {
  _RoomSummaryImpl({
    required int id,
    String? name,
    String? avatarUrl,
    String? lastMessagePreview,
    String? lastMessageThreadRootEventId,
    DateTime? lastMessageAt,
    required int unreadCount,
    required bool archived,
    required bool muted,
    DateTime? pinnedAt,
    int? productId,
    String? productEntityType,
    String? productEntityId,
    required _i2.RoomType roomType,
    int? directPeerMessengerUserId,
    _i3.ParticipantKind? directPeerKind,
    String? supportRequesterName,
    String? productKey,
    String? productName,
    String? supportTicketStage,
    DateTime? supportAwaitingSince,
    bool? dismissedUntilMessage,
    bool? supportViewerIsRequester,
    int? autoCleanupTtlSeconds,
    DateTime? supportOperatorRequestedAt,
    String? supportOperatorRequestReason,
    bool? supportBotAttended,
    String? supportRequesterRole,
    String? supportRequesterNick,
    String? supportRequesterPhone,
    String? supportRequesterEmail,
    String? managedFeedbackId,
    String? managedThreadRootEventId,
  }) : super._(
         id: id,
         name: name,
         avatarUrl: avatarUrl,
         lastMessagePreview: lastMessagePreview,
         lastMessageThreadRootEventId: lastMessageThreadRootEventId,
         lastMessageAt: lastMessageAt,
         unreadCount: unreadCount,
         archived: archived,
         muted: muted,
         pinnedAt: pinnedAt,
         productId: productId,
         productEntityType: productEntityType,
         productEntityId: productEntityId,
         roomType: roomType,
         directPeerMessengerUserId: directPeerMessengerUserId,
         directPeerKind: directPeerKind,
         supportRequesterName: supportRequesterName,
         productKey: productKey,
         productName: productName,
         supportTicketStage: supportTicketStage,
         supportAwaitingSince: supportAwaitingSince,
         dismissedUntilMessage: dismissedUntilMessage,
         supportViewerIsRequester: supportViewerIsRequester,
         autoCleanupTtlSeconds: autoCleanupTtlSeconds,
         supportOperatorRequestedAt: supportOperatorRequestedAt,
         supportOperatorRequestReason: supportOperatorRequestReason,
         supportBotAttended: supportBotAttended,
         supportRequesterRole: supportRequesterRole,
         supportRequesterNick: supportRequesterNick,
         supportRequesterPhone: supportRequesterPhone,
         supportRequesterEmail: supportRequesterEmail,
         managedFeedbackId: managedFeedbackId,
         managedThreadRootEventId: managedThreadRootEventId,
       );

  /// Returns a shallow copy of this [RoomSummary]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  RoomSummary copyWith({
    int? id,
    Object? name = _Undefined,
    Object? avatarUrl = _Undefined,
    Object? lastMessagePreview = _Undefined,
    Object? lastMessageThreadRootEventId = _Undefined,
    Object? lastMessageAt = _Undefined,
    int? unreadCount,
    bool? archived,
    bool? muted,
    Object? pinnedAt = _Undefined,
    Object? productId = _Undefined,
    Object? productEntityType = _Undefined,
    Object? productEntityId = _Undefined,
    _i2.RoomType? roomType,
    Object? directPeerMessengerUserId = _Undefined,
    Object? directPeerKind = _Undefined,
    Object? supportRequesterName = _Undefined,
    Object? productKey = _Undefined,
    Object? productName = _Undefined,
    Object? supportTicketStage = _Undefined,
    Object? supportAwaitingSince = _Undefined,
    Object? dismissedUntilMessage = _Undefined,
    Object? supportViewerIsRequester = _Undefined,
    Object? autoCleanupTtlSeconds = _Undefined,
    Object? supportOperatorRequestedAt = _Undefined,
    Object? supportOperatorRequestReason = _Undefined,
    Object? supportBotAttended = _Undefined,
    Object? supportRequesterRole = _Undefined,
    Object? supportRequesterNick = _Undefined,
    Object? supportRequesterPhone = _Undefined,
    Object? supportRequesterEmail = _Undefined,
    Object? managedFeedbackId = _Undefined,
    Object? managedThreadRootEventId = _Undefined,
  }) {
    return RoomSummary(
      id: id ?? this.id,
      name: name is String? ? name : this.name,
      avatarUrl: avatarUrl is String? ? avatarUrl : this.avatarUrl,
      lastMessagePreview: lastMessagePreview is String?
          ? lastMessagePreview
          : this.lastMessagePreview,
      lastMessageThreadRootEventId: lastMessageThreadRootEventId is String?
          ? lastMessageThreadRootEventId
          : this.lastMessageThreadRootEventId,
      lastMessageAt: lastMessageAt is DateTime?
          ? lastMessageAt
          : this.lastMessageAt,
      unreadCount: unreadCount ?? this.unreadCount,
      archived: archived ?? this.archived,
      muted: muted ?? this.muted,
      pinnedAt: pinnedAt is DateTime? ? pinnedAt : this.pinnedAt,
      productId: productId is int? ? productId : this.productId,
      productEntityType: productEntityType is String?
          ? productEntityType
          : this.productEntityType,
      productEntityId: productEntityId is String?
          ? productEntityId
          : this.productEntityId,
      roomType: roomType ?? this.roomType,
      directPeerMessengerUserId: directPeerMessengerUserId is int?
          ? directPeerMessengerUserId
          : this.directPeerMessengerUserId,
      directPeerKind: directPeerKind is _i3.ParticipantKind?
          ? directPeerKind
          : this.directPeerKind,
      supportRequesterName: supportRequesterName is String?
          ? supportRequesterName
          : this.supportRequesterName,
      productKey: productKey is String? ? productKey : this.productKey,
      productName: productName is String? ? productName : this.productName,
      supportTicketStage: supportTicketStage is String?
          ? supportTicketStage
          : this.supportTicketStage,
      supportAwaitingSince: supportAwaitingSince is DateTime?
          ? supportAwaitingSince
          : this.supportAwaitingSince,
      dismissedUntilMessage: dismissedUntilMessage is bool?
          ? dismissedUntilMessage
          : this.dismissedUntilMessage,
      supportViewerIsRequester: supportViewerIsRequester is bool?
          ? supportViewerIsRequester
          : this.supportViewerIsRequester,
      autoCleanupTtlSeconds: autoCleanupTtlSeconds is int?
          ? autoCleanupTtlSeconds
          : this.autoCleanupTtlSeconds,
      supportOperatorRequestedAt: supportOperatorRequestedAt is DateTime?
          ? supportOperatorRequestedAt
          : this.supportOperatorRequestedAt,
      supportOperatorRequestReason: supportOperatorRequestReason is String?
          ? supportOperatorRequestReason
          : this.supportOperatorRequestReason,
      supportBotAttended: supportBotAttended is bool?
          ? supportBotAttended
          : this.supportBotAttended,
      supportRequesterRole: supportRequesterRole is String?
          ? supportRequesterRole
          : this.supportRequesterRole,
      supportRequesterNick: supportRequesterNick is String?
          ? supportRequesterNick
          : this.supportRequesterNick,
      supportRequesterPhone: supportRequesterPhone is String?
          ? supportRequesterPhone
          : this.supportRequesterPhone,
      supportRequesterEmail: supportRequesterEmail is String?
          ? supportRequesterEmail
          : this.supportRequesterEmail,
      managedFeedbackId: managedFeedbackId is String?
          ? managedFeedbackId
          : this.managedFeedbackId,
      managedThreadRootEventId: managedThreadRootEventId is String?
          ? managedThreadRootEventId
          : this.managedThreadRootEventId,
    );
  }
}
