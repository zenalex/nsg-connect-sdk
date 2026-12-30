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
import 'attachment_ref.dart' as _i2;
import 'package:nsg_connect_client/src/protocol/protocol.dart' as _i3;

/// **#5567**: сообщение обращения в том виде, в каком его видит
/// представитель организатора (`scopedAppeal.read`). Только тред выданного
/// обращения; членства в комнате у представителя нет.
///
/// `onBehalfOf*` заполнены у ответов представителей (метка
/// `nsg.on_behalf_of` в content события): видимое авторство поверх
/// служебного отправителя.
abstract class ScopedAppealMessage implements _i1.SerializableModel {
  ScopedAppealMessage._({
    required this.eventId,
    this.threadRootEventId,
    required this.body,
    required this.senderLabel,
    required this.timestamp,
    this.attachment,
    this.onBehalfOfExternalUserId,
    this.onBehalfOfDisplayName,
    this.onBehalfOfOrganizerName,
  });

  factory ScopedAppealMessage({
    required String eventId,
    String? threadRootEventId,
    required String body,
    required String senderLabel,
    required DateTime timestamp,
    _i2.AttachmentRef? attachment,
    String? onBehalfOfExternalUserId,
    String? onBehalfOfDisplayName,
    String? onBehalfOfOrganizerName,
  }) = _ScopedAppealMessageImpl;

  factory ScopedAppealMessage.fromJson(Map<String, dynamic> jsonSerialization) {
    return ScopedAppealMessage(
      eventId: jsonSerialization['eventId'] as String,
      threadRootEventId: jsonSerialization['threadRootEventId'] as String?,
      body: jsonSerialization['body'] as String,
      senderLabel: jsonSerialization['senderLabel'] as String,
      timestamp: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['timestamp'],
      ),
      attachment: jsonSerialization['attachment'] == null
          ? null
          : _i3.Protocol().deserialize<_i2.AttachmentRef>(
              jsonSerialization['attachment'],
            ),
      onBehalfOfExternalUserId:
          jsonSerialization['onBehalfOfExternalUserId'] as String?,
      onBehalfOfDisplayName:
          jsonSerialization['onBehalfOfDisplayName'] as String?,
      onBehalfOfOrganizerName:
          jsonSerialization['onBehalfOfOrganizerName'] as String?,
    );
  }

  String eventId;

  String? threadRootEventId;

  String body;

  String senderLabel;

  DateTime timestamp;

  _i2.AttachmentRef? attachment;

  String? onBehalfOfExternalUserId;

  String? onBehalfOfDisplayName;

  String? onBehalfOfOrganizerName;

  /// Returns a shallow copy of this [ScopedAppealMessage]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ScopedAppealMessage copyWith({
    String? eventId,
    String? threadRootEventId,
    String? body,
    String? senderLabel,
    DateTime? timestamp,
    _i2.AttachmentRef? attachment,
    String? onBehalfOfExternalUserId,
    String? onBehalfOfDisplayName,
    String? onBehalfOfOrganizerName,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ScopedAppealMessage',
      'eventId': eventId,
      if (threadRootEventId != null) 'threadRootEventId': threadRootEventId,
      'body': body,
      'senderLabel': senderLabel,
      'timestamp': timestamp.toJson(),
      if (attachment != null) 'attachment': attachment?.toJson(),
      if (onBehalfOfExternalUserId != null)
        'onBehalfOfExternalUserId': onBehalfOfExternalUserId,
      if (onBehalfOfDisplayName != null)
        'onBehalfOfDisplayName': onBehalfOfDisplayName,
      if (onBehalfOfOrganizerName != null)
        'onBehalfOfOrganizerName': onBehalfOfOrganizerName,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ScopedAppealMessageImpl extends ScopedAppealMessage {
  _ScopedAppealMessageImpl({
    required String eventId,
    String? threadRootEventId,
    required String body,
    required String senderLabel,
    required DateTime timestamp,
    _i2.AttachmentRef? attachment,
    String? onBehalfOfExternalUserId,
    String? onBehalfOfDisplayName,
    String? onBehalfOfOrganizerName,
  }) : super._(
         eventId: eventId,
         threadRootEventId: threadRootEventId,
         body: body,
         senderLabel: senderLabel,
         timestamp: timestamp,
         attachment: attachment,
         onBehalfOfExternalUserId: onBehalfOfExternalUserId,
         onBehalfOfDisplayName: onBehalfOfDisplayName,
         onBehalfOfOrganizerName: onBehalfOfOrganizerName,
       );

  /// Returns a shallow copy of this [ScopedAppealMessage]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ScopedAppealMessage copyWith({
    String? eventId,
    Object? threadRootEventId = _Undefined,
    String? body,
    String? senderLabel,
    DateTime? timestamp,
    Object? attachment = _Undefined,
    Object? onBehalfOfExternalUserId = _Undefined,
    Object? onBehalfOfDisplayName = _Undefined,
    Object? onBehalfOfOrganizerName = _Undefined,
  }) {
    return ScopedAppealMessage(
      eventId: eventId ?? this.eventId,
      threadRootEventId: threadRootEventId is String?
          ? threadRootEventId
          : this.threadRootEventId,
      body: body ?? this.body,
      senderLabel: senderLabel ?? this.senderLabel,
      timestamp: timestamp ?? this.timestamp,
      attachment: attachment is _i2.AttachmentRef?
          ? attachment
          : this.attachment?.copyWith(),
      onBehalfOfExternalUserId: onBehalfOfExternalUserId is String?
          ? onBehalfOfExternalUserId
          : this.onBehalfOfExternalUserId,
      onBehalfOfDisplayName: onBehalfOfDisplayName is String?
          ? onBehalfOfDisplayName
          : this.onBehalfOfDisplayName,
      onBehalfOfOrganizerName: onBehalfOfOrganizerName is String?
          ? onBehalfOfOrganizerName
          : this.onBehalfOfOrganizerName,
    );
  }
}
