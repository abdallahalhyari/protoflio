import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_prose.dart';
import 'package:profile/features/case_study/presentation/widgets/company_background.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_eskadenia.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_fais.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_nathealth.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_raqibjo.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_solutions.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/core/theme/app_theme.dart';

Future<List<String>> _open(
    WidgetTester tester, Widget study, Locale locale, Size size) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  final errors = <String>[];
  final previous = FlutterError.onError;
  FlutterError.onError = (d) => errors.add(d.exceptionAsString());
  addTearDown(() => FlutterError.onError = previous);
  await tester.pumpWidget(MaterialApp(
    theme: AppTheme.dark(),
    locale: locale,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    // As CaseStudyRouter presents it: in the reader's own direction.
    home: study,
  ));
  await tester.pump(const Duration(seconds: 1));
  FlutterError.onError = previous;
  return errors;
}

void main() {
  testWidgets('Czech: frame, problem, role and chapters are translated',
      (tester) async {
    await _open(tester, const NatHealthCaseStudy(), const Locale('cs'),
        const Size(1280, 900));
    expect(find.text('Případová studie NatHealth'), findsOneWidget);
    expect(find.text('Výzva'), findsOneWidget);
    expect(find.text('Co jsem vytvořil'), findsOneWidget);
    expect(find.textContaining('Na klinikách lze kartu okamžitě ověřit'),
        findsOneWidget);
    expect(find.byIcon(Icons.translate_rounded), findsNothing);
    final l = AppLocalizations.of(tester.element(find.text('Výzva')))!;
    final problem = find
        .byWidgetPredicate((w) => w is ChapterHeading && w.title == 'Problém');
    final article = tester.state<ScrollableState>(find.descendant(
        of: find.byType(CustomScrollView), matching: find.byType(Scrollable)));
    article.position.jumpTo(0);
    await tester.pump();
    for (int i = 0; i < 30 && problem.evaluate().isEmpty; i++) {
      article.position.jumpTo(article.position.pixels + 300);
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(problem, findsOneWidget);
    expect(find.text(l.studyNatProblem1), findsOneWidget);
    await tester.scrollUntilVisible(find.text(l.studyNatCh1Title), 300,
        scrollable: find.byType(Scrollable).first);
    await tester.ensureVisible(find.text(l.studyNatCh1Title));
    await tester.tap(find.text(l.studyNatCh1Title));
    await tester.pumpAndSettle();
    expect(find.text(l.studyNatCh1S1Title), findsOneWidget);
  });

  testWidgets(
      'Arabic: right-to-left with translated problem, role and chapters',
      (tester) async {
    await _open(tester, const FaisCaseStudy(), const Locale('ar'),
        const Size(1280, 900));
    expect(find.text('التحدي'), findsOneWidget);
    expect(Directionality.of(tester.element(find.text('التحدي'))),
        TextDirection.rtl);
    expect(find.byIcon(Icons.translate_rounded), findsNothing);
    final l = AppLocalizations.of(tester.element(find.text('التحدي')))!;
    final problemBody = find.text(l.studyFaisProblem1);
    await tester.scrollUntilVisible(problemBody, 300,
        scrollable: find.byType(Scrollable).first);
    expect(Directionality.of(tester.element(problemBody)), TextDirection.rtl);
    final roleBullet = find.text(l.studyFaisRole1);
    await tester.scrollUntilVisible(roleBullet, 300,
        scrollable: find.byType(Scrollable).first);
    expect(Directionality.of(tester.element(roleBullet)), TextDirection.rtl);
    final chapter = find.text(l.studyFaisCh1Title);
    await tester.scrollUntilVisible(chapter, 300,
        scrollable: find.byType(Scrollable).first);
    await tester.ensureVisible(chapter);
    await tester.tap(chapter);
    await tester.pumpAndSettle();
    final stepTitle = find.text(l.studyFaisCh1S1Title);
    expect(stepTitle, findsOneWidget);
    expect(Directionality.of(tester.element(stepTitle)), TextDirection.rtl);
  });

  for (final locale in const [Locale('ar'), Locale('cs')]) {
    testWidgets(
        'NatRing keeps its own demo and lesson in ${locale.languageCode}',
        (tester) async {
      await _open(tester, const NatHealthCaseStudy(showNatRing: true), locale,
          const Size(390, 844));
      final button = find.byKey(const Key('case_study_glance_demo'));
      final l = AppLocalizations.of(tester.element(button))!;
      expect(find.text(l.projectNameNatRing), findsOneWidget);
      expect(find.descendant(of: button, matching: find.text(l.studyRingDemo)),
          findsOneWidget);
      final lesson = find.text(l.studyRingLesson);
      await tester.scrollUntilVisible(lesson, 410,
          scrollable: find.byType(Scrollable).first);
      await tester.pumpAndSettle();
      expect(Directionality.of(tester.element(lesson)),
          locale.languageCode == 'ar' ? TextDirection.rtl : TextDirection.ltr);
      expect(find.text(l.studyNatLesson), findsNothing);
    });
  }

  testWidgets('English: no language note', (tester) async {
    await _open(tester, const NatHealthCaseStudy(), const Locale('en'),
        const Size(1280, 900));
    expect(find.text('Challenge'), findsOneWidget);
    expect(find.byIcon(Icons.translate_rounded), findsNothing);
  });

  const studies = <String, Widget>{
    'nathealth': NatHealthCaseStudy(),
    'eskadenia': EskadeniaCaseStudy(),
    'solutions': SolutionsCaseStudy(),
    'fais': FaisCaseStudy(),
    'raqibjo': RaqibJoCaseStudy(),
  };
  // Every section, not just the first screen: the article is a lazy list,
  // so scroll to the end while collecting errors. 900-1024 is the desktop
  // band where the chapter dock is at its widest relative to the screen.
  const configs = <(Size, double)>[
    (Size(1280, 900), 1.0),
    (Size(900, 700), 1.0),
    (Size(1024, 700), 2.0),
    (Size(360, 740), 1.0),
    (Size(360, 740), 2.0),
  ];
  for (final locale in const [Locale('en'), Locale('cs'), Locale('ar')]) {
    testWidgets(
        'Chapter menu works at 320px and 2x text in ${locale.languageCode}',
        (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final errors = await _open(
          tester, const NatHealthCaseStudy(), locale, const Size(320, 700));
      expect(errors, isEmpty);
      await tester.drag(find.byType(CustomScrollView), const Offset(0, -520));
      await tester.pumpAndSettle();
      final button = find.byKey(const Key('case_study_chapter_menu'));
      final l = AppLocalizations.of(tester.element(button))!;
      await tester.tap(button);
      await tester.pumpAndSettle();
      final outcome = find.byKey(const Key('case_study_chapter_outcomes'));
      expect(
          find.descendant(
              of: outcome, matching: find.text(l.studyDockOutcomes)),
          findsOneWidget);
      expect(outcome.hitTestable(), findsOneWidget);
      expect(Directionality.of(tester.element(outcome)),
          locale.languageCode == 'ar' ? TextDirection.rtl : TextDirection.ltr);
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(outcome, findsNothing);
      expect(button.hitTestable(), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('Insurer ticket details expand in ${locale.languageCode}',
        (tester) async {
      await _open(
          tester, const NatHealthCaseStudy(), locale, const Size(390, 844));
      final l =
          AppLocalizations.of(tester.element(find.byType(NatHealthCaseStudy)))!;
      final heading = find.text(l.studyNatTicketsTitle);
      final body = find.text(l.studyNatTickets);
      await tester.scrollUntilVisible(heading, 360,
          scrollable: find.byType(Scrollable).first);
      await tester.ensureVisible(heading);
      await tester.pumpAndSettle();
      expect(body, findsNothing);
      await tester.tap(heading);
      await tester.pumpAndSettle();
      expect(body, findsOneWidget);
      expect(Directionality.of(tester.element(body)),
          locale.languageCode == 'ar' ? TextDirection.rtl : TextDirection.ltr);
    });

    testWidgets(
        'Company sources expand in ${locale.languageCode} at 320px and 2x text',
        (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final errors = await _open(
        tester,
        Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: [
                for (final slug in [
                  'nathealth',
                  'eskadenia',
                  'solutions',
                  'fais'
                ])
                  CompanyBackground(
                    slug: slug,
                    company: slug,
                    linkedinUrl: slug == 'fais'
                        ? 'https://www.linkedin.com/company/futureadvnced'
                        : null,
                  ),
              ],
            ),
          ),
        ),
        locale,
        const Size(320, 568),
      );
      expect(errors, isEmpty);
      final l = AppLocalizations.of(tester.element(find.byType(Scaffold)))!;
      for (final entry in {
        'nathealth': l.studyNatBackground,
        'eskadenia': l.studyEskBackground,
        'solutions': l.studySolBackground,
        'fais': l.studyFaisBackground,
      }.entries) {
        final row = find.byKey(ValueKey('company_background_${entry.key}'));
        final label = find.descendant(
            of: row, matching: find.text(l.studyCompanySources));
        await tester.ensureVisible(label);
        await tester.pumpAndSettle();
        expect(find.text(entry.value), findsNothing);
        await tester.tap(label);
        await tester.pumpAndSettle();
        expect(
            Directionality.of(tester.element(find.text(entry.value))),
            locale.languageCode == 'ar'
                ? TextDirection.rtl
                : TextDirection.ltr);
        await tester.tap(label);
        await tester.pumpAndSettle();
        expect(find.text(entry.value), findsNothing);
      }
    });

    for (final entry in studies.entries) {
      for (final (size, scale) in configs) {
        testWidgets(
            '${entry.key} lays out cleanly in ${locale.languageCode} '
            '@ ${size.width.toInt()} x$scale', (tester) async {
          tester.platformDispatcher.textScaleFactorTestValue = scale;
          addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
          final errors = <String>[];
          final previous = FlutterError.onError;
          FlutterError.onError = (d) => errors.add(
              '${d.exceptionAsString().split('\n').first} @ '
              '${RegExp(r'lib/[\w/]+\.dart:\d+').firstMatch(d.toString())?.group(0)}');
          addTearDown(() => FlutterError.onError = previous);
          await _open(tester, entry.value, locale, size);
          FlutterError.onError = (d) => errors.add(
              '${d.exceptionAsString().split('\n').first} @ '
              '${RegExp(r'lib/[\w/]+\.dart:\d+').firstMatch(d.toString())?.group(0)}');
          final scrollable = find.byType(Scrollable).first;
          for (var i = 0; i < 80; i++) {
            final position = tester.state<ScrollableState>(scrollable).position;
            if (position.pixels >= position.maxScrollExtent) break;
            await tester.drag(scrollable, const Offset(0, -500));
            await tester.pump(const Duration(milliseconds: 60));
          }
          await tester.pump(const Duration(milliseconds: 400));
          FlutterError.onError = previous;
          expect(errors.toSet(), isEmpty);
        });
      }
    }
  }
}
