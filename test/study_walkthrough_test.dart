import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profile/core/theme/app_theme.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_eskadenia.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_fais.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_nathealth.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_raqibjo.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_router.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_solutions.dart';
import 'package:profile/features/case_study/presentation/widgets/interactive_pipeline_trace.dart';
import 'package:profile/l10n/app_localizations.dart';

Future<void> _open(
  WidgetTester tester,
  String slug, {
  Size size = const Size(1280, 800),
  bool routed = false,
  String language = 'en',
}) async {
  await tester.binding.setSurfaceSize(size);
  addTearDown(() => tester.binding.setSurfaceSize(null));
  await tester.pumpWidget(MaterialApp(
    locale: Locale(language),
    theme: AppTheme.dark(),
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    home: !routed
        ? switch (slug) {
            'nathealth' => const NatHealthCaseStudy(),
            'fais' => const FaisCaseStudy(),
            'eskadenia' => const EskadeniaCaseStudy(),
            'solutions' => const SolutionsCaseStudy(),
            'raqibjo' => const RaqibJoCaseStudy(),
            _ => throw ArgumentError(slug),
          }
        : Scaffold(
            body: Builder(
                builder: (context) => TextButton(
                      onPressed: () => CaseStudyRouter.push(context, slug),
                      child: const Text('Open'),
                    ))),
  ));
  if (routed) await tester.tap(find.text('Open'));
  await tester.pumpAndSettle();
}

void main() {
  for (final slug in CaseStudyRouter.slugToCompany.keys) {
    testWidgets('$slug opens a four-step example from the summary',
        (tester) async {
      await _open(tester, slug, size: const Size(390, 844));
      final jump = find.byKey(const Key('case_study_glance_demo'));
      final l10n = AppLocalizations.of(tester.element(jump))!;
      final demo = {
        'nathealth': l10n.studyNfcDemo,
        'eskadenia': l10n.studyRecordDemo,
        'solutions': l10n.studyPhotoDemo,
        'fais': l10n.studyOrderDemo,
        'raqibjo': l10n.studySafetyDemo,
      }[slug]!;
      expect(
          find.descendant(of: jump, matching: find.text(demo)), findsOneWidget);
      await tester.scrollUntilVisible(jump, 245,
          scrollable: find.byType(Scrollable).first);
      await tester.pumpAndSettle();
      await tester.tap(jump);
      await tester.pumpAndSettle();
      final trace = find.byType(InteractivePipelineTrace);
      expect(trace, findsOneWidget);
      expect(tester.getTopLeft(trace).dy, inInclusiveRange(55, 180));
      if (const {'eskadenia', 'solutions', 'fais'}.contains(slug)) {
        final l = AppLocalizations.of(tester.element(trace))!;
        final heading = find.text(l.studyArchitecture);
        expect(tester.getTopLeft(heading).dy, greaterThanOrEqualTo(56));
        expect(tester.getBottomLeft(heading).dy,
            lessThan(tester.getTopLeft(trace).dy));
      }
      final id = slug == 'nathealth' ? 'natring' : slug;
      final next = find.byKey(Key('${id}_demo_step_btn'));
      await tester.ensureVisible(next);
      await tester.pumpAndSettle();
      final position = tester.getTopLeft(next);
      for (final step in ['02', '03', '04', '01']) {
        await tester.tap(next);
        await tester.pumpAndSettle();
        expect(find.text('$step / 04'), findsOneWidget);
        expect(tester.getTopLeft(next).dy, closeTo(position.dy, 1));
      }
    });
  }

  testWidgets('The toolbar replaces the study and keeps one back action',
      (tester) async {
    await _open(tester, 'nathealth', routed: true);
    await tester.tap(find.byKey(const Key('study_switcher')));
    await tester.pumpAndSettle();
    final current = find.byKey(const ValueKey('switch_nathealth'));
    expect(tester.widget<PopupMenuItem<String>>(current).enabled, isFalse);
    await tester.tap(find.byKey(const ValueKey('switch_fais')));
    await tester.pumpAndSettle();
    expect(find.text('FuAIS case study'), findsOneWidget);
    expect(CaseStudyRouter.isOpen('fais'), isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.text('Open'), findsOneWidget);
  });

  testWidgets(
      'Arabic mobile walkthrough switches products and resets to the first step',
      (tester) async {
    await _open(tester, 'nathealth',
        language: 'ar', size: const Size(390, 844));
    final jump = find.byKey(const Key('case_study_glance_demo'));
    await tester.scrollUntilVisible(jump, 230,
        scrollable: find.byType(Scrollable).first);
    await tester.pumpAndSettle();
    await tester.tap(jump);
    await tester.pumpAndSettle();
    final trace = find.byType(InteractivePipelineTrace);
    final context = tester.element(trace);
    final l = AppLocalizations.of(context)!;
    expect(Directionality.of(context), TextDirection.rtl);
    expect(find.text(l.studyNfc1), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('natring_stage_1')));
    await tester.pumpAndSettle();
    expect(find.text(l.studyNfc2), findsOneWidget);
    await tester.tap(find.text(l.studyRingMode));
    await tester.pumpAndSettle();
    expect(find.text(l.studyRing1), findsOneWidget);
    expect(find.text('01 / 04'), findsOneWidget);
  });

  testWidgets(
      'Czech walkthrough supports keyboard and reduced motion at 320px with doubled text',
      (tester) async {
    const size = Size(320, 640);
    await tester.binding.setSurfaceSize(size);
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(MaterialApp(
      locale: const Locale('cs'),
      theme: AppTheme.light(),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      home: const Scaffold(
        body: MediaQuery(
          data: MediaQueryData(
              size: size,
              disableAnimations: true,
              textScaler: TextScaler.linear(2)),
          child: SingleChildScrollView(
            padding: EdgeInsets.all(24),
            child: InteractivePipelineTrace(StudyExample.order),
          ),
        ),
      ),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Další krok'), findsOneWidget);
    for (var i = 0; i < 2; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pumpAndSettle();
    }
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    expect(find.text('02 / 04'), findsOneWidget);
    final transition = find.byType(TweenAnimationBuilder<double>);
    expect(tester.widget<TweenAnimationBuilder<double>>(transition).duration,
        Duration.zero);
    final previous = find.byKey(const ValueKey('fais_previous'));
    await tester.ensureVisible(previous);
    await tester.pumpAndSettle();
    await tester.tap(previous);
    await tester.pump();
    expect(find.text('01 / 04'), findsOneWidget);
    expect(tester.widget<TweenAnimationBuilder<double>>(transition).duration,
        Duration.zero);
    expect(tester.takeException(), isNull);
  });
}
