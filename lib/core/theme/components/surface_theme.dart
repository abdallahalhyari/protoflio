import 'package:flutter/material.dart';
import 'package:profile/core/theme/app_palette.dart';
import 'package:profile/core/theme/tokens.dart';

class AppSurfaceTheme {
  AppSurfaceTheme._();

  static CardThemeData card(Color cardColor, Color borderColor, bool isDark) {
    return CardThemeData(
      color: cardColor,
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.container),
        side: BorderSide(color: borderColor),
      ),
    );
  }

  static DialogThemeData dialog(
      Color modalColor, Color borderColor, bool isDark) {
    return DialogThemeData(
      backgroundColor: modalColor,
      elevation: isDark ? 0 : 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.container),
        side: BorderSide(color: borderColor),
      ),
    );
  }

  static BottomSheetThemeData bottomSheet(Color modalColor, bool isDark) {
    return BottomSheetThemeData(
      backgroundColor: modalColor,
      elevation: isDark ? 0 : 8,
      shape: const RoundedRectangleBorder(
        borderRadius:
            BorderRadius.vertical(top: Radius.circular(AppRadius.container)),
      ),
    );
  }

  static MenuThemeData menu(Color modalColor, Color borderColor, bool isDark) {
    return MenuThemeData(
      style: MenuStyle(
        backgroundColor: WidgetStatePropertyAll(modalColor),
        surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
        elevation: WidgetStatePropertyAll(isDark ? 0 : 8),
        padding: const WidgetStatePropertyAll(
          EdgeInsets.symmetric(vertical: AppSpacing.xs),
        ),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.md),
            side: BorderSide(color: borderColor),
          ),
        ),
      ),
    );
  }

  static MenuButtonThemeData menuButton(
      AppPalette palette, ColorScheme scheme) {
    return MenuButtonThemeData(
      style: ButtonStyle(
        foregroundColor: WidgetStatePropertyAll(palette.onSurface),
        iconColor: WidgetStatePropertyAll(palette.mutedText),
        overlayColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.hovered) ||
              states.contains(WidgetState.focused)) {
            return palette.tonalSurfaceHover;
          }
          return null;
        }),
        padding: const WidgetStatePropertyAll(
          EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.smd,
          ),
        ),
      ),
    );
  }

  static ChipThemeData chip(TextTheme textTheme, AppPalette palette) {
    return ChipThemeData(
      backgroundColor: palette.tonalSurface,
      side: BorderSide.none,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.chip),
      ),
      labelStyle: textTheme.labelMedium?.copyWith(color: palette.mutedText),
    );
  }

  static TooltipThemeData tooltip(AppPalette palette, bool isDark) {
    return TooltipThemeData(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurfaceElevated : AppColors.ink900,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        border: isDark ? Border.all(color: palette.borderStrong) : null,
      ),
      textStyle: const TextStyle(
        color: Colors.white,
        fontSize: AppTypography.label,
        fontWeight: FontWeight.w500,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.smd,
        vertical: AppSpacing.xs + 2,
      ),
    );
  }
}
