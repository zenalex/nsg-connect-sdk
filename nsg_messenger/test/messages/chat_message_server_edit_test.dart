/// Issue #238: правка с сервера (`messageUpdated`) пересобирает карточки из
/// нового content-а — лента сразу показывает то же, что после перезагрузки.
library;

import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:nsg_connect_client/nsg_connect_client.dart';
import 'package:nsg_messenger/src/messages/chat_message.dart';

ByteData _content(Map<String, dynamic> map) =>
    ByteData.sublistView(Uint8List.fromList(utf8.encode(jsonEncode(map))));

Map<String, dynamic> _card(String title) => {
  'msgtype': 'nsg.status_card',
  'body': title,
  'nsg.status_card': {'level': 'info', 'title': title},
};

MessengerMessage _msg({required String body, ByteData? content}) =>
    MessengerMessage(
      matrixEventId: 'e-1',
      roomId: 1,
      matrixRoomId: '!r:test',
      senderMessengerUserId: 816,
      senderMatrixUserId: '@bot:test',
      msgType: 'nsg.status_card',
      body: body,
      content: content,
      serverTimestamp: DateTime.utc(2026, 11, 6, 21, 40),
      editedAt: DateTime.utc(2026, 11, 6, 21, 48),
    );

void main() {
  final original = ChatMessage.fromServer(
    _msg(body: 'Проверка', content: _content(_card('Проверка'))),
  );

  test('исходная карточка разобрана', () {
    expect(original.statusCard?.title, 'Проверка');
  });

  test('правка с новой карточкой обновляет карточку', () {
    final edited = original.withServerEdit(
      _msg(
        body: 'Выкатка завершена',
        content: _content(_card('Выкатка завершена')),
      ),
    );
    expect(edited.body, 'Выкатка завершена');
    expect(edited.statusCard?.title, 'Выкатка завершена');
    expect(edited.editedAt, isNotNull);
  });

  test('правка без карточки в content — сообщение становится текстом, '
      'как после перезагрузки', () {
    // Так правит бот выкаток: editMessage меняет только текст, и в
    // m.new_content ключа nsg.status_card нет.
    final edited = original.withServerEdit(
      _msg(
        body: 'Выкатка завершена · 4/4',
        content: _content({'msgtype': 'nsg.status_card', 'body': 'x'}),
      ),
    );
    expect(edited.body, 'Выкатка завершена · 4/4');
    expect(edited.statusCard, isNull);
  });

  test('события без content — карточка остаётся (прежнее поведение)', () {
    final edited = original.withServerEdit(_msg(body: 'новый текст'));
    expect(edited.body, 'новый текст');
    expect(edited.statusCard?.title, 'Проверка');
  });
}
