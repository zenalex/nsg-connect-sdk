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

/// Ответ appendFeedbackStatusEvent: `ready` + eventId либо `pending`.
abstract class FeedbackStatusEventResult implements _i1.SerializableModel {
  FeedbackStatusEventResult._({
    required this.state,
    this.eventId,
    this.retryAfterSeconds,
  });

  factory FeedbackStatusEventResult({
    required String state,
    String? eventId,
    int? retryAfterSeconds,
  }) = _FeedbackStatusEventResultImpl;

  factory FeedbackStatusEventResult.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return FeedbackStatusEventResult(
      state: jsonSerialization['state'] as String,
      eventId: jsonSerialization['eventId'] as String?,
      retryAfterSeconds: jsonSerialization['retryAfterSeconds'] as int?,
    );
  }

  String state;

  String? eventId;

  int? retryAfterSeconds;

  /// Returns a shallow copy of this [FeedbackStatusEventResult]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  FeedbackStatusEventResult copyWith({
    String? state,
    String? eventId,
    int? retryAfterSeconds,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FeedbackStatusEventResult',
      'state': state,
      if (eventId != null) 'eventId': eventId,
      if (retryAfterSeconds != null) 'retryAfterSeconds': retryAfterSeconds,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FeedbackStatusEventResultImpl extends FeedbackStatusEventResult {
  _FeedbackStatusEventResultImpl({
    required String state,
    String? eventId,
    int? retryAfterSeconds,
  }) : super._(
         state: state,
         eventId: eventId,
         retryAfterSeconds: retryAfterSeconds,
       );

  /// Returns a shallow copy of this [FeedbackStatusEventResult]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  FeedbackStatusEventResult copyWith({
    String? state,
    Object? eventId = _Undefined,
    Object? retryAfterSeconds = _Undefined,
  }) {
    return FeedbackStatusEventResult(
      state: state ?? this.state,
      eventId: eventId is String? ? eventId : this.eventId,
      retryAfterSeconds: retryAfterSeconds is int?
          ? retryAfterSeconds
          : this.retryAfterSeconds,
    );
  }
}
