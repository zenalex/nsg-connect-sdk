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

/// Ответ ConnectIdentityLinkEndpoint.issueLinkCode: плейнтекст кода
/// существует только здесь (продукт-сервер отдаёт его своему клиенту
/// ссылкой на приложение Chatista).
abstract class IdentityLinkCodeIssued implements _i1.SerializableModel {
  IdentityLinkCodeIssued._({
    required this.code,
    required this.expiresAt,
  });

  factory IdentityLinkCodeIssued({
    required String code,
    required DateTime expiresAt,
  }) = _IdentityLinkCodeIssuedImpl;

  factory IdentityLinkCodeIssued.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return IdentityLinkCodeIssued(
      code: jsonSerialization['code'] as String,
      expiresAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
    );
  }

  String code;

  DateTime expiresAt;

  /// Returns a shallow copy of this [IdentityLinkCodeIssued]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  IdentityLinkCodeIssued copyWith({
    String? code,
    DateTime? expiresAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'IdentityLinkCodeIssued',
      'code': code,
      'expiresAt': expiresAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _IdentityLinkCodeIssuedImpl extends IdentityLinkCodeIssued {
  _IdentityLinkCodeIssuedImpl({
    required String code,
    required DateTime expiresAt,
  }) : super._(
         code: code,
         expiresAt: expiresAt,
       );

  /// Returns a shallow copy of this [IdentityLinkCodeIssued]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  IdentityLinkCodeIssued copyWith({
    String? code,
    DateTime? expiresAt,
  }) {
    return IdentityLinkCodeIssued(
      code: code ?? this.code,
      expiresAt: expiresAt ?? this.expiresAt,
    );
  }
}
