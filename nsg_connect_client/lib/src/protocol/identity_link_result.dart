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

/// Итог redeemLinkCode.
abstract class IdentityLinkResult implements _i1.SerializableModel {
  IdentityLinkResult._({
    required this.productDisplayName,
    required this.externalDisplayName,
    required this.roomsReapplied,
  });

  factory IdentityLinkResult({
    required String productDisplayName,
    required String externalDisplayName,
    required int roomsReapplied,
  }) = _IdentityLinkResultImpl;

  factory IdentityLinkResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return IdentityLinkResult(
      productDisplayName: jsonSerialization['productDisplayName'] as String,
      externalDisplayName: jsonSerialization['externalDisplayName'] as String,
      roomsReapplied: jsonSerialization['roomsReapplied'] as int,
    );
  }

  String productDisplayName;

  String externalDisplayName;

  /// Сколько managed-комнат продукта пересобрано с новой личностью.
  int roomsReapplied;

  /// Returns a shallow copy of this [IdentityLinkResult]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  IdentityLinkResult copyWith({
    String? productDisplayName,
    String? externalDisplayName,
    int? roomsReapplied,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'IdentityLinkResult',
      'productDisplayName': productDisplayName,
      'externalDisplayName': externalDisplayName,
      'roomsReapplied': roomsReapplied,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _IdentityLinkResultImpl extends IdentityLinkResult {
  _IdentityLinkResultImpl({
    required String productDisplayName,
    required String externalDisplayName,
    required int roomsReapplied,
  }) : super._(
         productDisplayName: productDisplayName,
         externalDisplayName: externalDisplayName,
         roomsReapplied: roomsReapplied,
       );

  /// Returns a shallow copy of this [IdentityLinkResult]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  IdentityLinkResult copyWith({
    String? productDisplayName,
    String? externalDisplayName,
    int? roomsReapplied,
  }) {
    return IdentityLinkResult(
      productDisplayName: productDisplayName ?? this.productDisplayName,
      externalDisplayName: externalDisplayName ?? this.externalDisplayName,
      roomsReapplied: roomsReapplied ?? this.roomsReapplied,
    );
  }
}
