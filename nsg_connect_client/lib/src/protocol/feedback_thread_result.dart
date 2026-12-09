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

/// Ответ ensureFeedbackThread. `ready` — ветка создана (оба ID заполнены);
/// `pending` — комната ещё не готова или отправка не подтверждена, повторить
/// тот же запрос через retryAfterSeconds.
abstract class FeedbackThreadResult implements _i1.SerializableModel {
  FeedbackThreadResult._({
    required this.state,
    this.roomId,
    this.threadRootEventId,
    this.retryAfterSeconds,
  });

  factory FeedbackThreadResult({
    required String state,
    int? roomId,
    String? threadRootEventId,
    int? retryAfterSeconds,
  }) = _FeedbackThreadResultImpl;

  factory FeedbackThreadResult.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return FeedbackThreadResult(
      state: jsonSerialization['state'] as String,
      roomId: jsonSerialization['roomId'] as int?,
      threadRootEventId: jsonSerialization['threadRootEventId'] as String?,
      retryAfterSeconds: jsonSerialization['retryAfterSeconds'] as int?,
    );
  }

  String state;

  int? roomId;

  String? threadRootEventId;

  int? retryAfterSeconds;

  /// Returns a shallow copy of this [FeedbackThreadResult]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  FeedbackThreadResult copyWith({
    String? state,
    int? roomId,
    String? threadRootEventId,
    int? retryAfterSeconds,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FeedbackThreadResult',
      'state': state,
      if (roomId != null) 'roomId': roomId,
      if (threadRootEventId != null) 'threadRootEventId': threadRootEventId,
      if (retryAfterSeconds != null) 'retryAfterSeconds': retryAfterSeconds,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FeedbackThreadResultImpl extends FeedbackThreadResult {
  _FeedbackThreadResultImpl({
    required String state,
    int? roomId,
    String? threadRootEventId,
    int? retryAfterSeconds,
  }) : super._(
         state: state,
         roomId: roomId,
         threadRootEventId: threadRootEventId,
         retryAfterSeconds: retryAfterSeconds,
       );

  /// Returns a shallow copy of this [FeedbackThreadResult]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  FeedbackThreadResult copyWith({
    String? state,
    Object? roomId = _Undefined,
    Object? threadRootEventId = _Undefined,
    Object? retryAfterSeconds = _Undefined,
  }) {
    return FeedbackThreadResult(
      state: state ?? this.state,
      roomId: roomId is int? ? roomId : this.roomId,
      threadRootEventId: threadRootEventId is String?
          ? threadRootEventId
          : this.threadRootEventId,
      retryAfterSeconds: retryAfterSeconds is int?
          ? retryAfterSeconds
          : this.retryAfterSeconds,
    );
  }
}
