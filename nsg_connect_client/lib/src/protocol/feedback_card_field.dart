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

/// Строка карточки обращения «название — значение» (тип/ID объекта,
/// турнир, команда…). Рендерится как поле статус-карточки.
abstract class FeedbackCardField implements _i1.SerializableModel {
  FeedbackCardField._({
    required this.name,
    required this.value,
  });

  factory FeedbackCardField({
    required String name,
    required String value,
  }) = _FeedbackCardFieldImpl;

  factory FeedbackCardField.fromJson(Map<String, dynamic> jsonSerialization) {
    return FeedbackCardField(
      name: jsonSerialization['name'] as String,
      value: jsonSerialization['value'] as String,
    );
  }

  String name;

  String value;

  /// Returns a shallow copy of this [FeedbackCardField]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  FeedbackCardField copyWith({
    String? name,
    String? value,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FeedbackCardField',
      'name': name,
      'value': value,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _FeedbackCardFieldImpl extends FeedbackCardField {
  _FeedbackCardFieldImpl({
    required String name,
    required String value,
  }) : super._(
         name: name,
         value: value,
       );

  /// Returns a shallow copy of this [FeedbackCardField]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  FeedbackCardField copyWith({
    String? name,
    String? value,
  }) {
    return FeedbackCardField(
      name: name ?? this.name,
      value: value ?? this.value,
    );
  }
}
