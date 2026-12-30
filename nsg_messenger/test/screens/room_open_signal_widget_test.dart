import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nsg_connect_client/nsg_connect_client.dart';
import 'package:nsg_messenger/nsg_messenger.dart' show NsgMessenger;
import 'package:nsg_messenger/src/i18n/generated/nsg_l10n.dart';
import 'package:nsg_messenger/src/messages/messages_controller.dart';
import 'package:nsg_messenger/src/messages/messages_rpc.dart';
import 'package:nsg_messenger/src/rooms/room_summary_tile.dart'
    show registerTimeagoLocales;
import 'package:nsg_messenger/src/screens/chat_screen.dart';

class _FakeMessagesRpc implements MessagesRpc {
  @override
  Future<MessengerMessageListPage> listMessages({
    required int roomId,
    String? fromToken,
    int limit = 50,
  }) async => MessengerMessageListPage(messages: const [], nextToken: null);

  @override
  Future<MessengerMessageListPage> listThreadMessages({
    required int roomId,
    required String threadRootEventId,
    String? fromToken,
    int limit = 50,
  }) async => MessengerMessageListPage(messages: const [], nextToken: null);

  @override
  Future<MessengerMessage> sendMessage({
    required int roomId,
    required String body,
    required String msgType,
    required String clientTxnId,
    AttachmentRef? attachment,
    String? replyToMatrixEventId,
    List<int>? mentionedMessengerUserIds,
    String? albumId,
    String? forwardedFromName,
    int? forwardedFromMessengerUserId,
    int? forwardedFromRoomId,
    String? forwardedFromEventId,
    String? threadId,
    int? stickerId,
  }) => throw UnimplementedError('no network send in widget test');

  @override
  Future<AttachmentRef> uploadAttachment({
    required ByteData bytes,
    required String mimeType,
    required String originalFilename,
  }) => throw UnimplementedError('no network upload in widget test');

  @override
  Future<AttachmentBytes> downloadAttachmentThumbnail({
    required String mxcUrl,
    int? width,
    int? height,
  }) => throw UnimplementedError('no network download in widget test');

  @override
  Future<AttachmentBytes> downloadAttachment({required String mxcUrl}) =>
      throw UnimplementedError('no network download in widget test');

  @override
  Future<bool> markRead({
    required int roomId,
    required String matrixEventId,
    String? threadRootEventId,
  }) async => true;

  @override
  Future<MessengerMessage> editMessage({
    required int roomId,
    required String matrixEventId,
    required String newBody,
    List<int>? mentionedMessengerUserIds,
  }) => throw UnimplementedError('no network edit in widget test');

  @override
  Future<void> deleteMessage({
    required int roomId,
    required String matrixEventId,
  }) => throw UnimplementedError('no network delete in widget test');

  @override
  Future<void> sendTyping({required int roomId, required bool typing}) async {}

  @override
  Future<String> sendReaction({
    required int roomId,
    required String targetEventId,
    required String key,
  }) async => 'reaction-event';

  @override
  Future<void> removeReaction({
    required int roomId,
    required String reactionEventId,
  }) async {}

  @override
  Future<List<MessengerEvent>> listReactions({
    required int roomId,
    required List<String> eventIds,
  }) async => const <MessengerEvent>[];

  @override
  Future<List<MessengerEvent>> listReadReceipts({required int roomId}) async =>
      const <MessengerEvent>[];

  @override
  Future<List<String>> pinMessage({
    required int roomId,
    required String matrixEventId,
  }) async => const <String>[];

  @override
  Future<List<String>> unpinMessage({
    required int roomId,
    required String matrixEventId,
  }) async => const <String>[];

  @override
  Future<List<MessengerMessage>> listPinnedMessages({
    required int roomId,
  }) async => const <MessengerMessage>[];

  @override
  Future<List<MessengerMessage>> searchMessages({
    required int roomId,
    required String query,
    int limit = 50,
  }) async => const <MessengerMessage>[];

  @override
  Future<TaskLink> createTaskFromMessage({
    required int roomId,
    required String matrixEventId,
    required String body,
  }) => throw UnimplementedError('no network task in widget test');

  @override
  Future<bool> isTaskIntegrationAvailable({required int roomId}) async => false;
}

RoomDetails _fakeTeamDetails(int roomId, String entityType) => RoomDetails(
  id: roomId,
  matrixRoomId: '!fake$roomId:example.test',
  name: 'Team Room',
  unreadCount: 0,
  archived: false,
  muted: false,
  productEntityType: entityType,
  productEntityId: '11111111-1111-4111-8111-111111111111',
  roomType: RoomType.group,
  participants: const [],
  totalParticipants: 0,
  viewerRole: RoomMemberRole.member,
  canEscalateSupport: false,
);

MessagesController _fakeController(
  int roomId,
  StreamController<MessengerEvent> events,
) => MessagesController(
  roomId: roomId,
  rpc: _FakeMessagesRpc(),
  events: events.stream,
  selfMessengerUserId: 1,
  selfMatrixUserId: '@u1:example.test',
);

void main() {
  setUpAll(registerTimeagoLocales);

  late StreamController<MessengerEvent> events;
  late List<Map<String, Object?>> sanitizedLog;

  setUp(() {
    events = StreamController<MessengerEvent>.broadcast();
    sanitizedLog = <Map<String, Object?>>[];
    NsgMessenger.onRoomOpened =
        (roomId, {String? productEntityType, RoomType? roomType}) {
          // Журнал без сырых roomId / teamId / matrixRoomId / userId.
          sanitizedLog.add({
            'event': 'team_chat_opened',
            'has_room_id': roomId > 0,
            'product_entity_type': productEntityType,
            'room_type': roomType?.name,
          });
        };
  });

  tearDown(() async {
    NsgMessenger.onRoomOpened = null;
    await events.close();
  });

  testWidgets('late details do not reach a replaced room-open handler', (
    tester,
  ) async {
    final controller = _fakeController(101, events);
    addTearDown(controller.dispose);
    final details = Completer<RoomDetails>();
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: NsgL10n.localizationsDelegates,
        supportedLocales: NsgL10n.supportedLocales,
        home: ChatScreen(
          roomId: 101,
          controllerOverride: controller,
          roomDetailsLoaderOverride: (_) => details.future,
          setPresenceOverride: ({currentRoomId, required foreground}) async {},
        ),
      ),
    );
    var newCalls = 0;
    NsgMessenger.onRoomOpened = (_, {productEntityType, roomType}) =>
        newCalls++;
    details.complete(_fakeTeamDetails(101, 'managed:team'));
    await tester.pumpAndSettle();
    expect(sanitizedLog, isEmpty);
    expect(newCalls, 0);
  });

  testWidgets('1) новый вход после ухода фиксирует второй показ', (
    tester,
  ) async {
    final c1 = _fakeController(101, events);
    final c2 = _fakeController(101, events);
    addTearDown(() async {
      await c1.dispose();
      await c2.dispose();
    });

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: NsgL10n.localizationsDelegates,
        supportedLocales: NsgL10n.supportedLocales,
        navigatorObservers: [NsgMessenger.routeObserver],
        home: Builder(
          builder: (context) => Scaffold(
            body: ElevatedButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => ChatScreen(
                    roomId: 101,
                    controllerOverride: c1,
                    roomDetailsOverride: _fakeTeamDetails(101, 'managed:team'),
                    setPresenceOverride:
                        ({currentRoomId, required foreground}) async {},
                  ),
                ),
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.byType(ChatScreen), findsOneWidget);
    expect(sanitizedLog.length, 1);

    await tester.pageBack();
    await tester.pumpAndSettle();

    // Повторный вход в комнату (новый ChatScreen State) -> второй сигнал.
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: NsgL10n.localizationsDelegates,
        supportedLocales: NsgL10n.supportedLocales,
        navigatorObservers: [NsgMessenger.routeObserver],
        home: ChatScreen(
          roomId: 101,
          controllerOverride: c2,
          roomDetailsOverride: _fakeTeamDetails(101, 'managed:team'),
          setPresenceOverride: ({currentRoomId, required foreground}) async {},
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(sanitizedLog.length, 2);
    expect(sanitizedLog.toString().contains('101'), isFalse);
  });

  testWidgets('2) Back поверх уже открытой комнаты не дублирует сигнал', (
    tester,
  ) async {
    final controller = _fakeController(101, events);
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: NsgL10n.localizationsDelegates,
        supportedLocales: NsgL10n.supportedLocales,
        navigatorObservers: [NsgMessenger.routeObserver],
        home: Builder(
          builder: (context) => Stack(
            children: [
              ChatScreen(
                roomId: 101,
                controllerOverride: controller,
                roomDetailsOverride: _fakeTeamDetails(101, 'managed:team'),
                setPresenceOverride:
                    ({currentRoomId, required foreground}) async {},
              ),
              Positioned(
                top: 0,
                right: 0,
                child: ElevatedButton(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) =>
                          Scaffold(appBar: AppBar(), body: const Text('child')),
                    ),
                  ),
                  child: const Text('push_child'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(sanitizedLog.length, 1);

    await tester.tap(find.text('push_child'));
    await tester.pumpAndSettle();
    expect(find.text('child'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(sanitizedLog.length, 1);
  });

  testWidgets('3) rebuild родителя не дублирует сигнал', (tester) async {
    final controller = _fakeController(101, events);
    addTearDown(controller.dispose);
    var tick = 0;

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: NsgL10n.localizationsDelegates,
        supportedLocales: NsgL10n.supportedLocales,
        home: StatefulBuilder(
          builder: (context, setState) => Column(
            children: [
              ElevatedButton(
                onPressed: () => setState(() => tick++),
                child: Text('rebuild_$tick'),
              ),
              Expanded(
                child: ChatScreen(
                  roomId: 101,
                  controllerOverride: controller,
                  roomDetailsOverride: _fakeTeamDetails(101, 'managed:team'),
                  setPresenceOverride:
                      ({currentRoomId, required foreground}) async {},
                ),
              ),
            ],
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(sanitizedLog.length, 1);

    await tester.tap(find.text('rebuild_0'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('rebuild_1'));
    await tester.pumpAndSettle();
    expect(sanitizedLog.length, 1);
  });

  testWidgets(
    '4) скрытая вкладка молчит до активации и не дублирует при возврате',
    (tester) async {
      final controller = _fakeController(102, events);
      addTearDown(controller.dispose);
      var activeIndex = 0;

      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: NsgL10n.localizationsDelegates,
          supportedLocales: NsgL10n.supportedLocales,
          home: StatefulBuilder(
            builder: (context, setState) => Column(
              children: [
                ElevatedButton(
                  onPressed: () =>
                      setState(() => activeIndex = activeIndex == 0 ? 1 : 0),
                  child: const Text('toggle_tab'),
                ),
                Expanded(
                  child: IndexedStack(
                    index: activeIndex,
                    children: [
                      const SizedBox.shrink(),
                      ChatScreen(
                        roomId: 102,
                        active: activeIndex == 1,
                        controllerOverride: controller,
                        roomDetailsOverride: _fakeTeamDetails(
                          102,
                          'managed:teamParents',
                        ),
                        setPresenceOverride:
                            ({currentRoomId, required foreground}) async {},
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(sanitizedLog, isEmpty);

      await tester.tap(find.text('toggle_tab'));
      await tester.pumpAndSettle();
      expect(sanitizedLog.length, 1);
      expect(sanitizedLog.single['product_entity_type'], 'managed:teamParents');

      // Уход на другую вкладку и возврат без пересоздания State -> без дубля.
      await tester.tap(find.text('toggle_tab'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('toggle_tab'));
      await tester.pumpAndSettle();
      expect(sanitizedLog.length, 1);
    },
  );

  testWidgets(
    '5) замена roomId без пересоздания State даёт сигнал новой комнаты',
    (tester) async {
      final controller = _fakeController(101, events);
      addTearDown(controller.dispose);
      var currentRoomId = 101;

      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: NsgL10n.localizationsDelegates,
          supportedLocales: NsgL10n.supportedLocales,
          home: StatefulBuilder(
            builder: (context, setState) => Column(
              children: [
                ElevatedButton(
                  onPressed: () => setState(() => currentRoomId = 202),
                  child: const Text('switch_room'),
                ),
                Expanded(
                  child: ChatScreen(
                    roomId: currentRoomId,
                    controllerOverride: controller,
                    roomDetailsOverride: _fakeTeamDetails(
                      currentRoomId,
                      currentRoomId == 101
                          ? 'managed:team'
                          : 'managed:teamCoachPlayers',
                    ),
                    setPresenceOverride:
                        ({currentRoomId, required foreground}) async {},
                  ),
                ),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(sanitizedLog.length, 1);
      expect(sanitizedLog[0]['product_entity_type'], 'managed:team');

      await tester.tap(find.text('switch_room'));
      await tester.pumpAndSettle();
      expect(sanitizedLog.length, 2);
      expect(
        sanitizedLog[1]['product_entity_type'],
        'managed:teamCoachPlayers',
      );
      expect(sanitizedLog.toString().contains('101'), isFalse);
      expect(sanitizedLog.toString().contains('202'), isFalse);
    },
  );

  testWidgets(
    '6) задержанные метаданные: без null на 1-м кадре, защита от позднего ответа, перекрытия и закрытия',
    (tester) async {
      final controller = _fakeController(101, events);
      final disposedController = _fakeController(303, events);
      addTearDown(() async {
        await controller.dispose();
        await disposedController.dispose();
      });

      final room101Completer = Completer<RoomDetails>();
      final room202Completer = Completer<RoomDetails>();
      final room303Completer = Completer<RoomDetails>();
      var currentRoomId = 101;
      late StateSetter updateRoomState;

      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: NsgL10n.localizationsDelegates,
          supportedLocales: NsgL10n.supportedLocales,
          navigatorObservers: [NsgMessenger.routeObserver],
          home: Builder(
            builder: (context) => Stack(
              children: [
                StatefulBuilder(
                  builder: (context, setState) {
                    updateRoomState = setState;
                    return ChatScreen(
                      roomId: currentRoomId,
                      controllerOverride: controller,
                      roomDetailsLoaderOverride: (roomId) {
                        if (roomId == 101) return room101Completer.future;
                        if (roomId == 202) return room202Completer.future;
                        throw StateError('unexpected roomId');
                      },
                      setPresenceOverride:
                          ({currentRoomId, required foreground}) async {},
                    );
                  },
                ),
                Positioned(
                  top: 0,
                  right: 0,
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => Scaffold(
                          appBar: AppBar(),
                          body: const Text('child'),
                        ),
                      ),
                    ),
                    child: const Text('push_child'),
                  ),
                ),
              ],
            ),
          ),
        ),
      );

      // 1-й кадр прошёл до ответа метаданных -> событие с null не уходит.
      await tester.pumpAndSettle();
      expect(sanitizedLog, isEmpty);

      // Смена roomId до ответа 101 и поздний ответ старой комнаты 101 -> молчим.
      updateRoomState(() => currentRoomId = 202);
      await tester.pump();
      room101Completer.complete(_fakeTeamDetails(101, 'managed:team'));
      await tester.pump();
      expect(sanitizedLog, isEmpty);

      // Перекрываем экран дочерним маршрутом; ответ 202 приходит под перекрытием -> молчим.
      await tester.tap(find.text('push_child'));
      await tester.pumpAndSettle();
      expect(find.text('child'), findsOneWidget);
      room202Completer.complete(
        _fakeTeamDetails(202, 'managed:teamCoachPlayers'),
      );
      await tester.pump();
      expect(sanitizedLog, isEmpty);

      // Возврат на экран -> фиксируется актуальный показ 202 с полученным типом.
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(sanitizedLog.length, 1);
      expect(
        sanitizedLog.single['product_entity_type'],
        'managed:teamCoachPlayers',
      );
      expect(sanitizedLog.single['room_type'], 'group');

      // Закрытый экран (dispose) до ответа метаданных -> поздний ответ игнорируется.
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: NsgL10n.localizationsDelegates,
          supportedLocales: NsgL10n.supportedLocales,
          home: ChatScreen(
            roomId: 303,
            controllerOverride: disposedController,
            roomDetailsLoaderOverride: (_) => room303Completer.future,
            setPresenceOverride:
                ({currentRoomId, required foreground}) async {},
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(sanitizedLog.length, 1);

      await tester.pumpWidget(const MaterialApp(home: SizedBox.shrink()));
      room303Completer.complete(_fakeTeamDetails(303, 'managed:team'));
      await tester.pump();
      expect(sanitizedLog.length, 1);
      expect(sanitizedLog.toString().contains('101'), isFalse);
      expect(sanitizedLog.toString().contains('202'), isFalse);
      expect(sanitizedLog.toString().contains('303'), isFalse);
    },
  );
}
