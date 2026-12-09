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

/// 400: вход S2S-запроса managed-комнат не прошёл проверку (пустое поле,
/// превышение длины, неизвестный вид комнаты). `reason` — что не так.
abstract class ManagedRequestInvalidException
    implements _i1.SerializableException, _i1.SerializableModel {
  ManagedRequestInvalidException._({required this.reason});

  factory ManagedRequestInvalidException({required String reason}) =
      _ManagedRequestInvalidExceptionImpl;

  factory ManagedRequestInvalidException.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ManagedRequestInvalidException(
      reason: jsonSerialization['reason'] as String,
    );
  }

  String reason;

  /// Returns a shallow copy of this [ManagedRequestInvalidException]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ManagedRequestInvalidException copyWith({String? reason});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ManagedRequestInvalidException',
      'reason': reason,
    };
  }

  @override
  String toString() {
    return 'ManagedRequestInvalidException(reason: $reason)';
  }
}

class _ManagedRequestInvalidExceptionImpl
    extends ManagedRequestInvalidException {
  _ManagedRequestInvalidExceptionImpl({required String reason})
    : super._(reason: reason);

  /// Returns a shallow copy of this [ManagedRequestInvalidException]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ManagedRequestInvalidException copyWith({String? reason}) {
    return ManagedRequestInvalidException(reason: reason ?? this.reason);
  }
}
