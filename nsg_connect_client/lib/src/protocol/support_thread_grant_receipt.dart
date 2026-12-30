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

/// **#5567**: ответ S2S `managedRoom.grantSupportThread`. `outcome` —
/// granted | replayed (повтор того же запроса, дубля нет).
abstract class SupportThreadGrantReceipt implements _i1.SerializableModel {
  SupportThreadGrantReceipt._({
    required this.grantId,
    required this.outcome,
    required this.roomId,
    required this.threadRootEventId,
  });

  factory SupportThreadGrantReceipt({
    required int grantId,
    required String outcome,
    required int roomId,
    required String threadRootEventId,
  }) = _SupportThreadGrantReceiptImpl;

  factory SupportThreadGrantReceipt.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return SupportThreadGrantReceipt(
      grantId: jsonSerialization['grantId'] as int,
      outcome: jsonSerialization['outcome'] as String,
      roomId: jsonSerialization['roomId'] as int,
      threadRootEventId: jsonSerialization['threadRootEventId'] as String,
    );
  }

  int grantId;

  String outcome;

  int roomId;

  String threadRootEventId;

  /// Returns a shallow copy of this [SupportThreadGrantReceipt]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  SupportThreadGrantReceipt copyWith({
    int? grantId,
    String? outcome,
    int? roomId,
    String? threadRootEventId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SupportThreadGrantReceipt',
      'grantId': grantId,
      'outcome': outcome,
      'roomId': roomId,
      'threadRootEventId': threadRootEventId,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _SupportThreadGrantReceiptImpl extends SupportThreadGrantReceipt {
  _SupportThreadGrantReceiptImpl({
    required int grantId,
    required String outcome,
    required int roomId,
    required String threadRootEventId,
  }) : super._(
         grantId: grantId,
         outcome: outcome,
         roomId: roomId,
         threadRootEventId: threadRootEventId,
       );

  /// Returns a shallow copy of this [SupportThreadGrantReceipt]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  SupportThreadGrantReceipt copyWith({
    int? grantId,
    String? outcome,
    int? roomId,
    String? threadRootEventId,
  }) {
    return SupportThreadGrantReceipt(
      grantId: grantId ?? this.grantId,
      outcome: outcome ?? this.outcome,
      roomId: roomId ?? this.roomId,
      threadRootEventId: threadRootEventId ?? this.threadRootEventId,
    );
  }
}
