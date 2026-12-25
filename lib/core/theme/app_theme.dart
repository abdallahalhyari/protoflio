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

  /// One accent for the whole site: contact gold, tuned per mode to stay
  /// legible as text. Built once.
  static final ThemeData _light =
      withAccent(_base(Brightness.light, AppColors.seed), AppColors.seed);
  static final ThemeData _dark =
      withAccent(_base(Brightness.dark, AppColors.seed), AppColors.seed);

  static ThemeData light() => _light;
  static ThemeData dark() => _dark;

  static Color _shift(Color c, double delta) {
    final hsl = HSLColor.fromColor(c);
    return hsl
        .withHue((hsl.hue + delta) % 360)
        .withSaturation(hsl.saturation.clamp(0.0, 1.0))
        .toColor();
  }

  /// [base] recoloured for an accent: [seed] becomes the primary
  /// and its hue neighbours the secondary/tertiary.
  ///
  /// The primary doubles as a text colour (eyebrows, links, chip labels),
  /// so each accent is tuned to stay legible on the mode's cards: bright
  /// ones deepen on light surfaces (amber was 1.7:1 on white), mid ones
  /// lift a touch on dark ones (indigo was 4.4:1). Text on the accent as a
  /// fill is then picked for contrast rather than fixed white.
  static ThemeData withAccent(ThemeData base, Color seed) {
    Color legible(Color c) => base.brightness == Brightness.dark
        ? AppColors.legibleOn(c, AppColors.darkCard, target: _accentContrast)
        : AppColors.legibleOn(c, AppColors.cardStock, target: _accentContrast);
    final primary = legible(seed);
    final secondary = legible(_shift(seed, 24));
    final tertiary = legible(_shift(seed, -24));
    final scheme = base.colorScheme.copyWith(
      primary: primary,
      onPrimary: AppColors.onAccent(primary),
      secondary: secondary,
      onSecondary: AppColors.onAccent(secondary),
      tertiary: tertiary,
      onTertiary: AppColors.onAccent(tertiary),
      surfaceTint: primary,
    );
    return base.copyWith(colorScheme: scheme);
  }

  /// Contrast an accent keeps against the plain card surface. Above the
  /// 4.5:1 minimum so it still passes on the accent-tinted chips and
  /// badges drawn on those cards.
  static const double _accentContrast = 6.5;

  static ThemeData _base(Brightness brightness, Color seedColor) {
    final isDark = brightness == Brightness.dark;
    // Light canvas is polycarbonate card stock; it no longer takes a
    // tint from the seed, since there is only one accent.
    const dynamicLightSurface = AppColors.paper;

    final baseScheme = ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: brightness,
      surface: isDark ? AppColors.darkSurface : dynamicLightSurface,
    );

    // In dark mode, ColorScheme.fromSeed washes out the primary into a muted tone-80 pastel.
    // We preserve the punchy, luminous seed color, with text picked for contrast.
    final scheme = isDark
        ? baseScheme.copyWith(
            primary: seedColor,
            onPrimary: AppColors.onAccent(seedColor),
            surface: AppColors.darkSurface,
            onSurface: AppColors.ivory,
            surfaceContainer: AppColors.darkCard,
            surfaceContainerHigh: AppColors.darkSurfaceElevated,
          )
        : baseScheme.copyWith(
            surface: dynamicLightSurface,
            onSurface: AppColors.ink900,
            surfaceContainer: AppColors.cardStock,
            surfaceContainerHigh: AppColors.ink50,
          );

    final textTheme = AppTextTheme.build(scheme, isDark);
    final buttonStyle = AppButtonTheme.style(scheme);
    final palette = isDark ? AppPalette.dark : AppPalette.light;

    return ThemeData(
      useMaterial3: true,
      fontFamily: AppTypography.bodyFont,
      colorScheme: scheme,
      extensions: [palette],
      scaffoldBackgroundColor:
          isDark ? AppColors.darkSurface : dynamicLightSurface,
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
      inputDecorationTheme: AppInputTheme.build(scheme, isDark),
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
