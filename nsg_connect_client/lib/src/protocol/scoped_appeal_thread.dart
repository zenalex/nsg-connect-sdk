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
import 'scoped_appeal_message.dart' as _i2;
import 'package:nsg_connect_client/src/protocol/protocol.dart' as _i3;

/// **#5567**: тред обращения для представителя (`scopedAppeal.read`).
/// Корень обращения — первым и ровно один раз, ответы по времени.
/// `truncated` — тред длиннее предела одного чтения: самые старые ответы
/// не вошли (корень при этом есть всегда). Клиент показывает пометку.
abstract class ScopedAppealThread implements _i1.SerializableModel {
  ScopedAppealThread._({
    required this.messages,
    required this.truncated,
  });

  factory ScopedAppealThread({
    required List<_i2.ScopedAppealMessage> messages,
    required bool truncated,
  }) = _ScopedAppealThreadImpl;

  factory ScopedAppealThread.fromJson(Map<String, dynamic> jsonSerialization) {
    return ScopedAppealThread(
      messages: _i3.Protocol().deserialize<List<_i2.ScopedAppealMessage>>(
        jsonSerialization['messages'],
      ),
      truncated: _i1.BoolJsonExtension.fromJson(jsonSerialization['truncated']),
    );
  }

  List<_i2.ScopedAppealMessage> messages;

  bool truncated;

  /// Returns a shallow copy of this [ScopedAppealThread]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ScopedAppealThread copyWith({
    List<_i2.ScopedAppealMessage>? messages,
    bool? truncated,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ScopedAppealThread',
      'messages': messages.toJson(valueToJson: (v) => v.toJson()),
      'truncated': truncated,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _ScopedAppealThreadImpl extends ScopedAppealThread {
  _ScopedAppealThreadImpl({
    required List<_i2.ScopedAppealMessage> messages,
    required bool truncated,
  }) : super._(
         messages: messages,
         truncated: truncated,
       );

  /// Returns a shallow copy of this [ScopedAppealThread]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ScopedAppealThread copyWith({
    List<_i2.ScopedAppealMessage>? messages,
    bool? truncated,
  }) {
    return ScopedAppealThread(
      messages: messages ?? this.messages.map((e0) => e0.copyWith()).toList(),
      truncated: truncated ?? this.truncated,
    );
  }
}
