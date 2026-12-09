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

/// Состояние связки личности продукта с учёткой Chatista
/// (ConnectIdentityLinkEndpoint.linkStatus, S2S). Без PII учётки Chatista.
abstract class IdentityLinkStatus implements _i1.SerializableModel {
  IdentityLinkStatus._({required this.linked});

  factory IdentityLinkStatus({required bool linked}) = _IdentityLinkStatusImpl;

  factory IdentityLinkStatus.fromJson(Map<String, dynamic> jsonSerialization) {
    return IdentityLinkStatus(
      linked: _i1.BoolJsonExtension.fromJson(jsonSerialization['linked']),
    );
  }

  bool linked;

  /// Returns a shallow copy of this [IdentityLinkStatus]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  IdentityLinkStatus copyWith({bool? linked});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'IdentityLinkStatus',
      'linked': linked,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _IdentityLinkStatusImpl extends IdentityLinkStatus {
  _IdentityLinkStatusImpl({required bool linked}) : super._(linked: linked);

  /// Returns a shallow copy of this [IdentityLinkStatus]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  IdentityLinkStatus copyWith({bool? linked}) {
    return IdentityLinkStatus(linked: linked ?? this.linked);
  }
}
