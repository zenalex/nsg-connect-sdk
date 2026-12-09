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

/// **TASK102 этап 1б**: журнал операций связки учёток продукта с
/// учётками Chatista. Только INSERT. Секретов и кодов не хранит.
///
/// action:
///   'code_issued'     — продукт-сервер выдал код связки;
///   'linked'          — пользователь подтвердил, личность продукта
///                       теперь указывает на его учётку;
///   'link_denied'     — погашение отклонено (причина в details);
///   'unlinked'        — пользователь отвязал учётку продукта.
abstract class ConnectIdentityLinkAuditEvent implements _i1.SerializableModel {
  ConnectIdentityLinkAuditEvent._({
    this.id,
    required this.tenantId,
    required this.productId,
    required this.externalUserId,
    required this.action,
    this.actorMessengerUserId,
    this.previousMessengerUserId,
    this.details,
    required this.createdAt,
  });

  factory ConnectIdentityLinkAuditEvent({
    int? id,
    required int tenantId,
    required int productId,
    required String externalUserId,
    required String action,
    int? actorMessengerUserId,
    int? previousMessengerUserId,
    String? details,
    required DateTime createdAt,
  }) = _ConnectIdentityLinkAuditEventImpl;

  factory ConnectIdentityLinkAuditEvent.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ConnectIdentityLinkAuditEvent(
      id: jsonSerialization['id'] as int?,
      tenantId: jsonSerialization['tenantId'] as int,
      productId: jsonSerialization['productId'] as int,
      externalUserId: jsonSerialization['externalUserId'] as String,
      action: jsonSerialization['action'] as String,
      actorMessengerUserId: jsonSerialization['actorMessengerUserId'] as int?,
      previousMessengerUserId:
          jsonSerialization['previousMessengerUserId'] as int?,
      details: jsonSerialization['details'] as String?,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int tenantId;

  int productId;

  String externalUserId;

  String action;

  /// Учётка Chatista, совершившая действие (null — S2S-выдача).
  int? actorMessengerUserId;

  /// Прежний владелец личности продукта (авто-личность) при 'linked'.
  int? previousMessengerUserId;

  /// Свободная заметка без секретов (причина отказа и т. п.).
  String? details;

  DateTime createdAt;

  /// Returns a shallow copy of this [ConnectIdentityLinkAuditEvent]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ConnectIdentityLinkAuditEvent copyWith({
    int? id,
    int? tenantId,
    int? productId,
    String? externalUserId,
    String? action,
    int? actorMessengerUserId,
    int? previousMessengerUserId,
    String? details,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ConnectIdentityLinkAuditEvent',
      if (id != null) 'id': id,
      'tenantId': tenantId,
      'productId': productId,
      'externalUserId': externalUserId,
      'action': action,
      if (actorMessengerUserId != null)
        'actorMessengerUserId': actorMessengerUserId,
      if (previousMessengerUserId != null)
        'previousMessengerUserId': previousMessengerUserId,
      if (details != null) 'details': details,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ConnectIdentityLinkAuditEventImpl extends ConnectIdentityLinkAuditEvent {
  _ConnectIdentityLinkAuditEventImpl({
    int? id,
    required int tenantId,
    required int productId,
    required String externalUserId,
    required String action,
    int? actorMessengerUserId,
    int? previousMessengerUserId,
    String? details,
    required DateTime createdAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         productId: productId,
         externalUserId: externalUserId,
         action: action,
         actorMessengerUserId: actorMessengerUserId,
         previousMessengerUserId: previousMessengerUserId,
         details: details,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ConnectIdentityLinkAuditEvent]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ConnectIdentityLinkAuditEvent copyWith({
    Object? id = _Undefined,
    int? tenantId,
    int? productId,
    String? externalUserId,
    String? action,
    Object? actorMessengerUserId = _Undefined,
    Object? previousMessengerUserId = _Undefined,
    Object? details = _Undefined,
    DateTime? createdAt,
  }) {
    return ConnectIdentityLinkAuditEvent(
      id: id is int? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      productId: productId ?? this.productId,
      externalUserId: externalUserId ?? this.externalUserId,
      action: action ?? this.action,
      actorMessengerUserId: actorMessengerUserId is int?
          ? actorMessengerUserId
          : this.actorMessengerUserId,
      previousMessengerUserId: previousMessengerUserId is int?
          ? previousMessengerUserId
          : this.previousMessengerUserId,
      details: details is String? ? details : this.details,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
