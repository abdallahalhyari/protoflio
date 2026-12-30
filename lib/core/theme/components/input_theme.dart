import 'package:flutter/material.dart';
import 'package:profile/core/theme/app_palette.dart';
import 'package:profile/core/theme/tokens.dart';

class AppInputTheme {
  AppInputTheme._();

  static InputDecorationTheme build(ColorScheme scheme, AppPalette palette) {
    final dark = scheme.brightness == Brightness.dark;
    final outline = dark ? AppColors.ink400 : AppColors.ink500;
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppRadius.sm),
      borderSide: BorderSide(color: outline),
    );

    return InputDecorationTheme(
      filled: true,
      fillColor: palette.tonalSurface,
      contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md, vertical: AppSpacing.smd),
      border: border,
      enabledBorder: border,
      focusedBorder: border.copyWith(
        borderSide: BorderSide(color: scheme.primary, width: 2),
      ),
      errorBorder: border.copyWith(borderSide: BorderSide(color: scheme.error)),
      focusedErrorBorder: border.copyWith(
        borderSide: BorderSide(color: scheme.error, width: 2),
      ),
      hintStyle: TextStyle(color: palette.subtleText),
    );
  }
}
