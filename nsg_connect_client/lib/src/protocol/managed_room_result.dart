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

/// roomId is withheld until the accepted desired ACL is fully applied.
abstract class ManagedRoomResult implements _i1.SerializableModel {
  ManagedRoomResult._({
    required this.state,
    required this.sourceRevision,
    this.roomId,
    this.retryAfterSeconds,
  });

  factory ManagedRoomResult({
    required String state,
    required int sourceRevision,
    int? roomId,
    int? retryAfterSeconds,
  }) = _ManagedRoomResultImpl;

  factory ManagedRoomResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return ManagedRoomResult(
      state: jsonSerialization['state'] as String,
      sourceRevision: jsonSerialization['sourceRevision'] as int,
      roomId: jsonSerialization['roomId'] as int?,
      retryAfterSeconds: jsonSerialization['retryAfterSeconds'] as int?,
    );
  }

  String state;

  int sourceRevision;

  int? roomId;

  int? retryAfterSeconds;

  /// Returns a shallow copy of this [ManagedRoomResult]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ManagedRoomResult copyWith({
    String? state,
    int? sourceRevision,
    int? roomId,
    int? retryAfterSeconds,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ManagedRoomResult',
      'state': state,
      'sourceRevision': sourceRevision,
      if (roomId != null) 'roomId': roomId,
      if (retryAfterSeconds != null) 'retryAfterSeconds': retryAfterSeconds,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ManagedRoomResultImpl extends ManagedRoomResult {
  _ManagedRoomResultImpl({
    required String state,
    required int sourceRevision,
    int? roomId,
    int? retryAfterSeconds,
  }) : super._(
         state: state,
         sourceRevision: sourceRevision,
         roomId: roomId,
         retryAfterSeconds: retryAfterSeconds,
       );

  /// Returns a shallow copy of this [ManagedRoomResult]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ManagedRoomResult copyWith({
    String? state,
    int? sourceRevision,
    Object? roomId = _Undefined,
    Object? retryAfterSeconds = _Undefined,
  }) {
    return ManagedRoomResult(
      state: state ?? this.state,
      sourceRevision: sourceRevision ?? this.sourceRevision,
      roomId: roomId is int? ? roomId : this.roomId,
      retryAfterSeconds: retryAfterSeconds is int?
          ? retryAfterSeconds
          : this.retryAfterSeconds,
    );
  }
}
