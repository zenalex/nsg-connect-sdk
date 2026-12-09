import 'package:flutter/material.dart';

import 'glass_effects.dart' show kGlassOffBackplate;
import 'overlay_surface.dart' show kOverlayBaseInk;

/// **«Чернила» glass-интерфейса (issue #243).**
///
/// Glass-интерфейс CHATista рисовался под тёмные обои: текст, рамки,
/// стеклянные плашки — это БЕЛЫЙ с разной прозрачностью, и он был зашит
/// прямо в виджеты литералами вида `Color(0x1FFFFFFF)` /
/// `Color(0xF5FFFCF8)`. На белой теме всё это невидимо.
///
/// Здесь один источник для таких цветов. Виджет больше не говорит «белый
/// под 12%», он говорит «чернила под 12%» — `context.glass.ink(0x1F)`, — а
/// тема решает, чем эти чернила являются: в тёмных палитрах это ровно тот
/// же белый (поэтому тёмные темы рисуются бит-в-бит как раньше), в белой —
/// почти чёрный графит.
///
/// Альфа передаётся тем же байтом, что стоял в литерале, — так миграция
/// старого кода механическая и проверяемая глазами: `Color(0x1FFFFFFF)` →
/// `glass.ink(0x1F)`, `Color(0xF5FFFCF8)` → `glass.warm(0xF5)`.
///
/// **Где НЕ использовать.** Всё, что лежит поверх фото/видео/чёрной
/// подложки (галерея, редактор фото, кроп аватара, видео звонка), и текст
/// на цветных бейджах/визитках — там белый означает «контраст к картинке»,
/// а не «цвет текста темы», и остаётся белым в любой теме.
///
/// Тема без этого расширения (сторонний хост, тесты SDK) получает
/// [GlassInk.dark] — то есть прежнее поведение.
@immutable
class GlassInk extends ThemeExtension<GlassInk> {
  const GlassInk({
    required this.brightness,
    required this.inkBase,
    required this.warmBase,
    required this.onInk,
    required this.overlayBase,
    required this.modalSurface,
    required this.offBackplate,
  });

  /// Тёмные glass-палитры: белые чернила — значения, которые раньше были
  /// зашиты в виджетах.
  static const GlassInk dark = GlassInk(
    brightness: Brightness.dark,
    inkBase: Color(0xFFFFFFFF),
    warmBase: Color(0xFFFFFCF8),
    onInk: Color(0xFF1A0F1A),
    overlayBase: kOverlayBaseInk,
    modalSurface: Color(0xFF2A2330),
    offBackplate: kGlassOffBackplate,
  );

  /// Белая тема: графитовые чернила на почти белом фоне, всплывашки —
  /// белые.
  static const GlassInk light = GlassInk(
    brightness: Brightness.light,
    inkBase: Color(0xFF111216),
    warmBase: Color(0xFF111216),
    onInk: Color(0xFFFFFFFF),
    overlayBase: Color(0xFFFFFFFF),
    modalSurface: Color(0xFFFFFFFF),
    offBackplate: Color(0xEBF7F7F9),
  );

  /// Чернила текущей темы; без расширения — [dark] (прежнее поведение).
  static GlassInk of(BuildContext context) =>
      Theme.of(context).extension<GlassInk>() ?? dark;

  final Brightness brightness;

  /// Чистый тон для бывших `Color(0x..FFFFFF)`.
  final Color inkBase;

  /// Тёплый тон для бывших `Color(0x..FFFCF8)` (текст дизайн-системы).
  final Color warmBase;

  /// Цвет поверх сплошных чернил (`ink(0xF2)`-пилюля, активный чип) и
  /// поверх акцента glass-палитр: в тёмных темах — тёмный, в белой —
  /// белый.
  final Color onInk;

  /// Непрозрачная база всплывающих поверхностей (меню, попапы, шторки).
  final Color overlayBase;

  /// Фон диалогов и bottom-sheet'ов по умолчанию (`ThemeData`).
  final Color modalSurface;

  /// Подложка glass-панели, когда блюр выключен (issue #48).
  final Color offBackplate;

  bool get isLight => brightness == Brightness.light;

  /// Чернила с альфой [alpha] (0..255) — замена `Color(0xAAFFFFFF)`.
  Color ink(int alpha) => inkBase.withAlpha(alpha);

  /// Тёплые чернила с альфой [alpha] — замена `Color(0xAAFFFCF8)`.
  Color warm(int alpha) => warmBase.withAlpha(alpha);

  // ─── Именованные токены дизайн-системы (для нового кода) ───

  /// Основной текст (0.96).
  Color get fg => warm(0xF5);

  /// Вторичный текст (0.72).
  Color get fgSoft => warm(0xB8);

  /// Приглушённый текст (0.5).
  Color get fgMuted => warm(0x80);

  /// Самый тусклый текст: плейсхолдеры, время (0.34).
  Color get fgDim => warm(0x57);

  /// Стеклянная плашка (0.10).
  Color get glassBg => ink(0x1A);

  /// Плотная стеклянная плашка (0.18).
  Color get glassBgStrong => ink(0x2E);

  /// Рамка стекла (0.20).
  Color get stroke => ink(0x33);

  /// Фон всплывашки — см. `kOverlaySurface`.
  Color get overlaySurface => overlayBase.withValues(alpha: 0.97);

  /// Фон крупного bottom-sheet'а — см. `kOverlaySheetSurface`.
  Color get overlaySheetSurface => overlayBase.withValues(alpha: 0.96);

  @override
  GlassInk copyWith({
    Brightness? brightness,
    Color? inkBase,
    Color? warmBase,
    Color? onInk,
    Color? overlayBase,
    Color? modalSurface,
    Color? offBackplate,
  }) => GlassInk(
    brightness: brightness ?? this.brightness,
    inkBase: inkBase ?? this.inkBase,
    warmBase: warmBase ?? this.warmBase,
    onInk: onInk ?? this.onInk,
    overlayBase: overlayBase ?? this.overlayBase,
    modalSurface: modalSurface ?? this.modalSurface,
    offBackplate: offBackplate ?? this.offBackplate,
  );

  @override
  GlassInk lerp(covariant GlassInk? other, double t) {
    if (other == null) return this;
    return GlassInk(
      brightness: t < 0.5 ? brightness : other.brightness,
      inkBase: Color.lerp(inkBase, other.inkBase, t)!,
      warmBase: Color.lerp(warmBase, other.warmBase, t)!,
      onInk: Color.lerp(onInk, other.onInk, t)!,
      overlayBase: Color.lerp(overlayBase, other.overlayBase, t)!,
      modalSurface: Color.lerp(modalSurface, other.modalSurface, t)!,
      offBackplate: Color.lerp(offBackplate, other.offBackplate, t)!,
    );
  }
}

/// `context.glass.ink(0x1F)` — короткий доступ к [GlassInk] темы.
extension GlassInkContext on BuildContext {
  GlassInk get glass => GlassInk.of(this);
}
