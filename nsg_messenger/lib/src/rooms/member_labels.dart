import 'dart:async';

import 'package:nsg_connect_client/nsg_connect_client.dart';

/// **#5663**: индекс участников по matrix id с подписями участника в ЭТОЙ
/// комнате («Тренер „Зенит-2014“», «Родитель игрока Сидоров С.»).
///
/// Подпись задаёт продукт для managed-комнат; сервер отдаёт её в двух местах:
///   * `RoomParticipant.memberLabel` — у участников из превью состава
///     (первые 30);
///   * `RoomDetails.memberLabels` — у ВСЕХ подписанных участников, чтобы
///     лента подписала и автора, не попавшего в превью.
///
/// Участник, которого нет в превью, но у которого есть подпись, получает
/// синтетическую запись без имени/аватара/kind: лента для него ведёт себя
/// как раньше (имя — из `senderDisplayName` сообщения), добавляется только
/// подпись. Без подписей (обычные комнаты, старый сервер) результат тот же,
/// что был до #5663.
Map<String, RoomParticipant> withMemberLabels(RoomDetails details) {
  final byMxid = <String, RoomParticipant>{
    for (final p in details.participants) p.matrixUserId: p,
  };
  final labels = details.memberLabels;
  if (labels == null || labels.isEmpty) return byMxid;
  for (final l in labels) {
    final label = l.label.trim();
    if (label.isEmpty) continue;
    final known = byMxid[l.matrixUserId];
    byMxid[l.matrixUserId] = known != null
        ? known.copyWith(memberLabel: label)
        : RoomParticipant(
            messengerUserId: l.messengerUserId,
            matrixUserId: l.matrixUserId,
            role: RoomMemberRole.member,
            memberLabel: label,
          );
  }
  return byMxid;
}

/// Подпись участника для показа: непустая после trim, иначе null.
String? visibleMemberLabel(RoomParticipant? p) {
  final label = p?.memberLabel?.trim();
  return label == null || label.isEmpty ? null : label;
}

/// Есть ли в комнате хоть одна подпись участника.
bool hasMemberLabels(RoomDetails? details) {
  if (details == null) return false;
  if (details.memberLabels?.any((l) => l.label.trim().isNotEmpty) ?? false) {
    return true;
  }
  return details.participants.any((p) => visibleMemberLabel(p) != null);
}

/// **#5663**: схлопывает пачку событий подписи в одно действие. Первичная
/// разметка комнаты из N человек — N state-событий подряд; без схлопывания
/// каждый открытый чат сделал бы N запросов `getRoom`. Каждое [hit]
/// перезапускает таймер; [action] выполняется один раз после затишья
/// [delay].
class CoalescedTrigger {
  CoalescedTrigger(
    this.action, {
    this.delay = const Duration(milliseconds: 400),
  });

  final void Function() action;
  final Duration delay;
  Timer? _timer;

  void hit() {
    _timer?.cancel();
    _timer = Timer(delay, () {
      _timer = null;
      action();
    });
  }

  void cancel() {
    _timer?.cancel();
    _timer = null;
  }
}
