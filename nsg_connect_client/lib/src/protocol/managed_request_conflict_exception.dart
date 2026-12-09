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

/// 409: ключ идемпотентности (или feedbackId/transitionId) уже использован с
/// ДРУГИМ содержимым. `reason` — машинный код: idempotency_mismatch |
/// feedback_exists.
abstract class ManagedRequestConflictException
    implements _i1.SerializableException, _i1.SerializableModel {
  ManagedRequestConflictException._({required this.reason});

  factory ManagedRequestConflictException({required String reason}) =
      _ManagedRequestConflictExceptionImpl;

  factory ManagedRequestConflictException.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ManagedRequestConflictException(
      reason: jsonSerialization['reason'] as String,
    );
  }

  String reason;

  /// Returns a shallow copy of this [ManagedRequestConflictException]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ManagedRequestConflictException copyWith({String? reason});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ManagedRequestConflictException',
      'reason': reason,
    };
  }

  @override
  String toString() {
    return 'ManagedRequestConflictException(reason: $reason)';
  }
}

class _ManagedRequestConflictExceptionImpl
    extends ManagedRequestConflictException {
  _ManagedRequestConflictExceptionImpl({required String reason})
    : super._(reason: reason);

  /// Returns a shallow copy of this [ManagedRequestConflictException]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ManagedRequestConflictException copyWith({String? reason}) {
    return ManagedRequestConflictException(reason: reason ?? this.reason);
  }
}
