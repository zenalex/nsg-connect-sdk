import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:nsg_connect_client/nsg_connect_client.dart'
    show Client, Protocol;
import 'package:nsg_messenger/nsg_messenger.dart';

const legacyRoom = <String, dynamic>{
  'id': 42,
  'name': 'Support',
  'unreadCount': 3,
  'archived': false,
  'muted': false,
  'roomType': 'support',
};

void main() {
  test('legacy room page remains usable and does not offer a reply', () async {
    final client = _LegacyClient();
    final page = await client.messenger.listRoomsPage(limit: 50);

    expect(page.nextCursor, 'old-cursor');
    final room = page.rooms.single;
    expect(room.id, 42);
    expect(room.unreadCount, 3);
    expect(room.managedFeedbackId, isNull);
    expect(room.managedThreadRootEventId, isNull);
    expect(NsgMessenger.scopedAppealIdForRoom(room), isNull);
    expect(client.calls, ['messenger.listRoomsPage']);
  });

  test('a room offers a reply only with both server markers', () {
    final room = RoomSummary.fromJson({
      ...legacyRoom,
      'managedFeedbackId': 'appeal-123',
      'managedThreadRootEventId': r'$organizer-root',
    });
    expect(NsgMessenger.scopedAppealIdForRoom(room), 'appeal-123');
    expect(
      RoomSummary.fromJson(room.toJson()).managedThreadRootEventId,
      r'$organizer-root',
    );
    expect(
      NsgMessenger.scopedAppealIdForRoom(
        room.copyWith(managedThreadRootEventId: null),
      ),
      isNull,
    );
    expect(
      NsgMessenger.scopedAppealIdForRoom(room.copyWith(managedFeedbackId: '')),
      isNull,
    );
  });

  test('scoped RPCs use authenticated calls and keep wire arguments', () async {
    final client = _ScopedClient();
    final thread = await client.scopedAppeal.read(appealId: 'appeal-123');
    expect(thread.truncated, isTrue);
    expect(thread.messages.single.eventId, r'$source-root');
    expect(
      await client.scopedAppeal.reply(
        appealId: 'appeal-123',
        text: 'Reply',
        clientRequestId: 'request-1',
      ),
      r'$reply',
    );
    final file = await client.scopedAppeal.downloadAttachment(
      appealId: 'appeal-123',
      eventId: r'$source-root',
    );
    expect(file.contentType, 'text/plain');
    expect(file.bytes.getUint8(0), 42);
  });
}

class _LegacyClient extends Client {
  _LegacyClient() : super('http://localhost/');

  final calls = <String>[];

  @override
  Future<T> callServerEndpoint<T>(
    String endpoint,
    String method,
    Map<String, dynamic> args, {
    bool authenticated = true,
  }) async {
    calls.add('$endpoint.$method');
    expect(calls.single, 'messenger.listRoomsPage');
    return Protocol().deserialize<T>({
      'rooms': [legacyRoom],
      'nextCursor': 'old-cursor',
    });
  }
}

class _ScopedClient extends Client {
  _ScopedClient() : super('http://localhost/');

  @override
  Future<T> callServerEndpoint<T>(
    String endpoint,
    String method,
    Map<String, dynamic> args, {
    bool authenticated = true,
  }) async {
    expect(endpoint, 'scopedAppeal');
    expect(authenticated, isTrue);
    expect(args['appealId'], 'appeal-123');
    switch (method) {
      case 'read':
        expect(args.keys, ['appealId']);
        return Protocol().deserialize<T>({
          'messages': [
            {
              'eventId': r'$source-root',
              'body': 'Question',
              'senderLabel': 'Requester',
              'timestamp': '2026-12-30T09:00:00.000Z',
            },
          ],
          'truncated': true,
        });
      case 'reply':
        expect(args, {
          'appealId': 'appeal-123',
          'text': 'Reply',
          'clientRequestId': 'request-1',
        });
        return r'$reply' as T;
      case 'downloadAttachment':
        expect(args['eventId'], r'$source-root');
        return AttachmentBytes(
              bytes: ByteData(1)..setUint8(0, 42),
              contentType: 'text/plain',
            )
            as T;
      default:
        throw StateError('Unexpected RPC $method');
    }
  }
}
