import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Colors for the "issued credential" identity: polycarbonate card stock,
/// issuer ink, and the gold of a smart-card contact plate.
///
/// Three hues only. Gold marks what can be tapped (the single accent),
/// guilloche teal draws secondary lines and diagrams, and signal red is
/// for errors. Everything else is the ink ramp.
class AppColors {
  AppColors._();

  /// Contact gold: the one accent. Seeds the theme's primary.
  static const Color seed = gold;

  /// Official LinkedIn corporate brand identity color.
  static const Color linkedIn = Color(0xFF0A66C2);

  // Light canvas: crisp warm gallery ivory stock.
  static const Color paper = Color(0xFFF7F5F0); // warm gallery ivory canvas
  static const Color cardStock = Color(0xFFFFFCF6); // warm ivory card face

  // Dark canvas: velvety midnight sapphire-obsidian with crisp elevation steps.
  static const Color ivory = Color(0xFFF8F6F1);
  static const Color darkSurface = Color(0xFF0D1117);
  static const Color darkSurfaceElevated = Color(0xFF213139);
  static const Color darkCard = Color(0xFF142026);
  static const Color darkCardHover = Color(0xFF1A2B31);

  static const Color darkSupportingText = Color(0xFFCED5DE);
  static const Color darkMetaText = Color(0xFFB4BEC9);

  // Ambient background stage tokens
  static const Color stageLightStart = Color(0xFFFDFCF9);
  static const Color stageLightMid = Color(0xFFF7F5F0);
  static const Color stageLightEnd = Color(0xFFEFECE4);

  static const Color stageDarkStart = Color(0xFF121822);
  static const Color stageDarkMid = Color(0xFF0D1117);
  static const Color stageDarkEnd = Color(0xFF090C11);

  // Contact gold — luminous 18k champagne gold interactive accent.
  static const Color gold = Color(0xFFE7C078);
  static const Color portraitStock = Color(0xFF5D4F44);
  static const Color portraitStockLight = Color(0xFF857566);
  static const Color portraitStockDeep = Color(0xFF1B222C);
  static const Color portraitTrace = Color(0xFFF9DFA8);
  static const Color goldSoft = Color(0xFFF2D291); // on midnight obsidian
  static const Color goldDeep = Color(0xFF825517); // burnished cognac on ivory

  // Guilloche teal — jewel mineral emerald-teal for timelines, diagrams, and live status.
  static const Color teal = Color(0xFF1A8A7B);
  static const Color tealLight =
      Color(0xFF5CD6C0); // luminous emerald on obsidian
  static const Color tealDeep =
      Color(0xFF0D6459); // deep emerald on ivory (6.9:1)

  // Signal red — errors and destructive states only.
  static const Color signal = Color(0xFFC24432);
  static const Color signalLight = Color(0xFFEC9282); // on obsidian surfaces
  static const Color signalDeep = Color(0xFF983222); // text on ivory (6.5:1)

  // Dark bg variants — aliases to the obsidian ramp.
  static const Color darkCanvas = darkSurface;
  static const Color darkNight = ink950;

  // Modal surface — opaque fill for full-screen dialogs.
  static const Color darkModal = Color(0xFF121720);

  // Semantic status tokens. Aliases to the three hues so a rebrand
  // cascades. Use these for indicators instead of raw accents.
  static const Color statusCritical = signal;
  static const Color statusWarn = gold;
  static const Color statusOk = teal;
  static const Color statusInfo = tealLight;

  /// Maps an accent into its accessible deep tone (>5:1 on paper) for
  /// text and icons in light mode.
  static Color toAccessibleLightText(Color color) {
    if (color == gold || color == goldSoft) return goldDeep;
    if (color == teal || color == tealLight) return tealDeep;
    if (color == signal || color == signalLight) return signalDeep;
    // Anything else is deepened just enough rather than passed through.
    return legibleOn(color, ink100, target: 5.0);
  }

  /// Text colour for content sitting on a solid [background]: white when
  /// it clears WCAG AA (4.5:1), otherwise whichever of white and black
  /// reads better.
  static Color onAccent(Color background) {
    final bg = background.withValues(alpha: 1);
    if (contrastRatio(Colors.white, bg) >= 4.5) return Colors.white;
    return contrastRatio(Colors.black, bg) > contrastRatio(Colors.white, bg)
        ? Colors.black
        : Colors.white;
  }

  /// [color] with its lightness moved away from [surface] just far enough
  /// to reach [target] contrast on it; hue and saturation are kept, so the
  /// accent still reads as itself. Unchanged when it already passes.
  static Color legibleOn(Color color, Color surface, {double target = 4.5}) {
    if (contrastRatio(color, surface) >= target) return color;
    final lighten = surface.computeLuminance() < 0.5;
    var hsl = HSLColor.fromColor(color);
    for (var i = 0; i < 100; i++) {
      final next = (hsl.lightness + (lighten ? 0.01 : -0.01)).clamp(0.0, 1.0);
      hsl = hsl.withLightness(next);
      if (contrastRatio(hsl.toColor(), surface) >= target) break;
    }
    return hsl.toColor();
  }

  /// WCAG 2 contrast ratio between two opaque colours (1 to 21).
  static double contrastRatio(Color a, Color b) {
    final la = a.computeLuminance();
    final lb = b.computeLuminance();
    return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
  }

  // Ink ramp: crisp warm ivory at the light end, deep midnight sapphire ink
  // at the dark end.
  static const Color ink50 = Color(0xFFF9F8F4);
  static const Color ink100 = Color(0xFFF0EDE5);
  static const Color ink200 = Color(0xFFE2DFD6);
  static const Color ink300 = Color(0xFFC9C5B9);
  static const Color ink400 = Color(0xFF8B95A5);
  static const Color ink500 = Color(0xFF566377);
  static const Color ink600 = Color(0xFF475569);
  static const Color ink700 = Color(0xFF2C384B);
  static const Color ink800 = Color(0xFF1A2434);
  static const Color ink900 = Color(0xFF111827); // deep midnight ink
  static const Color ink950 = Color(0xFF090C11);

  // Neutral shadow tokens — `shadowSoft` for resting cards,
  // `shadowMedium` under lifted surfaces. Ink-tinted, never coloured.
  static Color shadowSoft = ink950.withValues(alpha: 0.08);
  static Color shadowMedium = ink950.withValues(alpha: 0.18);
  static Color shadowDeep = ink950.withValues(alpha: 0.36);
}

/// Semantic alpha tiers for tinted overlays on any color. Names encode
/// *what the overlay is for*, not the numeric value — so a rebrand can
/// tune the ramp centrally.
///
/// Use as `myColor.withValues(alpha: AppAlpha.hover)`. Fine-tuned outlier
/// values (0.045, 0.72, etc.) that the design deliberately calls for
/// stay inline — the scale is for the common case, not every leaf.
class AppAlpha {
  AppAlpha._();

  /// 0.06 — barely-there rim / hairline fill on a canvas.
  static const double whisper = 0.06;

  /// 0.12 — hover state tint / subtle overlay.
  static const double hover = 0.12;

  /// 0.25 — visible fill / backdrop tint / soft shadow layer.
  static const double fill = 0.25;

  /// 0.35 — border tint / focus ring / mid overlay.
  static const double border = 0.35;

  /// 0.65 — prominent text/icon opacity on a matched surface.
  static const double prominent = 0.65;

  /// 0.88 — near-solid overlay for hero fills / opaque glass.
  static const double solid = 0.88;
}
