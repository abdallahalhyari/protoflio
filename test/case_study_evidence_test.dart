import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profile/core/theme/app_theme.dart';
import 'package:profile/features/case_study/presentation/widgets/crash_rate_comparison.dart';
import 'package:profile/features/case_study/presentation/widgets/offline_claim_demo.dart';
import 'package:profile/l10n/app_localizations.dart';

void main() {
  for (final (language, width, scale, reduced) in [
    ('en', 960.0, 1.0, false),
    ('cs', 390.0, 2.0, true),
    ('ar', 320.0, 2.0, true),
  ]) {
    testWidgets('Offline demo and rate index in $language at $width',
        (tester) async {
      final locale = Locale(language);
      final loc = lookupAppLocalizations(locale);
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(width, 1600);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(MaterialApp(
        theme: reduced ? AppTheme.light() : AppTheme.dark(),
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: MediaQuery(
          data: MediaQueryData(
              textScaler: TextScaler.linear(scale), disableAnimations: reduced),
          child: const Scaffold(
            body: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child:
                  Column(children: [OfflineClaimDemo(), CrashRateComparison()]),
            ),
          ),
        ),
      ));
      await tester.pumpAndSettle();
      expect(find.text(loc.claimReady), findsOneWidget);
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      for (final (label, result) in [
        (loc.claimDrop, loc.claimDisconnected),
        (loc.claimSubmit, loc.claimQueued),
        (loc.claimRestore, loc.claimSynced),
        (loc.claimReset, loc.claimReady),
      ]) {
        expect(find.text(label), findsOneWidget);
        await tester.sendKeyEvent(LogicalKeyboardKey.enter);
        await tester.pump();
        expect(find.text(result), findsOneWidget);
        if (result == loc.claimSynced) {
          final animation = tester.widget<AnimatedAlign>(find.descendant(
              of: find.byType(OfflineClaimDemo),
              matching: find.byType(AnimatedAlign)));
          expect(animation.duration == Duration.zero, reduced);
        }
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }
      final bars = tester.widgetList<FractionallySizedBox>(find.descendant(
          of: find.byType(CrashRateComparison),
          matching: find.byType(FractionallySizedBox)));
      expect(bars.map((bar) => bar.widthFactor), [1.0, 0.65]);
      expect(find.text(loc.crashBasis), findsOneWidget);
    });
  }
}
