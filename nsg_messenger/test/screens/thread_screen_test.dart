import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nsg_messenger/src/messages/message_composer.dart';
import 'package:nsg_connect_client/nsg_connect_client.dart';
import 'package:nsg_messenger/src/i18n/generated/nsg_l10n.dart';
import 'package:nsg_messenger/src/messages/chat_message.dart';
import 'package:nsg_messenger/src/messages/messages_controller.dart';
import 'package:nsg_messenger/src/messages/messages_rpc.dart';
import 'package:nsg_messenger/src/rooms/room_summary_tile.dart'
    show registerTimeagoLocales;
import 'package:nsg_messenger/src/screens/chat_screen.dart';
import 'package:nsg_messenger/src/screens/thread_screen.dart';

/// **TASK82**: вход в тред задачи с якоря в чате + сам экран треда.
///
/// Навигация в [ChatScreen] подменяется `openThreadOverride`: настоящий
/// [ThreadScreen] строит СВОЙ контроллер через `MessengerRuntime`, которого
/// в widget-тесте нет. Экран треда проверяем отдельно, с инжектированным
/// контроллером.
const _room = 7;
const _root = 'anchor-event';

MessengerMessage _msg({
  required String eventId,
  String body = 'msg',
  String? threadId,
  int? threadReplyCount,
  int? senderMessengerUserId = 2,
}) => MessengerMessage(
  matrixEventId: eventId,
  roomId: _room,
  matrixRoomId: '!r:t',
  senderMessengerUserId: senderMessengerUserId,
  senderMatrixUserId: '@peer:t',
  msgType: 'm.text',
  body: body,
  serverTimestamp: DateTime.utc(2026, 1, 1, 12),
  threadId: threadId,
  threadReplyCount: threadReplyCount,
);

class _FakeRpc implements MessagesRpc {
  List<MessengerMessage> roomPage = [];
  List<MessengerMessage> threadPage = [];

  /// Аргументы последнего `sendMessage` — по ним проверяем, что отправка
  /// из треда уходит с корнем.
  String? lastSentThreadId;
  String? lastSentBody;

  /// eventId-ы, помеченные прочитанными (авто-markRead при просмотре треда).
  final markReadEvents = <String>[];

  @override
  Future<MessengerMessageListPage> listMessages({
    required int roomId,
    String? fromToken,
    int limit = 50,
  }) async => MessengerMessageListPage(messages: roomPage);

  @override
  Future<MessengerMessageListPage> listThreadMessages({
    required int roomId,
    required String threadRootEventId,
    String? fromToken,
    int limit = 50,
  }) async => MessengerMessageListPage(messages: threadPage);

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
  }) async {
    lastSentThreadId = threadId;
    lastSentBody = body;
    return MessengerMessage(
      matrixEventId: 'sent-$clientTxnId',
      roomId: roomId,
      matrixRoomId: '!r:t',
      senderMessengerUserId: 42,
      senderMatrixUserId: '@self:t',
      msgType: msgType,
      body: body,
      serverTimestamp: DateTime.utc(2026, 1, 1, 13),
      clientTxnId: clientTxnId,
      threadId: threadId,
    );
  }

  @override
  Future<List<MessengerEvent>> listReactions({
    required int roomId,
    required List<String> eventIds,
  }) async => const [];

  @override
  Future<List<MessengerEvent>> listReadReceipts({required int roomId}) async =>
      const [];

  @override
  Future<List<MessengerMessage>> listPinnedMessages({
    required int roomId,
  }) async => const <MessengerMessage>[];

  @override
  Future<bool> isTaskIntegrationAvailable({required int roomId}) async => false;

  @override
  Future<bool> markRead({
    required int roomId,
    required String matrixEventId,
    String? threadRootEventId,
  }) async {
    markReadEvents.add(matrixEventId);
    return true;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  setUpAll(registerTimeagoLocales);

  Widget wrap(Widget child) => MaterialApp(
    locale: const Locale('ru'),
    localizationsDelegates: const [
      NsgL10n.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: NsgL10n.supportedLocales,
    home: child,
  );

  MessagesController make(_FakeRpc rpc, {String? threadRootEventId}) {
    final eventCtrl = StreamController<MessengerEvent>.broadcast();
    final controller = MessagesController(
      roomId: _room,
      rpc: rpc,
      events: eventCtrl.stream,
      selfMessengerUserId: 42,
      selfMatrixUserId: '@self:t',
      threadRootEventId: threadRootEventId,
    );
    addTearDown(() async {
      await controller.dispose();
      await eventCtrl.close();
    });
    return controller;
  }

  testWidgets('ChatScreen: тап по «Обсуждение (N)» на якоре открывает тред', (
    tester,
  ) async {
    final rpc = _FakeRpc()
      ..roomPage = [
        _msg(
          eventId: _root,
          body: 'Задача создана: не грузятся фото',
          threadReplyCount: 2,
        ),
      ];
    final controller = make(rpc);
    ChatMessage? opened;

    await tester.pumpWidget(
      wrap(
        ChatScreen(
          roomId: _room,
          controllerOverride: controller,
          openThreadOverride: (_, anchor) => opened = anchor,
        ),
      ),
    );
    await tester.pump();
    await tester.pump();

    expect(find.byKey(const Key('threadLink')), findsOneWidget);
    await tester.tap(find.byKey(const Key('threadLink')));
    await tester.pump();

    expect(opened?.matrixEventId, _root);
  });

  testWidgets('ChatScreen: у сообщения без треда строки-кнопки нет', (
    tester,
  ) async {
    final rpc = _FakeRpc()..roomPage = [_msg(eventId: 'plain')];
    final controller = make(rpc);

    await tester.pumpWidget(
      wrap(
        ChatScreen(
          roomId: _room,
          controllerOverride: controller,
          openThreadOverride: (_, _) {},
        ),
      ),
    );
    await tester.pump();
    await tester.pump();

    expect(find.byKey(const Key('threadLink')), findsNothing);
  });

  testWidgets('ThreadScreen: лента треда рендерится, шапка = тема задачи', (
    tester,
  ) async {
    final rpc = _FakeRpc()
      ..threadPage = [
        _msg(eventId: 'r1', body: 'починилось?', threadId: _root),
        _msg(eventId: _root, body: 'Задача создана: не грузятся фото'),
      ];
    final controller = make(rpc, threadRootEventId: _root);

    await tester.pumpWidget(
      wrap(
        ThreadScreen(
          roomId: _room,
          threadRootEventId: _root,
          title: 'Не грузятся фото',
          statusLabel: 'В работе',
          controllerOverride: controller,
        ),
      ),
    );
    await tester.pump();
    await tester.pump();

    expect(find.text('Не грузятся фото'), findsOneWidget);
    expect(find.text('В работе'), findsOneWidget);
    expect(find.text('починилось?'), findsOneWidget);
    // Внутри треда ссылка «Обсуждение» на якоре не рисуется — она бы
    // открывала сама себя.
    expect(find.byKey(const Key('threadLink')), findsNothing);
  });

  testWidgets(
    'TASK102: встроенный тред — без своей шапки, лента и композер есть',
    (tester) async {
      final rpc = _FakeRpc()
        ..threadPage = [
          _msg(eventId: 'r1', body: 'посмотрю завтра', threadId: _root),
          _msg(eventId: _root, body: 'FB-641 Не грузятся фото'),
        ];
      final controller = make(rpc, threadRootEventId: _root);

      await tester.pumpWidget(
        wrap(
          ThreadScreen(
            roomId: _room,
            threadRootEventId: _root,
            title: 'Не грузятся фото',
            embedded: true,
            controllerOverride: controller,
          ),
        ),
      );
      await tester.pump();
      await tester.pump();

      expect(find.byType(AppBar), findsNothing);
      expect(find.text('Не грузятся фото'), findsNothing);
      expect(find.text('посмотрю завтра'), findsOneWidget);
      expect(find.byType(MessageComposer), findsOneWidget);
    },
  );

  // ── issue #99: шапка треда должна называть задачу ────────────────────
  //
  // Жалоба владельца: «в комнате-треде обсуждения задачи сверху заголовок
  // „Обсуждение задачи“. Давай туда Задача номер и краткое описание —
  // название как в списке задач». Раньше вход по значку задачи не передавал
  // ничего, и обсуждение открывалось безымянным.

  Future<void> pumpHeader(
    WidgetTester tester, {
    String? title,
    String? taskKey,
    String? statusLabel,
  }) async {
    final rpc = _FakeRpc()..threadPage = [_msg(eventId: _root, body: 'Задача')];
    await tester.pumpWidget(
      wrap(
        ThreadScreen(
          roomId: _room,
          threadRootEventId: _root,
          title: title,
          taskKey: taskKey,
          statusLabel: statusLabel,
          controllerOverride: make(rpc, threadRootEventId: _root),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();
  }

  testWidgets('шапка: название сверху, номер и статус — подзаголовком', (
    tester,
  ) async {
    // Порядок как в списке задач: название главное, номер под ним.
    await pumpHeader(
      tester,
      title: 'Не грузятся фото',
      taskKey: '#99',
      statusLabel: 'В работе',
    );
    expect(find.text('Не грузятся фото'), findsOneWidget);
    expect(find.text('#99 · В работе'), findsOneWidget);
  });

  testWidgets('шапка: без статуса остаётся один номер', (tester) async {
    await pumpHeader(tester, title: 'Не грузятся фото', taskKey: '#99');
    expect(find.text('#99'), findsOneWidget);
  });

  testWidgets('шапка: нет названия — номер идёт в заголовок, а не теряется', (
    tester,
  ) async {
    // У задач до TASK90 заголовок уходил в лог, а не в связь. Номер в шапке
    // лучше безымянного «Обсуждение задачи»: задачу можно назвать вслух и
    // найти в списке.
    await pumpHeader(tester, taskKey: '#99', statusLabel: 'В работе');
    expect(find.text('#99'), findsOneWidget);
    expect(find.text('Обсуждение задачи'), findsNothing);
    // И номер не должен продублироваться в подзаголовке.
    expect(find.text('#99 · В работе'), findsNothing);
    expect(find.text('В работе'), findsOneWidget);
  });

  testWidgets('шапка: совсем ничего не известно — общий заголовок', (
    tester,
  ) async {
    await pumpHeader(tester);
    expect(find.text('Обсуждение задачи'), findsOneWidget);
  });

  testWidgets('ThreadScreen: отправка из композера уходит с threadId', (
    tester,
  ) async {
    final rpc = _FakeRpc()..threadPage = [_msg(eventId: _root, body: 'Задача')];
    final controller = make(rpc, threadRootEventId: _root);

    await tester.pumpWidget(
      wrap(
        ThreadScreen(
          roomId: _room,
          threadRootEventId: _root,
          controllerOverride: controller,
        ),
      ),
    );
    await tester.pump();
    await tester.pump();

    await tester.enterText(find.byType(TextField).first, 'проверил, ок');
    await tester.pump();
    await tester.tap(find.byIcon(Icons.send));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));

    expect(rpc.lastSentBody, 'проверил, ок');
    expect(rpc.lastSentThreadId, _root);
  });

  testWidgets(
    'ThreadScreen: просмотр треда авто-помечает новейшее сообщение прочитанным',
    (tester) async {
      final rpc = _FakeRpc()
        ..threadPage = [
          _msg(eventId: 'r1', body: 'починилось?', threadId: _root),
          _msg(eventId: _root, body: 'Задача создана'),
        ];
      final controller = make(rpc, threadRootEventId: _root);

      await tester.pumpWidget(
        wrap(
          ThreadScreen(
            roomId: _room,
            threadRootEventId: _root,
            controllerOverride: controller,
          ),
        ),
      );
      await tester.pump();
      await tester.pump();
      // До окончания debounce markRead ещё не ушёл.
      expect(rpc.markReadEvents, isEmpty);
      // После debounce (500ms) помечается новейшее реальное сообщение треда.
      await tester.pump(const Duration(milliseconds: 600));
      expect(rpc.markReadEvents, contains('r1'));
    },
  );
}
