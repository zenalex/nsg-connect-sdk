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

/// **futbolista-tasks#4924**: кто пишет в support-комнату — ответ
/// `resolveSupportSenderIdentity`. Идентификаторы события возвращаются
/// эхом, чтобы бот сверил их с событием, на которое отвечает, прежде чем
/// читать профиль во внешней системе.
abstract class SupportSenderIdentity implements _i1.SerializableModel {
  SupportSenderIdentity._({
    required this.roomId,
    required this.messageEventId,
    required this.senderMessengerUserId,
    required this.externalUserId,
  });

  factory SupportSenderIdentity({
    required int roomId,
    required String messageEventId,
    required int senderMessengerUserId,
    required String externalUserId,
  }) = _SupportSenderIdentityImpl;

  factory SupportSenderIdentity.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return SupportSenderIdentity(
      roomId: jsonSerialization['roomId'] as int,
      messageEventId: jsonSerialization['messageEventId'] as String,
      senderMessengerUserId: jsonSerialization['senderMessengerUserId'] as int,
      externalUserId: jsonSerialization['externalUserId'] as String,
    );
  }

  int roomId;

  String messageEventId;

  int senderMessengerUserId;

  /// Учётка заявителя в системе продукта (связь из IdentityMapping).
  String externalUserId;

  /// Returns a shallow copy of this [SupportSenderIdentity]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  SupportSenderIdentity copyWith({
    int? roomId,
    String? messageEventId,
    int? senderMessengerUserId,
    String? externalUserId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SupportSenderIdentity',
      'roomId': roomId,
      'messageEventId': messageEventId,
      'senderMessengerUserId': senderMessengerUserId,
      'externalUserId': externalUserId,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _SupportSenderIdentityImpl extends SupportSenderIdentity {
  _SupportSenderIdentityImpl({
    required int roomId,
    required String messageEventId,
    required int senderMessengerUserId,
    required String externalUserId,
  }) : super._(
         roomId: roomId,
         messageEventId: messageEventId,
         senderMessengerUserId: senderMessengerUserId,
         externalUserId: externalUserId,
       );

  /// Returns a shallow copy of this [SupportSenderIdentity]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  SupportSenderIdentity copyWith({
    int? roomId,
    String? messageEventId,
    int? senderMessengerUserId,
    String? externalUserId,
  }) {
    return SupportSenderIdentity(
      roomId: roomId ?? this.roomId,
      messageEventId: messageEventId ?? this.messageEventId,
      senderMessengerUserId:
          senderMessengerUserId ?? this.senderMessengerUserId,
      externalUserId: externalUserId ?? this.externalUserId,
    );
  }
}
