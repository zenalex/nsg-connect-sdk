/// **Issue #243**: белая тема и «чернила» glass-интерфейса.
///
/// Что защищаем:
///   * тёмные glass-темы рисуются РОВНО как до введения [GlassInk]:
///     `ink(0x1F)` — это прежний `Color(0x1FFFFFFF)`, всплывашки — прежний
///     `kOverlaySurface`, подложка off-режима — прежний `kGlassOffBackplate`;
///   * тема без расширения (сторонний хост, тесты) получает тёмные чернила;
///   * белая тема светлая и читается: текст, акцент, пузыри.
library;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nsg_messenger/nsg_messenger.dart';
import 'package:nsg_messenger/src/theme/highlight_surface.dart';

void main() {
  group('тёмные чернила = прежние литералы', () {
    const g = GlassInk.dark;

    test('ink/warm дают те же цвета, что были зашиты', () {
      expect(g.ink(0x1F), const Color(0x1FFFFFFF));
      expect(g.ink(0x14), const Color(0x14FFFFFF));
      expect(g.warm(0xF5), const Color(0xF5FFFCF8));
      expect(g.warm(0xB8), const Color(0xB8FFFCF8));
      expect(g.onInk, const Color(0xFF1A0F1A));
    });

    test('всплывашки и подложка — прежние константы', () {
      expect(g.overlaySurface, kOverlaySurface);
      expect(g.overlaySheetSurface, kOverlaySheetSurface);
      expect(g.offBackplate, kGlassOffBackplate);
    });

    test('все тёмные glass-темы несут тёмные чернила', () {
      for (final t in [
        ChatistaTheme.glassSunset(),
        ChatistaTheme.glassOceanic(),
        ChatistaTheme.glassAurora(),
        ChatistaTheme.glassEmber(),
        ChatistaTheme.glassMidnight(),
      ]) {
        expect(t.glassInk, GlassInk.dark);
        expect(t.colorScheme!.brightness, Brightness.dark);
      }
    });
  });

  testWidgets('без расширения в теме — тёмные чернила', (tester) async {
    late GlassInk got;
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(brightness: Brightness.light),
        home: Builder(
          builder: (context) {
            got = context.glass;
            return const SizedBox();
          },
        ),
      ),
    );
    expect(got, same(GlassInk.dark));
  });

  testWidgets('MessengerThemeScope проносит чернила темы', (tester) async {
    late GlassInk got;
    await tester.pumpWidget(
      MaterialApp(
        home: MessengerThemeScope(
          theme: ChatistaTheme.glassPaper(),
          child: Builder(
            builder: (context) {
              got = context.glass;
              return const SizedBox();
            },
          ),
        ),
      ),
    );
    expect(got.isLight, isTrue);
  });

  group('белая тема читается', () {
    final theme = ChatistaTheme.glassPaper();
    final cs = theme.colorScheme!;
    const g = GlassInk.light;
    // Фон белой палитры (GlassBackground, GlassPalette.paper).
    const bg = Color(0xFFF2F2F4);
    Color on(Color c, Color under) => Color.alphaBlend(c, under);

    test('светлая схема и светлые чернила', () {
      expect(cs.brightness, Brightness.light);
      expect(theme.glassInk, same(g));
    });

    test('текст на фоне: основной ≥ 7, приглушённый ≥ 3', () {
      expect(contrastRatio(on(g.fg, bg), bg), greaterThanOrEqualTo(7));
      expect(contrastRatio(on(cs.onSurface, bg), bg), greaterThanOrEqualTo(7));
      expect(contrastRatio(on(g.fgMuted, bg), bg), greaterThanOrEqualTo(3));
    });

    test('текст на акценте читается', () {
      expect(contrastRatio(cs.onPrimary, cs.primary), greaterThanOrEqualTo(7));
      expect(
        contrastRatio(g.onInk, on(g.ink(0xD9), bg)),
        greaterThanOrEqualTo(7),
      );
    });

    test('пузыри отличимы от фона и с тёмным текстом', () {
      final tokens = theme.bubbleTokens!;
      final peer = tokens.peerBubble!;
      final own = on(cs.primaryContainer, tokens.bubbleInk!);
      expect(peer, isNot(bg));
      expect(own, isNot(bg));
      expect(own, isNot(peer));
      expect(
        contrastRatio(on(cs.onSurface, peer), peer),
        greaterThanOrEqualTo(7),
      );
      expect(
        contrastRatio(on(cs.onPrimaryContainer, own), own),
        greaterThanOrEqualTo(7),
      );
    });

    test('снекбар — тёмная плашка со светлым текстом', () {
      expect(
        contrastRatio(
          on(cs.onInverseSurface, cs.inverseSurface),
          cs.inverseSurface,
        ),
        greaterThanOrEqualTo(7),
      );
    });
  });
}
