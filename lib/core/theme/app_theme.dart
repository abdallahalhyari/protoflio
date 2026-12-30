import 'package:flutter/material.dart';
import 'package:profile/core/theme/app_palette.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/core/theme/components/button_theme.dart';
import 'package:profile/core/theme/components/input_theme.dart';
import 'package:profile/core/theme/components/surface_theme.dart';
import 'package:profile/core/theme/components/text_theme.dart';

/// App-wide light + dark ThemeData composed from tokens in [tokens.dart].
class AppTheme {
  AppTheme._();

  static final ThemeData _light = _build(Brightness.light);
  static final ThemeData _dark = _build(Brightness.dark);

  static ThemeData light() => _light;
  static ThemeData dark() => _dark;

  static ThemeData _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final palette = isDark ? AppPalette.dark : AppPalette.light;
    final canvas = isDark ? AppColors.darkSurface : AppColors.paper;
    final error = isDark ? AppColors.signalLight : AppColors.signalDeep;

    // Build controls from the same roles used by portfolio widgets.
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.seed,
      brightness: brightness,
    ).copyWith(
      primary: palette.accentText,
      onPrimary: AppColors.onAccent(palette.accentText),
      secondary: palette.sequenceLine,
      onSecondary: AppColors.onAccent(palette.sequenceLine),
      secondaryContainer: Color.alphaBlend(
        palette.sequenceLine.withValues(alpha: AppAlpha.hover),
        palette.cardSurface,
      ),
      onSecondaryContainer: palette.sequenceLine,
      error: error,
      onError: AppColors.onAccent(error),
      surface: canvas,
      onSurface: palette.onSurface,
      surfaceTint: palette.accentText,
      surfaceContainer: palette.cardSurface,
      surfaceContainerHigh:
          isDark ? AppColors.darkSurfaceElevated : AppColors.ink50,
    );

    final textTheme = AppTextTheme.build(scheme, isDark);
    final buttonStyle = AppButtonTheme.style(scheme);

    return ThemeData(
      useMaterial3: true,
      fontFamily: AppTypography.bodyFont,
      colorScheme: scheme,
      extensions: [palette],
      scaffoldBackgroundColor: canvas,
      focusColor: scheme.primary.withValues(alpha: 0.24),
      textTheme: textTheme,

      // Text selection in contact-plate gold
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: scheme.primary,
        selectionColor: scheme.primary.withValues(alpha: isDark ? 0.28 : 0.20),
        selectionHandleColor: scheme.primary,
      ),

      // Subtle modern scrollbars
      scrollbarTheme: ScrollbarThemeData(
        thickness: const WidgetStatePropertyAll(6),
        radius: const Radius.circular(AppRadius.pill),
        thumbColor: WidgetStateProperty.resolveWith((states) {
          final active = states.contains(WidgetState.hovered) ||
              states.contains(WidgetState.dragged);
          return palette.onSurface.withValues(
            alpha: active ? (isDark ? 0.34 : 0.28) : (isDark ? 0.16 : 0.14),
          );
        }),
      ),

      // Delegated to components
      cardTheme:
          AppSurfaceTheme.card(palette.cardSurface, palette.border, isDark),
      dialogTheme:
          AppSurfaceTheme.dialog(palette.modalSurface, palette.border, isDark),
      bottomSheetTheme:
          AppSurfaceTheme.bottomSheet(palette.modalSurface, isDark),
      menuTheme:
          AppSurfaceTheme.menu(palette.modalSurface, palette.border, isDark),
      menuButtonTheme: AppSurfaceTheme.menuButton(palette, scheme),
      inputDecorationTheme: AppInputTheme.build(scheme, palette),
      chipTheme: AppSurfaceTheme.chip(textTheme, palette),
      tooltipTheme: AppSurfaceTheme.tooltip(palette, isDark),

      dividerTheme: DividerThemeData(
        color: palette.divider,
        thickness: 1,
        space: 1,
      ),

      filledButtonTheme: FilledButtonThemeData(
        style: AppButtonTheme.filledStyle(scheme),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(style: buttonStyle),
      textButtonTheme: TextButtonThemeData(style: buttonStyle),
      elevatedButtonTheme: ElevatedButtonThemeData(style: buttonStyle),
      iconButtonTheme: AppButtonTheme.iconTheme(scheme),

      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: scheme.inverseSurface,
        contentTextStyle: TextStyle(color: scheme.onInverseSurface),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.control),
        ),
      ),

      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.macOS: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.windows: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.linux: FadeUpwardsPageTransitionsBuilder(),
        },
      ),
    );
  }
}
