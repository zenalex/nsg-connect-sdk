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

abstract class CrmInputInvalid
    implements _i1.SerializableException, _i1.SerializableModel {
  CrmInputInvalid._({
    required this.field,
    this.maxLength,
    this.reason,
  });

  factory CrmInputInvalid({
    required String field,
    int? maxLength,
    String? reason,
  }) = _CrmInputInvalidImpl;

  factory CrmInputInvalid.fromJson(Map<String, dynamic> jsonSerialization) {
    return CrmInputInvalid(
      field: jsonSerialization['field'] as String,
      maxLength: jsonSerialization['maxLength'] as int?,
      reason: jsonSerialization['reason'] as String?,
    );
  }

  String field;

  /// Для ошибок длины — предел; для прочих проверок не задаётся.
  int? maxLength;

  /// Issue #228: человекочитаемая причина отказа (допустимые значения и т.п.).
  /// Агент пересказывает её человеку вместо «CRM недоступна».
  String? reason;

  /// Returns a shallow copy of this [CrmInputInvalid]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  CrmInputInvalid copyWith({
    String? field,
    int? maxLength,
    String? reason,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CrmInputInvalid',
      'field': field,
      if (maxLength != null) 'maxLength': maxLength,
      if (reason != null) 'reason': reason,
    };
  }

  @override
  String toString() {
    return 'CrmInputInvalid(field: $field, maxLength: $maxLength, reason: $reason)';
  }
}

class _Undefined {}

class _CrmInputInvalidImpl extends CrmInputInvalid {
  _CrmInputInvalidImpl({
    required String field,
    int? maxLength,
    String? reason,
  }) : super._(
         field: field,
         maxLength: maxLength,
         reason: reason,
       );

  /// Returns a shallow copy of this [CrmInputInvalid]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  CrmInputInvalid copyWith({
    String? field,
    Object? maxLength = _Undefined,
    Object? reason = _Undefined,
  }) {
    return CrmInputInvalid(
      field: field ?? this.field,
      maxLength: maxLength is int? ? maxLength : this.maxLength,
      reason: reason is String? ? reason : this.reason,
    );
  }
}
