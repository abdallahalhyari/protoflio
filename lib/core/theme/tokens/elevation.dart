import 'package:flutter/material.dart';
import 'package:profile/core/theme/tokens/colors.dart';

/// Elevation & shadow scale — ink-tinted, never coloured.
///
/// Resting cards sit flat or with [subtle]; floating chrome (docks, bars)
/// takes [floating]; overlays (dialogs, bottom sheets) take [modal].
class AppElevation {
  AppElevation._();

  static const List<BoxShadow> none = [];

  /// Minimal separation for resting elevated cards on light stock.
  static List<BoxShadow> subtle(bool isDark) => isDark
      ? const []
      : [
          BoxShadow(
            color: AppColors.shadowSoft,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ];

  /// Floating chrome (top nav dock, reading dock, toast banners).
  static List<BoxShadow> floating(bool isDark) => [
        BoxShadow(
          color: isDark ? AppColors.shadowMedium : AppColors.shadowSoft,
          blurRadius: 16,
          offset: const Offset(0, 4),
        ),
      ];

  /// Elevated cards on hover / active selection.
  static List<BoxShadow> lifted(bool isDark) => [
        BoxShadow(
          color: isDark ? AppColors.shadowDeep : AppColors.shadowMedium,
          blurRadius: 18,
          offset: const Offset(0, 6),
        ),
      ];

  /// Modal dialogs and bottom sheets.
  static List<BoxShadow> modal(bool isDark) => [
        BoxShadow(
          color: isDark ? AppColors.shadowDeep : AppColors.shadowMedium,
          blurRadius: 24,
          offset: const Offset(0, 8),
        ),
      ];

  /// Upward shadow for anchored bottom sheets.
  static List<BoxShadow> sheet(bool isDark) => [
        BoxShadow(
          color: isDark ? AppColors.shadowDeep : AppColors.shadowMedium,
          blurRadius: 28,
          offset: const Offset(0, -6),
        ),
      ];
}
