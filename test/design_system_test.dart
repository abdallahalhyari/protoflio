import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profile/core/theme/app_palette.dart';
import 'package:profile/core/theme/app_theme.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';

void main() {
  group('Design System — AppPalette & ThemeExtension', () {
    test('AppTheme.light() and AppTheme.dark() register AppPalette', () {
      expect(AppTheme.light().extension<AppPalette>(), isNotNull);
      expect(AppTheme.dark().extension<AppPalette>(), isNotNull);
      expect(
        AppTheme.light().extension<AppPalette>()!.cardSurface,
        AppColors.cardStock,
      );
      expect(
        AppTheme.dark().extension<AppPalette>()!.cardSurface,
        AppColors.darkCard,
      );
    });

    testWidgets('Card, toolbar and dock surfaces are solid in both themes',
        (tester) async {
      for (final theme in [AppTheme.light(), AppTheme.dark()]) {
        await tester.pumpWidget(MaterialApp(
            theme: theme,
            home: Builder(
              builder: (context) {
                for (final active in [false, true]) {
                  final card = context.elevatedStockDecoration(active: active);
                  expect(card.gradient, isNull);
                  expect(card.color!.a, 1);
                }
                for (final fill in [
                  context.glassSurface,
                  context.glassRaised,
                  context.tonalSurface,
                  context.tonalSurfaceHover,
                  context.dockSurface
                ]) {
                  expect(fill.a, 1);
                }
                return const SizedBox();
              },
            )));
        await tester.pumpAndSettle();
      }
    });

    test('AppPalette.lerp smoothly interpolates between light and dark', () {
      final mid = AppPalette.light.lerp(AppPalette.dark, 0.5);
      expect(
        mid.cardSurface,
        Color.lerp(
            AppPalette.light.cardSurface, AppPalette.dark.cardSurface, 0.5),
      );
      expect(
        mid.accentText,
        Color.lerp(
            AppPalette.light.accentText, AppPalette.dark.accentText, 0.5),
      );
      expect(
        mid.sequenceLine,
        Color.lerp(
            AppPalette.light.sequenceLine, AppPalette.dark.sequenceLine, 0.5),
      );
    });

    test('AppPalette.copyWith overrides requested roles without side effects',
        () {
      final custom = AppPalette.dark.copyWith(accentText: AppColors.gold);
      expect(custom.accentText, AppColors.gold);
      expect(custom.cardSurface, AppPalette.dark.cardSurface);
      expect(custom.sequenceLine, AppPalette.dark.sequenceLine);
    });

    test('Semantic text & accent roles pass WCAG AA (4.5:1) in both modes', () {
      for (final entry in [
        ('light', AppPalette.light),
        ('dark', AppPalette.dark),
      ]) {
        final mode = entry.$1;
        final p = entry.$2;
        final surface = p.cardSurface;
        final mutedOpaque = Color.alphaBlend(p.mutedText, surface);

        expect(
          AppColors.contrastRatio(p.onSurface, surface),
          greaterThanOrEqualTo(7.0),
          reason: '$mode onSurface contrast on cardSurface',
        );
        expect(
          AppColors.contrastRatio(mutedOpaque, surface),
          greaterThanOrEqualTo(4.5),
          reason: '$mode mutedText contrast on cardSurface',
        );
        expect(
          AppColors.contrastRatio(p.accentText, surface),
          greaterThanOrEqualTo(5.0),
          reason: '$mode accentText contrast on cardSurface',
        );
        expect(
          AppColors.contrastRatio(p.sequenceLine, surface),
          greaterThanOrEqualTo(5.0),
          reason: '$mode sequenceLine contrast on cardSurface',
        );
      }
    });

    test('Card text and the copy confirmation retain contrast on tinted fills',
        () {
      for (final theme in [AppTheme.light(), AppTheme.dark()]) {
        final palette = theme.extension<AppPalette>()!;
        final scheme = theme.colorScheme;
        for (final surface in [palette.cardSurface, palette.cardSurfaceHover]) {
          for (final ink in [
            palette.accentText,
            palette.mutedText,
            palette.subtleText
          ]) {
            expect(AppColors.contrastRatio(ink, surface),
                greaterThanOrEqualTo(4.5));
          }
        }
        expect(
            AppColors.contrastRatio(
                scheme.onSecondaryContainer, scheme.secondaryContainer),
            greaterThanOrEqualTo(4.5));
      }
    });

    test('Input text and state borders contrast with the field fill', () {
      for (final theme in [AppTheme.light(), AppTheme.dark()]) {
        final input = theme.inputDecorationTheme;
        final palette = theme.extension<AppPalette>()!;
        expect(input.focusedBorder!.borderSide.color, palette.accentText);
        expect(input.focusedErrorBorder!.borderSide.color,
            theme.colorScheme.error);
        for (final surface in [
          theme.scaffoldBackgroundColor,
          palette.cardSurface,
          palette.modalSurface,
          theme.colorScheme.surfaceContainerHigh
        ]) {
          final fill = Color.alphaBlend(input.fillColor!, surface);
          expect(AppColors.contrastRatio(input.hintStyle!.color!, fill),
              greaterThanOrEqualTo(4.5));
          for (final border in [
            input.enabledBorder!,
            input.focusedBorder!,
            input.errorBorder!
          ]) {
            expect(AppColors.contrastRatio(border.borderSide.color, fill),
                greaterThanOrEqualTo(3));
          }
        }
      }
    });

    testWidgets('SurfaceTone exposes semantic tokens backed by AppPalette',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: ThemeMode.dark,
          home: Builder(
            builder: (context) {
              expect(context.tonalSurface, AppPalette.dark.tonalSurface);
              expect(context.accentText, AppPalette.dark.accentText);
              expect(context.sequenceLine, AppPalette.dark.sequenceLine);
              expect(context.guillocheRule, AppPalette.dark.guillocheRule);
              expect(context.statusPositive, AppPalette.dark.statusPositive);
              return const SizedBox.shrink();
            },
          ),
        ),
      );
    });
  });

  group('Design System — Material 3 Component Themes & Elevation', () {
    test('AppTheme configures FilledButton, Menu, TextSelection, and Scrollbar',
        () {
      for (final theme in [AppTheme.light(), AppTheme.dark()]) {
        expect(theme.filledButtonTheme.style, isNotNull);
        expect(theme.menuTheme.style, isNotNull);
        expect(theme.menuButtonTheme.style, isNotNull);
        expect(theme.textSelectionTheme.cursorColor, isNotNull);
        expect(theme.scrollbarTheme.thumbColor, isNotNull);
        expect(theme.chipTheme.side, BorderSide.none);
      }
    });

    test('AppElevation provides consistent ink-tinted shadow tiers', () {
      expect(AppElevation.none, isEmpty);
      expect(AppElevation.subtle(true), isEmpty);
      expect(AppElevation.subtle(false), isNotEmpty);
      expect(AppElevation.floating(true), isNotEmpty);
      expect(AppElevation.lifted(true), isNotEmpty);
      expect(AppElevation.modal(true), isNotEmpty);
      expect(AppElevation.sheet(false), isNotEmpty);
    });
  });
}
