import 'package:flutter/material.dart';
import 'package:profile/core/theme/tokens/colors.dart';

/// Semantic color roles for the "issued credential" design system, registered
/// on [ThemeData] as a [ThemeExtension] so theme switches interpolate smoothly
/// via [AnimatedTheme] instead of snapping on inline `isDark ?` checks.
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.cardSurface,
    required this.cardSurfaceHover,
    required this.modalSurface,
    required this.tonalSurface,
    required this.tonalSurfaceHover,
    required this.border,
    required this.borderStrong,
    required this.divider,
    required this.onSurface,
    required this.mutedText,
    required this.subtleText,
    required this.accentText,
    required this.sequenceLine,
    required this.guillocheRule,
    required this.statusPositive,
  });

  /// Opaque polycarbonate card stock surface.
  final Color cardSurface;

  /// Elevated card surface for hover / active states.
  final Color cardSurfaceHover;

  /// Opaque surface for dialogs, sheets, and full-screen overlays.
  final Color modalSurface;

  /// Quiet borderless surface fill for static tags, inactive pills, and icon wells.
  final Color tonalSurface;

  /// Hover fill for controls sitting on [tonalSurface].
  final Color tonalSurfaceHover;

  /// Rest-state hairline border.
  final Color border;

  /// Stronger border for focused / interactive containers.
  final Color borderStrong;

  /// Structural divider hairline between rows and sections.
  final Color divider;

  /// Primary body text on canvas and cards.
  final Color onSurface;

  /// Secondary supporting copy (>4.5:1 on both canvas and card stock).
  final Color mutedText;

  /// Quiet meta copy (MRZ, timestamps, counters).
  final Color subtleText;

  /// Legible contact-plate gold for interactive text & icons (>5:1).
  final Color accentText;

  /// Guilloche teal for structural timelines, diagrams, and section order.
  final Color sequenceLine;

  /// Softened guilloche teal for credential dividers and column rules.
  final Color guillocheRule;

  /// Live status / positive indicator dot (availability, ok state).
  final Color statusPositive;

  static final AppPalette light = AppPalette(
    cardSurface: AppColors.cardStock,
    cardSurfaceHover: Color.alphaBlend(
        AppColors.gold.withValues(alpha: AppAlpha.hover), AppColors.cardStock),
    modalSurface: AppColors.cardStock,
    tonalSurface: AppColors.ink100,
    tonalSurfaceHover: AppColors.ink200,
    border: AppColors.ink200,
    borderStrong: AppColors.ink300,
    divider: AppColors.ink200.withValues(alpha: 0.72),
    onSurface: AppColors.ink900,
    mutedText: AppColors.ink600,
    subtleText: AppColors.ink500,
    accentText: AppColors.goldDeep,
    sequenceLine: AppColors.tealDeep,
    guillocheRule: AppColors.teal.withValues(alpha: AppAlpha.border),
    statusPositive: AppColors.tealDeep,
  );

  static final AppPalette dark = AppPalette(
    cardSurface: AppColors.darkCard,
    cardSurfaceHover: AppColors.darkCardHover,
    modalSurface: AppColors.darkModal,
    tonalSurface: Colors.white.withValues(alpha: AppAlpha.whisper),
    tonalSurfaceHover: Colors.white.withValues(alpha: AppAlpha.hover),
    border: AppColors.ivory.withValues(alpha: 0.13),
    borderStrong: Colors.white.withValues(alpha: 0.24),
    divider: Colors.white.withValues(alpha: 0.10),
    onSurface: AppColors.ivory,
    mutedText: AppColors.darkSupportingText,
    subtleText: AppColors.darkMetaText,
    accentText: AppColors.goldSoft,
    sequenceLine: AppColors.tealLight,
    guillocheRule: AppColors.tealLight.withValues(alpha: AppAlpha.border),
    statusPositive: AppColors.tealLight,
  );

  /// Resolve from [Theme.of], falling back to the matching brightness preset
  /// in isolated widget tests that build a bare `ThemeData.light/dark()`.
  static AppPalette of(BuildContext context) {
    final ext = Theme.of(context).extension<AppPalette>();
    if (ext != null) return ext;
    return Theme.of(context).brightness == Brightness.dark ? dark : light;
  }

  @override
  AppPalette copyWith({
    Color? cardSurface,
    Color? cardSurfaceHover,
    Color? modalSurface,
    Color? tonalSurface,
    Color? tonalSurfaceHover,
    Color? border,
    Color? borderStrong,
    Color? divider,
    Color? onSurface,
    Color? mutedText,
    Color? subtleText,
    Color? accentText,
    Color? sequenceLine,
    Color? guillocheRule,
    Color? statusPositive,
  }) {
    return AppPalette(
      cardSurface: cardSurface ?? this.cardSurface,
      cardSurfaceHover: cardSurfaceHover ?? this.cardSurfaceHover,
      modalSurface: modalSurface ?? this.modalSurface,
      tonalSurface: tonalSurface ?? this.tonalSurface,
      tonalSurfaceHover: tonalSurfaceHover ?? this.tonalSurfaceHover,
      border: border ?? this.border,
      borderStrong: borderStrong ?? this.borderStrong,
      divider: divider ?? this.divider,
      onSurface: onSurface ?? this.onSurface,
      mutedText: mutedText ?? this.mutedText,
      subtleText: subtleText ?? this.subtleText,
      accentText: accentText ?? this.accentText,
      sequenceLine: sequenceLine ?? this.sequenceLine,
      guillocheRule: guillocheRule ?? this.guillocheRule,
      statusPositive: statusPositive ?? this.statusPositive,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    return AppPalette(
      cardSurface: Color.lerp(cardSurface, other.cardSurface, t)!,
      cardSurfaceHover:
          Color.lerp(cardSurfaceHover, other.cardSurfaceHover, t)!,
      modalSurface: Color.lerp(modalSurface, other.modalSurface, t)!,
      tonalSurface: Color.lerp(tonalSurface, other.tonalSurface, t)!,
      tonalSurfaceHover:
          Color.lerp(tonalSurfaceHover, other.tonalSurfaceHover, t)!,
      border: Color.lerp(border, other.border, t)!,
      borderStrong: Color.lerp(borderStrong, other.borderStrong, t)!,
      divider: Color.lerp(divider, other.divider, t)!,
      onSurface: Color.lerp(onSurface, other.onSurface, t)!,
      mutedText: Color.lerp(mutedText, other.mutedText, t)!,
      subtleText: Color.lerp(subtleText, other.subtleText, t)!,
      accentText: Color.lerp(accentText, other.accentText, t)!,
      sequenceLine: Color.lerp(sequenceLine, other.sequenceLine, t)!,
      guillocheRule: Color.lerp(guillocheRule, other.guillocheRule, t)!,
      statusPositive: Color.lerp(statusPositive, other.statusPositive, t)!,
    );
  }
}
