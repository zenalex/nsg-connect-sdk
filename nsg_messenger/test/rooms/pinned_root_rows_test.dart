/// **issue #253 — закрепление чатов.**
///
/// Просьба пользователя: «самые часто используемые чаты всегда сверху и
/// всегда в одном и том же порядке». Значит закреплённые обязаны стоять
/// над всеми, НЕ переставляться от новых сообщений и попадать в корень,
/// даже если их место — в папке продукта.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:nsg_messenger/nsg_messenger.dart';

RoomSummary room(int id, {DateTime? at, DateTime? pinnedAt, int? productId}) =>
    RoomSummary(
      id: id,
      name: 'Чат $id',
      unreadCount: 0,
      archived: false,
      muted: false,
      roomType: RoomType.group,
      productId: productId,
      productName: productId == null ? null : 'Продукт $productId',
      lastMessageAt: at,
      pinnedAt: pinnedAt,
    );

List<int> order(List<RoomSummary> rooms) => [
  for (final row in buildRootRows(rooms, buildFolders(rooms)))
    if (row is ChatRoomRow) row.room.id,
];

void main() {
  final t0 = DateTime.utc(2026, 12, 1, 10);

  test('закреплённые выше свежих, в порядке закрепления', () {
    final ids = order([
      room(1, at: t0.add(const Duration(hours: 5))), // самый свежий
      room(2, at: t0, pinnedAt: t0.add(const Duration(minutes: 2))),
      room(3, at: t0.add(const Duration(hours: 1))),
      room(4, at: null, pinnedAt: t0.add(const Duration(minutes: 1))),
    ]);
    expect(ids, [4, 2, 1, 3]);
  });

  test('новое сообщение в закреплённом не меняет их порядок', () {
    final before = order([
      room(1, at: t0, pinnedAt: t0),
      room(2, at: t0, pinnedAt: t0.add(const Duration(minutes: 1))),
    ]);
    final after = order([
      room(1, at: t0, pinnedAt: t0),
      room(
        2,
        at: t0.add(const Duration(hours: 3)),
        pinnedAt: t0.add(const Duration(minutes: 1)),
      ),
    ]);
    expect(before, [1, 2]);
    expect(after, [1, 2]);
  });

  test('закреплённый чат продукта выходит в корень над папками', () {
    // Два продукта — папки включены, продуктовые чаты сидят в папках.
    final rooms = [
      room(1, at: t0, productId: 7, pinnedAt: t0),
      room(2, at: t0.add(const Duration(hours: 2)), productId: 7),
      room(3, at: t0.add(const Duration(hours: 3)), productId: 8),
    ];
    final rows = buildRootRows(rooms, buildFolders(rooms));
    expect(rows.first, isA<ChatRoomRow>());
    expect((rows.first as ChatRoomRow).room.id, 1);
    final rootChatIds = [
      for (final r in rows)
        if (r is ChatRoomRow) r.room.id,
    ];
    expect(rootChatIds, [1], reason: 'незакреплённые остаются в папках');
  });
}
