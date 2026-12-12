import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nsg_connect_client/nsg_connect_client.dart';
import 'package:nsg_messenger/src/rooms/member_labels.dart';

/// **#5663**: индекс участников с подписями комнаты.
void main() {
  RoomParticipant participant(int id, String mxid, {String? label}) =>
      RoomParticipant(
        messengerUserId: id,
        matrixUserId: mxid,
        displayName: 'User $id',
        role: RoomMemberRole.member,
        memberLabel: label,
      );

  RoomDetails details({
    required List<RoomParticipant> participants,
    List<RoomMemberLabel>? labels,
  }) => RoomDetails(
    id: 1,
    matrixRoomId: '!r:t',
    unreadCount: 0,
    archived: false,
    muted: false,
    roomType: RoomType.productRoom,
    participants: participants,
    totalParticipants: participants.length,
    memberLabels: labels,
    viewerRole: RoomMemberRole.member,
    canEscalateSupport: false,
  );

  test('без подписей — тот же индекс, что до #5663', () {
    final d = details(participants: [participant(1, '@a:t')]);
    final map = withMemberLabels(d);
    expect(map.keys, ['@a:t']);
    expect(map['@a:t'], same(d.participants.single));
    expect(hasMemberLabels(d), isFalse);
  });

  test('memberLabels дополняют превью и подписывают авторов вне его', () {
    final d = details(
      participants: [participant(1, '@a:t')],
      labels: [
        RoomMemberLabel(
          messengerUserId: 1,
          matrixUserId: '@a:t',
          label: 'Тренер',
        ),
        RoomMemberLabel(
          messengerUserId: 2,
          matrixUserId: '@b:t',
          label: 'Родитель игрока Y',
        ),
        RoomMemberLabel(messengerUserId: 3, matrixUserId: '@c:t', label: '  '),
      ],
    );
    final map = withMemberLabels(d);
    expect(map['@a:t']!.displayName, 'User 1');
    expect(map['@a:t']!.memberLabel, 'Тренер');
    expect(map['@b:t']!.memberLabel, 'Родитель игрока Y');
    expect(map['@b:t']!.displayName, isNull);
    expect(map['@b:t']!.participantKind, isNull);
    expect(map.containsKey('@c:t'), isFalse);
    expect(hasMemberLabels(d), isTrue);
  });

  test('подпись участника превью без memberLabels тоже видна', () {
    final d = details(participants: [participant(1, '@a:t', label: ' Игрок ')]);
    expect(visibleMemberLabel(withMemberLabels(d)['@a:t']), 'Игрок');
    expect(hasMemberLabels(d), isTrue);
    expect(visibleMemberLabel(participant(2, '@x:t', label: '')), isNull);
    expect(visibleMemberLabel(null), isNull);
  });

  group('CoalescedTrigger', () {
    test('a burst of label events gives a single refetch', () {
      fakeAsync((async) {
        var runs = 0;
        final trigger = CoalescedTrigger(() => runs++);
        for (var i = 0; i < 30; i++) {
          trigger.hit();
          async.elapse(const Duration(milliseconds: 50));
        }
        expect(runs, 0);
        async.elapse(const Duration(milliseconds: 400));
        expect(runs, 1);
        trigger.hit();
        async.elapse(const Duration(milliseconds: 400));
        expect(runs, 2);
      });
    });
    test('cancel drops the pending refetch', () {
      fakeAsync((async) {
        var runs = 0;
        final trigger = CoalescedTrigger(() => runs++)..hit();
        trigger.cancel();
        async.elapse(const Duration(seconds: 1));
        expect(runs, 0);
      });
    });
  });
}
