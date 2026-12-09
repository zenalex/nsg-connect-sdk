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

/// **TASK102 этап 1б**: одноразовый код связки учётки продукта (например,
/// пользователя TaskTuner) с email-учёткой Chatista того же tenant-а.
///
/// Выдаёт продукт-сервер S2S по serviceSecret
/// (ConnectIdentityLinkEndpoint.issueLinkCode), гасит только вошедший по
/// почте пользователь tenant-а (redeemLinkCode). Автоматической связки
/// по почте нет: иначе сервер продукта мог бы войти за любого.
///
/// Код в БД НЕ хранится — только sha256-hex ([codeHash]), как у
/// ConnectIssuedToken. tenantId/productId — plain int (та же конвенция).
abstract class ConnectIdentityLinkCode implements _i1.SerializableModel {
  ConnectIdentityLinkCode._({
    this.id,
    required this.tenantId,
    required this.productId,
    required this.productExternalKey,
    required this.externalUserId,
    required this.displayName,
    required this.codeHash,
    required this.expiresAt,
    this.usedAt,
    this.usedByMessengerUserId,
    required this.createdAt,
  });

  factory ConnectIdentityLinkCode({
    int? id,
    required int tenantId,
    required int productId,
    required String productExternalKey,
    required String externalUserId,
    required String displayName,
    required String codeHash,
    required DateTime expiresAt,
    DateTime? usedAt,
    int? usedByMessengerUserId,
    required DateTime createdAt,
  }) = _ConnectIdentityLinkCodeImpl;

  factory ConnectIdentityLinkCode.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ConnectIdentityLinkCode(
      id: jsonSerialization['id'] as int?,
      tenantId: jsonSerialization['tenantId'] as int,
      productId: jsonSerialization['productId'] as int,
      productExternalKey: jsonSerialization['productExternalKey'] as String,
      externalUserId: jsonSerialization['externalUserId'] as String,
      displayName: jsonSerialization['displayName'] as String,
      codeHash: jsonSerialization['codeHash'] as String,
      expiresAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      usedAt: jsonSerialization['usedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['usedAt']),
      usedByMessengerUserId: jsonSerialization['usedByMessengerUserId'] as int?,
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

  /// Денормализованный Product.externalKey — namespace личности продукта
  /// (identityProvider customer, identityProviderKey = этот ключ).
  String productExternalKey;

  /// id пользователя в продукте (для TaskTuner — guid учётки входа).
  String externalUserId;

  /// Имя пользователя в продукте на момент выдачи — для вопроса
  /// «Связать учётку TaskTuner <имя>?». Пустая строка — имени нет.
  String displayName;

  String codeHash;

  /// createdAt + ConnectIdentityLinkService.codeTtl (10 минут).
  DateTime expiresAt;

  /// Момент погашения; гасится атомарным updateWhere usedAt = null.
  DateTime? usedAt;

  /// Кто погасил (email-учётка Chatista). Plain int — журнал, не связь.
  int? usedByMessengerUserId;

  DateTime createdAt;

  /// Returns a shallow copy of this [ConnectIdentityLinkCode]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ConnectIdentityLinkCode copyWith({
    int? id,
    int? tenantId,
    int? productId,
    String? productExternalKey,
    String? externalUserId,
    String? displayName,
    String? codeHash,
    DateTime? expiresAt,
    DateTime? usedAt,
    int? usedByMessengerUserId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ConnectIdentityLinkCode',
      if (id != null) 'id': id,
      'tenantId': tenantId,
      'productId': productId,
      'productExternalKey': productExternalKey,
      'externalUserId': externalUserId,
      'displayName': displayName,
      'codeHash': codeHash,
      'expiresAt': expiresAt.toJson(),
      if (usedAt != null) 'usedAt': usedAt?.toJson(),
      if (usedByMessengerUserId != null)
        'usedByMessengerUserId': usedByMessengerUserId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ConnectIdentityLinkCodeImpl extends ConnectIdentityLinkCode {
  _ConnectIdentityLinkCodeImpl({
    int? id,
    required int tenantId,
    required int productId,
    required String productExternalKey,
    required String externalUserId,
    required String displayName,
    required String codeHash,
    required DateTime expiresAt,
    DateTime? usedAt,
    int? usedByMessengerUserId,
    required DateTime createdAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         productId: productId,
         productExternalKey: productExternalKey,
         externalUserId: externalUserId,
         displayName: displayName,
         codeHash: codeHash,
         expiresAt: expiresAt,
         usedAt: usedAt,
         usedByMessengerUserId: usedByMessengerUserId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ConnectIdentityLinkCode]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ConnectIdentityLinkCode copyWith({
    Object? id = _Undefined,
    int? tenantId,
    int? productId,
    String? productExternalKey,
    String? externalUserId,
    String? displayName,
    String? codeHash,
    DateTime? expiresAt,
    Object? usedAt = _Undefined,
    Object? usedByMessengerUserId = _Undefined,
    DateTime? createdAt,
  }) {
    return ConnectIdentityLinkCode(
      id: id is int? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      productId: productId ?? this.productId,
      productExternalKey: productExternalKey ?? this.productExternalKey,
      externalUserId: externalUserId ?? this.externalUserId,
      displayName: displayName ?? this.displayName,
      codeHash: codeHash ?? this.codeHash,
      expiresAt: expiresAt ?? this.expiresAt,
      usedAt: usedAt is DateTime? ? usedAt : this.usedAt,
      usedByMessengerUserId: usedByMessengerUserId is int?
          ? usedByMessengerUserId
          : this.usedByMessengerUserId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
