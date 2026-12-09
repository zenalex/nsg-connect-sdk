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

/// Product-owned identity; no caller-supplied Messenger numeric IDs.
abstract class ManagedRoomMember implements _i1.SerializableModel {
  ManagedRoomMember._({
    required this.externalUserId,
    required this.role,
  });

  factory ManagedRoomMember({
    required String externalUserId,
    required String role,
  }) = _ManagedRoomMemberImpl;

  factory ManagedRoomMember.fromJson(Map<String, dynamic> jsonSerialization) {
    return ManagedRoomMember(
      externalUserId: jsonSerialization['externalUserId'] as String,
      role: jsonSerialization['role'] as String,
    );
  }

  String externalUserId;

  String role;

  /// Returns a shallow copy of this [ManagedRoomMember]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ManagedRoomMember copyWith({
    String? externalUserId,
    String? role,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ManagedRoomMember',
      'externalUserId': externalUserId,
      'role': role,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _ManagedRoomMemberImpl extends ManagedRoomMember {
  _ManagedRoomMemberImpl({
    required String externalUserId,
    required String role,
  }) : super._(
         externalUserId: externalUserId,
         role: role,
       );

  /// Returns a shallow copy of this [ManagedRoomMember]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ManagedRoomMember copyWith({
    String? externalUserId,
    String? role,
  }) {
    return ManagedRoomMember(
      externalUserId: externalUserId ?? this.externalUserId,
      role: role ?? this.role,
    );
  }
}
