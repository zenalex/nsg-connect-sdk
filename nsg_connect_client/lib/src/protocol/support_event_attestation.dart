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

/// Minimal product-server proof that a support event came from its requester.
abstract class SupportEventAttestation implements _i1.SerializableModel {
  SupportEventAttestation._({
    required this.roomId,
    required this.messageEventId,
    required this.productExternalKey,
    required this.externalUserId,
  });

  factory SupportEventAttestation({
    required int roomId,
    required String messageEventId,
    required String productExternalKey,
    required String externalUserId,
  }) = _SupportEventAttestationImpl;

  factory SupportEventAttestation.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return SupportEventAttestation(
      roomId: jsonSerialization['roomId'] as int,
      messageEventId: jsonSerialization['messageEventId'] as String,
      productExternalKey: jsonSerialization['productExternalKey'] as String,
      externalUserId: jsonSerialization['externalUserId'] as String,
    );
  }

  int roomId;

  String messageEventId;

  String productExternalKey;

  String externalUserId;

  /// Returns a shallow copy of this [SupportEventAttestation]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  SupportEventAttestation copyWith({
    int? roomId,
    String? messageEventId,
    String? productExternalKey,
    String? externalUserId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SupportEventAttestation',
      'roomId': roomId,
      'messageEventId': messageEventId,
      'productExternalKey': productExternalKey,
      'externalUserId': externalUserId,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _SupportEventAttestationImpl extends SupportEventAttestation {
  _SupportEventAttestationImpl({
    required int roomId,
    required String messageEventId,
    required String productExternalKey,
    required String externalUserId,
  }) : super._(
         roomId: roomId,
         messageEventId: messageEventId,
         productExternalKey: productExternalKey,
         externalUserId: externalUserId,
       );

  /// Returns a shallow copy of this [SupportEventAttestation]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  SupportEventAttestation copyWith({
    int? roomId,
    String? messageEventId,
    String? productExternalKey,
    String? externalUserId,
  }) {
    return SupportEventAttestation(
      roomId: roomId ?? this.roomId,
      messageEventId: messageEventId ?? this.messageEventId,
      productExternalKey: productExternalKey ?? this.productExternalKey,
      externalUserId: externalUserId ?? this.externalUserId,
    );
  }
}
