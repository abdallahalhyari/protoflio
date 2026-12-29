import 'package:flutter/foundation.dart' show kIsWeb;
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

  /// Translucent glass surface for floating toolbars — top nav pill,
  /// mobile app bar, folio bar, pager pill. Slightly opaque so text
  /// stays legible over any canvas.
  Color get glassSurface {
    final unblurred = kIsWeb || AppMedia.reduceBlur(this);
    return isDarkMode
        ? AppColors.darkSurface.withValues(alpha: unblurred ? 1.0 : 0.92)
        : Theme.of(this)
            .scaffoldBackgroundColor
            .withValues(alpha: unblurred ? 1.0 : 0.96);
  }

  /// Slightly denser glass — used for raised toggles (theme puck,
  /// audio puck) that sit on top of `glassSurface` panels.
  Color get glassRaised => isDarkMode
      ? AppColors.darkSurfaceElevated.withValues(alpha: 0.92)
      : Theme.of(this).scaffoldBackgroundColor.withValues(alpha: 0.98);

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

  /// Guilloche teal for structural timelines, diagrams, and active indicators.
  Color get sequenceLine => palette.sequenceLine;

  /// Softened guilloche teal for credential dividers and section breaks.
  Color get guillocheRule => palette.guillocheRule;

  /// Positive / live availability dot color.
  Color get statusPositive => palette.statusPositive;

  /// Signature accent used for the resume-download CTA.
  Color get resumeAccent => palette.accentText;

  /// Border for the resume CTA.
  Color get resumeBorder => isDarkMode ? AppColors.goldSoft : AppColors.gold;

  /// Semantic accessible accent text colors (>4.5:1 contrast in both modes)
  Color get amberText => palette.accentText;
  Color get greenText => palette.sequenceLine;
  Color get indigoText => palette.sequenceLine;

  /// [color] as legible text: its accessible deep counterpart in light
  /// mode; in dark mode lifted just enough to clear 6:1 on the card surface.
  Color adaptiveAccentText(Color color) => isDarkMode
      ? AppColors.legibleOn(color, AppColors.darkCard, target: 6.0)
      : AppColors.toAccessibleLightText(color);

  // ---------------------------------------------------------------------------
  // Top Nav & Chip Helpers
  // ---------------------------------------------------------------------------

  Color get navDivider => isDarkMode
      ? Colors.white.withValues(alpha: 0.24)
      : Colors.black.withValues(alpha: 0.12);

  Color navSurfaceBorder(Color accent) =>
      accent.withValues(alpha: isDarkMode ? 0.35 : 0.22);

  /// Resting lift for floating chrome. Ink-tinted, never coloured.
  List<BoxShadow> ambientGlow(Color accent) =>
      AppElevation.floating(isDarkMode);

  Color activeChipSurface(Color accent) =>
      accent.withValues(alpha: isDarkMode ? 0.24 : 0.14);

  Color hoverChipSurface(Color accent) =>
      accent.withValues(alpha: isDarkMode ? 0.08 : 0.06);

  Color activeChipBorder(Color accent) =>
      accent.withValues(alpha: isDarkMode ? 0.55 : 0.40);

  /// Chips sit flat on the page; state shows in fill and border.
  List<BoxShadow> activeChipShadow(Color accent) => AppElevation.none;

  List<BoxShadow> hoverChipShadow(Color accent) => AppElevation.none;

  // ---------------------------------------------------------------------------
  // Case Study Companion & Progress Indicators
  // ---------------------------------------------------------------------------

  Color get progressTrack => isDarkMode
      ? Colors.white.withValues(alpha: AppAlpha.whisper)
      : Colors.black.withValues(alpha: 0.05);

  Color glowAccent(Color accent) =>
      accent.withValues(alpha: isDarkMode ? 0.8 : 0.6);

  Color glowSecondary(Color accent) =>
      accent.withValues(alpha: isDarkMode ? 0.6 : 0.4);

  Color get dockSurface {
    final unblurred = kIsWeb || AppMedia.reduceBlur(this);
    return isDarkMode
        ? AppColors.darkCanvas.withValues(alpha: unblurred ? 1.0 : 0.98)
        : Colors.white.withValues(alpha: unblurred ? 1.0 : 0.98);
  }

  Color get dockBorder => glassBorder;

  List<BoxShadow> get dockShadows => AppElevation.modal(isDarkMode);

  Color railDot(Color color) =>
      color.withValues(alpha: isDarkMode ? 0.58 : 0.65);

  // ---------------------------------------------------------------------------
  // Card & Container Decoration Helpers
  // ---------------------------------------------------------------------------

  /// The card recipe: an opaque card-stock fill, a hairline border that
  /// takes the accent on hover/selection, and a soft ink shadow when
  /// lifted. No coloured glow.
  BoxDecoration cardDecoration({
    Color? accent,
    bool isHovered = false,
    bool isSelected = false,
    double radius = AppRadius.card,
    Color? customFill,
    List<BoxShadow>? shadows,
  }) {
    final active = isHovered || isSelected;
    final fill = customFill ?? (active ? cardGlassHover : cardGlass);
    final borderColor = active
        ? (accent ?? Theme.of(this).colorScheme.primary)
            .withValues(alpha: isSelected ? 0.9 : 0.6)
        : glassBorder;

    final defaultShadows = active
        ? AppElevation.lifted(isDarkMode)
        : AppElevation.subtle(isDarkMode);

    return BoxDecoration(
      color: fill,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(
        color: borderColor,
        width: isSelected ? 1.5 : 1.0,
      ),
      boxShadow: shadows ?? defaultShadows,
    );
  }

  /// Editorial polycarbonate stock card surface with subtle top sheen in dark
  /// mode and floating/subtle ink elevation.
  BoxDecoration elevatedStockDecoration({
    double radius = AppRadius.container,
    double gradientStop = 0.5,
    bool active = false,
    bool showBorder = true,
    Color? borderColor,
    double borderWidth = 1.0,
  }) {
    return BoxDecoration(
      color: cardGlass,
      gradient: isDarkMode
          ? LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: const [AppColors.darkCardHover, AppColors.darkCard],
              stops: [0.0, gradientStop],
            )
          : null,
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
