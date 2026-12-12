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
    this.label,
  });

  factory ManagedRoomMember({
    required String externalUserId,
    required String role,
    String? label,
  }) = _ManagedRoomMemberImpl;

  factory ManagedRoomMember.fromJson(Map<String, dynamic> jsonSerialization) {
    return ManagedRoomMember(
      externalUserId: jsonSerialization['externalUserId'] as String,
      role: jsonSerialization['role'] as String,
      label: jsonSerialization['label'] as String?,
    );
  }

  String externalUserId;

  String role;

  /// **#5663**: подпись участника в ЭТОЙ комнате («Тренер „Зенит-2014“»,
  /// «Родитель игрока Сидоров С.»). Задаёт продукт при синке состава;
  /// SDK показывает её рядом с именем отправителя и в списке участников.
  /// Только роль/контекст — имя человека SDK берёт из профиля.
  /// Необязательна: null/пустая строка — подписи нет (поведение как до
  /// #5663). Сервер нормализует: trim, управляющие символы и переводы
  /// строк → пробел, длина ≤ 128 символов (длиннее — обрезка с «…»).
  /// Смена подписи — смена желаемого состояния: нужна новая ревизия.
  String? label;

  /// Returns a shallow copy of this [ManagedRoomMember]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ManagedRoomMember copyWith({
    String? externalUserId,
    String? role,
    String? label,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ManagedRoomMember',
      'externalUserId': externalUserId,
      'role': role,
      if (label != null) 'label': label,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ManagedRoomMemberImpl extends ManagedRoomMember {
  _ManagedRoomMemberImpl({
    required String externalUserId,
    required String role,
    String? label,
  }) : super._(
         externalUserId: externalUserId,
         role: role,
         label: label,
       );

  /// Returns a shallow copy of this [ManagedRoomMember]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ManagedRoomMember copyWith({
    String? externalUserId,
    String? role,
    Object? label = _Undefined,
  }) {
    return ManagedRoomMember(
      externalUserId: externalUserId ?? this.externalUserId,
      role: role ?? this.role,
      label: label is String? ? label : this.label,
    );
  }
}
