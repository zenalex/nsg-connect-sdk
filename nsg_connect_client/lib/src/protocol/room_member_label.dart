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

/// **#5663**: подпись участника комнаты (см. `RoomDetails.memberLabels`).
abstract class RoomMemberLabel implements _i1.SerializableModel {
  RoomMemberLabel._({
    required this.messengerUserId,
    required this.matrixUserId,
    required this.label,
  });

  factory RoomMemberLabel({
    required int messengerUserId,
    required String matrixUserId,
    required String label,
  }) = _RoomMemberLabelImpl;

  factory RoomMemberLabel.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomMemberLabel(
      messengerUserId: jsonSerialization['messengerUserId'] as int,
      matrixUserId: jsonSerialization['matrixUserId'] as String,
      label: jsonSerialization['label'] as String,
    );
  }

  int messengerUserId;

  String matrixUserId;

  String label;

  /// Returns a shallow copy of this [RoomMemberLabel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  RoomMemberLabel copyWith({
    int? messengerUserId,
    String? matrixUserId,
    String? label,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomMemberLabel',
      'messengerUserId': messengerUserId,
      'matrixUserId': matrixUserId,
      'label': label,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _RoomMemberLabelImpl extends RoomMemberLabel {
  _RoomMemberLabelImpl({
    required int messengerUserId,
    required String matrixUserId,
    required String label,
  }) : super._(
         messengerUserId: messengerUserId,
         matrixUserId: matrixUserId,
         label: label,
       );

  /// Returns a shallow copy of this [RoomMemberLabel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  RoomMemberLabel copyWith({
    int? messengerUserId,
    String? matrixUserId,
    String? label,
  }) {
    return RoomMemberLabel(
      messengerUserId: messengerUserId ?? this.messengerUserId,
      matrixUserId: matrixUserId ?? this.matrixUserId,
      label: label ?? this.label,
    );
  }
}
