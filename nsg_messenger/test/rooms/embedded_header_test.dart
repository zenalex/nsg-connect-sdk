import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nsg_messenger/nsg_messenger.dart';

void main() {
  testWidgets('embedded section replaces only the selected chat rows', (
    tester,
  ) async {
    await NsgMessenger.initDemo(
      rooms: [
        DemoRoomFixture(id: 1, name: 'Team room'),
        DemoRoomFixture(id: 2, name: 'Personal room'),
      ],
    );
    addTearDown(NsgMessenger.dispose);
    final showSection = ValueNotifier(true);
    addTearDown(showSection.dispose);

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: NsgL10n.localizationsDelegates,
        supportedLocales: NsgL10n.supportedLocales,
        home: ValueListenableBuilder<bool>(
          valueListenable: showSection,
          builder: (_, enabled, _) => NsgMessenger.chatsListView(
            embeddedHeaderBuilder: !enabled
                ? null
                : (_, rooms) {
                    final ids = rooms
                        .where((room) => room.id == 1)
                        .map((room) => room.id)
                        .toSet();
                    return (
                      header: Text(ids.isEmpty ? '' : 'Team room'),
                      roomIds: ids,
                    );
                  },
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Team room'), findsOneWidget);
    expect(find.text('Personal room'), findsOneWidget);

    showSection.value = false;
    await tester.pumpAndSettle();
    expect(find.text('Team room'), findsOneWidget);
    expect(find.text('Personal room'), findsOneWidget);
  });
}
