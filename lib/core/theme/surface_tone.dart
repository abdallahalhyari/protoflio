import 'package:flutter/material.dart';

import 'package:profile/core/theme/app_palette.dart';
import 'package:profile/core/theme/tokens.dart';

/// Extension on [BuildContext] exposing the semantic design-system palette
/// ([AppPalette]) and composite surface/chrome recipes.
///
/// Backed by the [AppPalette] `ThemeExtension` registered on [AppTheme], so
/// dark/light switches interpolate smoothly through [AnimatedTheme].
extension SurfaceTone on BuildContext {
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;

  /// Semantic palette registered on the active [ThemeData].
  AppPalette get palette => AppPalette.of(this);

  Color get glassSurface => Theme.of(this).scaffoldBackgroundColor;
  Color get glassRaised =>
      isDarkMode ? AppColors.darkSurfaceElevated : palette.cardSurface;

  /// Rest-state hairline border on any surface.
  Color get glassBorder => palette.border;

  /// Focused / hovered border — a step brighter than [glassBorder].
  Color get glassBorderStrong => palette.borderStrong;

  /// Solid polycarbonate card stock fill for content cards across all sections.
  Color get cardGlass => palette.cardSurface;

  /// Hover / active state for [cardGlass] — slightly lifted surface step.
  Color get cardGlassHover => palette.cardSurfaceHover;

  /// Solid modal / dialog fill.
  Color get modalSurface => palette.modalSurface;

  /// Quiet borderless surface fill for static tags, inactive pills, and icon wells.
  Color get tonalSurface => palette.tonalSurface;

  /// Interactive hover fill for controls sitting on [tonalSurface].
  Color get tonalSurfaceHover => palette.tonalSurfaceHover;

  /// Primary body text on the current canvas.
  Color get onSurface => palette.onSurface;

  /// Muted supporting text (>4.5:1 on both canvas and card stock).
  Color get mutedText => palette.mutedText;

  /// Quiet meta copy (MRZ, timestamps, counters).
  Color get subtleText => palette.subtleText;

  /// Structural divider hairline between rows / puck separators.
  Color get divider => palette.divider;

  /// Legible contact-plate gold for interactive text and icons (>5:1).
  Color get accentText => palette.accentText;

  /// Guilloche platinum & graphite for structural timelines, diagrams, and active indicators.
  Color get sequenceLine => palette.sequenceLine;

  /// Softened guilloche rule for credential dividers and section breaks.
  Color get guillocheRule => palette.guillocheRule;

  /// Positive / live availability dot color.
  Color get statusPositive => palette.statusPositive;

  /// [color] as legible text: its accessible deep counterpart in light
  /// mode; in dark mode lifted just enough to clear 6:1 on the card surface.
  Color adaptiveAccentText(Color color) => isDarkMode
      ? AppColors.legibleOn(color, AppColors.darkCard, target: 6.0)
      : AppColors.toAccessibleLightText(color);

  // ---------------------------------------------------------------------------
  // Case Study Companion & Progress Indicators
  // ---------------------------------------------------------------------------

  Color get progressTrack => isDarkMode
      ? Colors.white.withValues(alpha: AppAlpha.whisper)
      : Colors.black.withValues(alpha: 0.05);

  Color get dockSurface => palette.modalSurface;

  Color get dockBorder => glassBorder;

  List<BoxShadow> get dockShadows => AppElevation.modal(isDarkMode);

  Color railDot(Color color) =>
      color.withValues(alpha: isDarkMode ? 0.58 : 0.65);

  // ---------------------------------------------------------------------------
  // Card & Container Decoration Helpers
  // ---------------------------------------------------------------------------

  /// Opaque card surface with an elevated hover state.
  BoxDecoration elevatedStockDecoration({
    double radius = AppRadius.container,
    bool active = false,
    bool showBorder = true,
    Color? borderColor,
    double borderWidth = 1.0,
  }) {
    return BoxDecoration(
      color: active ? cardGlassHover : cardGlass,
      borderRadius: BorderRadius.circular(radius),
      border: showBorder
          ? Border.all(color: borderColor ?? glassBorder, width: borderWidth)
          : null,
      boxShadow: active
          ? AppElevation.lifted(isDarkMode)
          : (isDarkMode
              ? AppElevation.floating(true)
              : AppElevation.subtle(false)),
    );
  }

  /// Elevated dialog / sheet container surface with modal border and shadow.
  BoxDecoration modalCardDecoration({
    double radius = AppRadius.container,
    bool strongBorder = false,
  }) {
    return BoxDecoration(
      color: modalSurface,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: strongBorder ? glassBorderStrong : glassBorder),
      boxShadow: AppElevation.modal(isDarkMode),
    );
  }

  /// Shared compact secondary `OutlinedButton` style for utility actions.
  ButtonStyle tonalButtonStyle() {
    return OutlinedButton.styleFrom(
      minimumSize: const Size(0, 44),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      backgroundColor: tonalSurface,
      foregroundColor: onSurface,
      side: BorderSide(color: glassBorder),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.control),
      ),
      textStyle: const TextStyle(
        fontSize: AppTypography.body,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
