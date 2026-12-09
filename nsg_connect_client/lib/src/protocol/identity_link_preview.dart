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

/// Что связывается — для вопроса в приложении Chatista до подтверждения
/// (ConnectIdentityLinkEndpoint.previewLinkCode). Код не гасится.
abstract class IdentityLinkPreview implements _i1.SerializableModel {
  IdentityLinkPreview._({
    required this.productDisplayName,
    required this.externalDisplayName,
    required this.alreadyLinkedToMe,
  });

  factory IdentityLinkPreview({
    required String productDisplayName,
    required String externalDisplayName,
    required bool alreadyLinkedToMe,
  }) = _IdentityLinkPreviewImpl;

  factory IdentityLinkPreview.fromJson(Map<String, dynamic> jsonSerialization) {
    return IdentityLinkPreview(
      productDisplayName: jsonSerialization['productDisplayName'] as String,
      externalDisplayName: jsonSerialization['externalDisplayName'] as String,
      alreadyLinkedToMe: _i1.BoolJsonExtension.fromJson(
        jsonSerialization['alreadyLinkedToMe'],
      ),
    );
  }

  /// Product.displayName (например «TaskTuner»).
  String productDisplayName;

  /// Имя пользователя в продукте; пусто — продукт имени не дал.
  String externalDisplayName;

  /// Уже связано именно с вызывающим (повторное подтверждение — no-op).
  bool alreadyLinkedToMe;

  /// Returns a shallow copy of this [IdentityLinkPreview]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  IdentityLinkPreview copyWith({
    String? productDisplayName,
    String? externalDisplayName,
    bool? alreadyLinkedToMe,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'IdentityLinkPreview',
      'productDisplayName': productDisplayName,
      'externalDisplayName': externalDisplayName,
      'alreadyLinkedToMe': alreadyLinkedToMe,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _IdentityLinkPreviewImpl extends IdentityLinkPreview {
  _IdentityLinkPreviewImpl({
    required String productDisplayName,
    required String externalDisplayName,
    required bool alreadyLinkedToMe,
  }) : super._(
         productDisplayName: productDisplayName,
         externalDisplayName: externalDisplayName,
         alreadyLinkedToMe: alreadyLinkedToMe,
       );

  /// Returns a shallow copy of this [IdentityLinkPreview]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  IdentityLinkPreview copyWith({
    String? productDisplayName,
    String? externalDisplayName,
    bool? alreadyLinkedToMe,
  }) {
    return IdentityLinkPreview(
      productDisplayName: productDisplayName ?? this.productDisplayName,
      externalDisplayName: externalDisplayName ?? this.externalDisplayName,
      alreadyLinkedToMe: alreadyLinkedToMe ?? this.alreadyLinkedToMe,
    );
  }
}
