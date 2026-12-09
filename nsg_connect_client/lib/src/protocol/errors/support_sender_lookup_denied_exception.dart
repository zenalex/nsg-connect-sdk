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

/// **futbolista-tasks#4924**: бот спросил о собеседнике не в своей
/// support-комнате. Бросается `resolveSupportSenderIdentity`, когда
/// вызывающий — не бот, комната не support-комната его продукта, бот в ней
/// не состоит или события в комнате нет. Штатное «не знаем» (событие
/// оператора, открытая аудитория, нет связи) — не исключение, а `null`.
abstract class SupportSenderLookupDeniedException
    implements _i1.SerializableException, _i1.SerializableModel {
  SupportSenderLookupDeniedException._({required this.reason});

  factory SupportSenderLookupDeniedException({required String reason}) =
      _SupportSenderLookupDeniedExceptionImpl;

  factory SupportSenderLookupDeniedException.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return SupportSenderLookupDeniedException(
      reason: jsonSerialization['reason'] as String,
    );
  }

  /// notBot | notBotProductSupportRoom | botNotMember | eventNotFound |
  /// audienceChanged (гейт доставки sendMessage.supportAudienceEventId)
  String reason;

  /// Returns a shallow copy of this [SupportSenderLookupDeniedException]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  SupportSenderLookupDeniedException copyWith({String? reason});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SupportSenderLookupDeniedException',
      'reason': reason,
    };
  }

  @override
  String toString() {
    return 'SupportSenderLookupDeniedException(reason: $reason)';
  }
}

class _SupportSenderLookupDeniedExceptionImpl
    extends SupportSenderLookupDeniedException {
  _SupportSenderLookupDeniedExceptionImpl({required String reason})
    : super._(reason: reason);

  /// Returns a shallow copy of this [SupportSenderLookupDeniedException]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  SupportSenderLookupDeniedException copyWith({String? reason}) {
    return SupportSenderLookupDeniedException(reason: reason ?? this.reason);
  }
}
