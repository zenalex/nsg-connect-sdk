import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nsg_messenger/nsg_messenger.dart';
import 'package:nsg_messenger/src/rooms/chats_list_state.dart';
import 'package:nsg_messenger/src/screens/chats_list_screen.dart';

import '../test_helpers.dart';

void main() {
  RoomSummary makeRoom({
    required int id,
    String? name,
    int? productId = 1,
    RoomType roomType = RoomType.group,
    String? productEntityType,
    bool? supportViewerIsRequester,
    bool? dismissedUntilMessage,
    DateTime? lastMessageAt,
    int unread = 0,
  }) => RoomSummary(
    id: id,
    name: name ?? 'Room $id',
    unreadCount: unread,
    archived: false,
    muted: false,
    productId: productId,
    roomType: roomType,
    productEntityType: productEntityType,
    supportViewerIsRequester: supportViewerIsRequester,
    dismissedUntilMessage: dismissedUntilMessage,
    lastMessageAt: lastMessageAt,
  );

  test(
    '1. Группирует известные team, tournament и support в детерминированном порядке',
    () {
      final rooms = [
        makeRoom(
          id: 1,
          name: 'Поддержка (своё)',
          roomType: RoomType.support,
          productEntityType: 'managed:organizerSupport',
          supportViewerIsRequester: true,
          lastMessageAt: DateTime.utc(2026, 12, 16, 10),
        ),
        makeRoom(
          id: 2,
          name: 'Турнир А',
          roomType: RoomType.productRoom,
          productEntityType: 'tournament',
          lastMessageAt: DateTime.utc(2026, 12, 16, 11),
        ),
        makeRoom(
          id: 3,
          name: 'Команда Старая',
          roomType: RoomType.team,
          productEntityType: 'team',
          lastMessageAt: DateTime.utc(2026, 12, 16, 9),
        ),
        makeRoom(
          id: 4,
          name: 'Команда Свежая',
          roomType: RoomType.productRoom,
          productEntityType: 'team_room',
          lastMessageAt: DateTime.utc(2026, 12, 16, 12),
        ),
      ];

      final folders = buildFolders(rooms);
      final entries = buildEmbeddedChatEntries(rooms, folders);

      expect(
        entries.map((e) => switch (e) {
          EmbeddedChatSectionHeader(:final group) => 'H:${group.name}',
          EmbeddedChatRowEntry(:final row) => switch (row) {
            ChatRoomRow(:final room) => 'R:${room.id}',
            ChatFolderRow(:final folder) => 'F:${folder.selectionKey}',
          },
        }),
        [
          'H:team',
          'R:4',
          'R:3',
          'H:tournament',
          'R:2',
          'H:support',
          'R:1',
        ],
      );
    },
  );

  test(
    '2. Fallback для отсутствующего и неизвестного productEntityType не теряет комнаты',
    () {
      final rooms = [
        makeRoom(
          id: 10,
          name: 'Команда',
          productEntityType: 'team',
          lastMessageAt: DateTime.utc(2026, 12, 16, 12),
        ),
        makeRoom(
          id: 11,
          name: 'Без типа',
          productEntityType: null,
          lastMessageAt: DateTime.utc(2026, 12, 16, 11),
        ),
        makeRoom(
          id: 12,
          name: 'Неизвестный тип',
          roomType: RoomType.team,
          productEntityType: 'future_entity_v2',
          lastMessageAt: DateTime.utc(2026, 12, 16, 10),
        ),
      ];

      expect(classifyRoomEntityGroup(rooms[1]), ChatEntityGroup.other);
      expect(classifyRoomEntityGroup(rooms[2]), ChatEntityGroup.other);

      final entries = buildEmbeddedChatEntries(rooms, buildFolders(rooms));
      expect(
        entries.map((e) => switch (e) {
          EmbeddedChatSectionHeader(:final group) => 'H:${group.name}',
          EmbeddedChatRowEntry(:final row) =>
            'R:${(row as ChatRoomRow).room.id}',
        }),
        ['H:team', 'R:10', 'H:other', 'R:11', 'R:12'],
      );

      // Если есть только fallback-комнаты без известных групп — список плоский.
      final onlyFallback = [rooms[1], rooms[2]];
      final flatEntries = buildEmbeddedChatEntries(
        onlyFallback,
        buildFolders(onlyFallback),
      );
      expect(flatEntries.whereType<EmbeddedChatSectionHeader>(), isEmpty);
      expect(flatEntries.length, 2);
    },
  );

  test(
    '3. Существующие папки (saved, custom, support inbox) и standalone buildRootRows не ломаются',
    () {
      final rooms = [
        makeRoom(
          id: 20,
          name: 'Избранное',
          productId: null,
          roomType: RoomType.saved,
          lastMessageAt: DateTime.utc(2026, 12, 16, 13),
        ),
        makeRoom(
          id: 21,
          name: 'Операторский тикет',
          roomType: RoomType.support,
          supportViewerIsRequester: false,
          lastMessageAt: DateTime.utc(2026, 12, 16, 12),
        ),
        makeRoom(
          id: 22,
          name: 'Закрытый тикет',
          roomType: RoomType.support,
          supportViewerIsRequester: false,
          dismissedUntilMessage: true,
          lastMessageAt: DateTime.utc(2026, 12, 16, 14),
        ),
        makeRoom(
          id: 23,
          name: 'Команда 1',
          productEntityType: 'team',
          lastMessageAt: DateTime.utc(2026, 12, 16, 11),
        ),
      ];
      final customFolders = [
        ChatFolderView(
          id: 99,
          name: 'Важное',
          sortOrder: 0,
          roomIds: [23],
        ),
      ];

      final folders = buildFolders(rooms, customFolders: customFolders);
      final entries = buildEmbeddedChatEntries(rooms, folders);

      final keys = entries.map((e) => switch (e) {
        EmbeddedChatSectionHeader(:final group) => 'H:${group.name}',
        EmbeddedChatRowEntry(:final row) => switch (row) {
          ChatFolderRow(:final folder) => 'F:${folder.selectionKey}',
          ChatRoomRow(:final room) => 'R:${room.id}',
        },
      });
      expect(keys, [
        'F:__saved__',
        'F:custom:99',
        'H:team',
        'R:23',
        'H:support',
        'F:support:1',
      ]);

      // Standalone buildRootRows остаётся прежним (сворачивает product:1).
      final standaloneRows = buildRootRows(rooms, folders);
      expect(
        standaloneRows.whereType<ChatFolderRow>().map(
          (r) => r.folder.selectionKey,
        ),
        containsAll(['__saved__', 'custom:99', 'support:1']),
      );
    },
  );

  testWidgets(
    '4. ChatsListBody рендерит секции embeddedProduct и сохраняет плоский режим для standalone',
    (tester) async {
      final rooms = [
        makeRoom(id: 30, name: 'ФК Восток', productEntityType: 'team'),
        makeRoom(id: 31, name: 'Кубок Зимы', productEntityType: 'tournament'),
        makeRoom(
          id: 32,
          name: 'Обращение в поддержку',
          roomType: RoomType.support,
          supportViewerIsRequester: true,
        ),
        makeRoom(id: 33, name: 'Общий чат', productEntityType: null),
      ];
      final folders = buildFolders(rooms);
      final embedded = buildEmbeddedChatEntries(rooms, folders);

      await tester.pumpWidget(
        wrapL10n(
          ChatsListBody(
            state: ChatsListReady(rooms: rooms),
            rootRows: buildRootRows(rooms, folders),
            embeddedEntries: embedded,
            searching: false,
            onRefresh: () async {},
            onTapRoom: (_) {},
            onLongPressRoom: (_) {},
            onTapFolder: (_) {},
          ),
          locale: const Locale('ru'),
        ),
      );

      expect(find.text('КОМАНДЫ'), findsOneWidget);
      expect(find.text('ТУРНИРЫ'), findsOneWidget);
      expect(find.text('ПОДДЕРЖКА'), findsOneWidget);
      expect(find.text('ПРОЧИЕ ЧАТЫ'), findsOneWidget);
      expect(find.text('ФК Восток'), findsOneWidget);
      expect(find.text('Кубок Зимы'), findsOneWidget);
      expect(find.text('Обращение в поддержку'), findsOneWidget);
      expect(find.text('Общий чат'), findsOneWidget);

      // При embeddedEntries == null (standalone / search) заголовков секций нет.
      await tester.pumpWidget(
        wrapL10n(
          ChatsListBody(
            state: ChatsListReady(rooms: rooms),
            rootRows: buildRootRows(rooms, folders),
            embeddedEntries: null,
            searching: false,
            onRefresh: () async {},
            onTapRoom: (_) {},
            onLongPressRoom: (_) {},
            onTapFolder: (_) {},
          ),
          locale: const Locale('ru'),
        ),
      );

      expect(find.text('КОМАНДЫ'), findsNothing);
      expect(find.text('ТУРНИРЫ'), findsNothing);
      expect(find.text('ФК Восток'), findsOneWidget);

      // Английская локаль через NsgL10n.
      await tester.pumpWidget(
        wrapL10n(
          ChatsListBody(
            state: ChatsListReady(rooms: rooms),
            rootRows: buildRootRows(rooms, folders),
            embeddedEntries: embedded,
            searching: false,
            onRefresh: () async {},
            onTapRoom: (_) {},
            onLongPressRoom: (_) {},
            onTapFolder: (_) {},
          ),
          locale: const Locale('en'),
        ),
      );

      expect(find.text('TEAMS'), findsOneWidget);
      expect(find.text('TOURNAMENTS'), findsOneWidget);
      expect(find.text('SUPPORT'), findsOneWidget);
      expect(find.text('OTHER CHATS'), findsOneWidget);
    },
  );

  test(
    '5. Распознаёт фактические wire-значения managed:* для команд, турниров и поддержки',
    () {
      const teamWireTypes = [
        'managed:team',
        'managed:teamCoachPlayers',
        'managed:teamCoachParents',
        'managed:teamParents',
        'managed:teamPlayers',
      ];
      for (var i = 0; i < teamWireTypes.length; i++) {
        final room = makeRoom(
          id: 100 + i,
          roomType: RoomType.productRoom,
          productEntityType: teamWireTypes[i],
        );
        expect(
          classifyRoomEntityGroup(room),
          ChatEntityGroup.team,
          reason: teamWireTypes[i],
        );
      }

      const tournamentWireTypes = [
        'managed:tournamentCoaches',
        'managed:tournamentNews',
      ];
      for (var i = 0; i < tournamentWireTypes.length; i++) {
        final room = makeRoom(
          id: 200 + i,
          roomType: RoomType.productRoom,
          productEntityType: tournamentWireTypes[i],
        );
        expect(
          classifyRoomEntityGroup(room),
          ChatEntityGroup.tournament,
          reason: tournamentWireTypes[i],
        );
      }

      final organizerSupport = makeRoom(
        id: 300,
        roomType: RoomType.productRoom,
        productEntityType: 'managed:organizerSupport',
      );
      expect(classifyRoomEntityGroup(organizerSupport), ChatEntityGroup.support);

      final directManaged = makeRoom(
        id: 400,
        roomType: RoomType.productRoom,
        productEntityType: 'managed:direct',
      );
      expect(classifyRoomEntityGroup(directManaged), ChatEntityGroup.other);
    },
  );

  testWidgets(
    '6. NsgMessenger.chatsListView по умолчанию сохраняет плоский список (в т.ч. с поддержкой) и включает секции только при groupEmbeddedRooms=true в embeddedProduct',
    (tester) async {
      await NsgMessenger.initDemo(
        rooms: [
          DemoRoomFixture(
            id: 501,
            name: 'Поддержка клуба',
            roomType: 'support',
            lastMessageAt: DateTime.utc(2026, 12, 17, 10),
          ),
          DemoRoomFixture(
            id: 502,
            name: 'Личный чат',
            roomType: 'direct',
            lastMessageAt: DateTime.utc(2026, 12, 17, 9),
          ),
        ],
      );
      addTearDown(NsgMessenger.dispose);

      // Без параметра (прежнее поведение): плоский список даже при наличии поддержки.
      await tester.pumpWidget(
        wrapL10n(NsgMessenger.chatsListView(), locale: const Locale('ru')),
      );
      await tester.pumpAndSettle();
      expect(find.text('Поддержка клуба'), findsOneWidget);
      expect(find.text('Личный чат'), findsOneWidget);
      expect(find.text('ПОДДЕРЖКА'), findsNothing);
      expect(find.text('ПРОЧИЕ ЧАТЫ'), findsNothing);

      // Явный groupEmbeddedRooms: false — также плоский список.
      await tester.pumpWidget(
        wrapL10n(
          NsgMessenger.chatsListView(groupEmbeddedRooms: false),
          locale: const Locale('ru'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Поддержка клуба'), findsOneWidget);
      expect(find.text('Личный чат'), findsOneWidget);
      expect(find.text('ПОДДЕРЖКА'), findsNothing);
      expect(find.text('ПРОЧИЕ ЧАТЫ'), findsNothing);

      // Явный groupEmbeddedRooms: true в embeddedProduct — секции включены.
      await tester.pumpWidget(
        wrapL10n(
          NsgMessenger.chatsListView(groupEmbeddedRooms: true),
          locale: const Locale('ru'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('ПОДДЕРЖКА'), findsOneWidget);
      expect(find.text('ПРОЧИЕ ЧАТЫ'), findsOneWidget);
      expect(find.text('Поддержка клуба'), findsOneWidget);
      expect(find.text('Личный чат'), findsOneWidget);

      // standalone с groupEmbeddedRooms: true сохраняет прежний режим standalone без секций.
      await tester.pumpWidget(
        wrapL10n(
          NsgMessenger.chatsListView(
            mode: MessengerMode.standalone,
            groupEmbeddedRooms: true,
          ),
          locale: const Locale('ru'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('ПОДДЕРЖКА'), findsNothing);
      expect(find.text('ПРОЧИЕ ЧАТЫ'), findsNothing);
      expect(find.text('Поддержка клуба'), findsOneWidget);
      expect(find.text('Личный чат'), findsOneWidget);
    },
  );
}
