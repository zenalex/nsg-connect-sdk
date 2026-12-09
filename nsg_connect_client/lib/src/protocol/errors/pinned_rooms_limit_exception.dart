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

/// **issue #253**: закреплённых чатов уже максимум. Лимит есть, чтобы
/// «закреплённые» оставались быстрым доступом, а не вторым списком.
abstract class PinnedRoomsLimitException
    implements _i1.SerializableException, _i1.SerializableModel {
  PinnedRoomsLimitException._({required this.limit});

  factory PinnedRoomsLimitException({required int limit}) =
      _PinnedRoomsLimitExceptionImpl;

  factory PinnedRoomsLimitException.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return PinnedRoomsLimitException(limit: jsonSerialization['limit'] as int);
  }

  int limit;

  /// Returns a shallow copy of this [PinnedRoomsLimitException]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  PinnedRoomsLimitException copyWith({int? limit});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PinnedRoomsLimitException',
      'limit': limit,
    };
  }

  @override
  String toString() {
    return 'PinnedRoomsLimitException(limit: $limit)';
  }
}

class _PinnedRoomsLimitExceptionImpl extends PinnedRoomsLimitException {
  _PinnedRoomsLimitExceptionImpl({required int limit}) : super._(limit: limit);

  /// Returns a shallow copy of this [PinnedRoomsLimitException]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  PinnedRoomsLimitException copyWith({int? limit}) {
    return PinnedRoomsLimitException(limit: limit ?? this.limit);
  }
}
