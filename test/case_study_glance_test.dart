import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_eskadenia.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_raqibjo.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_fais.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_nathealth.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_solutions.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_prose.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/company_link_pill.dart';
import 'package:profile/core/theme/app_theme.dart';

Future<void> _open(WidgetTester tester, Widget study, Size size) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(MaterialApp(
    theme: AppTheme.dark(),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: study,
  ));
  await tester.pump(const Duration(seconds: 1));
}

/// The outcomes chapter kicker is built and inside the viewport. Found by
/// widget, not text: the chapter dock carries the same "Outcomes" label.
bool _outcomesOnScreen(WidgetTester tester) {
  final kicker = find
      .byWidgetPredicate((w) => w is ChapterHeading && w.title == 'Outcomes');
  if (kicker.evaluate().isEmpty) return false;
  final rect = tester.getRect(kicker.first);
  final screen = Offset.zero & tester.view.physicalSize;
  return screen.contains(rect.center);
}

void main() {
  // The default square test glyphs double the width of long editorial
  // headings. Measure the first screen with the two bundled typefaces.
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    for (final (family, file) in [
      ('ReadexPro', 'ReadexPro.ttf'),
      ('InstrumentSerif', 'InstrumentSerif-Regular.ttf'),
    ]) {
      final loader = FontLoader(family)
        ..addFont(rootBundle.load('fonts/$file'));
      await loader.load();
    }
  });

  const studies = {
    'nathealth': NatHealthCaseStudy(),
    'eskadenia': EskadeniaCaseStudy(),
    'solutions': SolutionsCaseStudy(),
    'fais': FaisCaseStudy(),
    'raqibjo': RaqibJoCaseStudy(),
  };

  const sources = {
    'nathealth': [
      'https://www.nathealth.net/en/Pages/51/HealthGate?category=42'
    ],
    'eskadenia': [
      'https://eskadenia.com/hospital',
      'https://eskadenia.com/universities'
    ],
    'solutions': [
      'https://itsolutions-now.com/mobility-development/',
      'https://itsolutions-now.com/yalla/'
    ],
    'fais': ['https://www.linkedin.com/company/futureadvnced'],
  };

  for (final entry in sources.entries) {
    testWidgets('${entry.key}: company references open separately from results',
        (tester) async {
      await _open(tester, studies[entry.key]!, const Size(390, 844));
      final target = find.byKey(ValueKey('company_background_${entry.key}'));
      await tester.scrollUntilVisible(target, 280,
          scrollable: find.byType(Scrollable).first);
      await Scrollable.ensureVisible(tester.element(target), alignment: .3);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      final links =
          find.descendant(of: target, matching: find.byType(CompanyLinkPill));
      expect(links, findsNothing);
      await tester.tap(find.text('Company background and sources'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(tester.widgetList<CompanyLinkPill>(links).map((w) => w.url),
          unorderedEquals(entry.value));
      if (entry.key == 'fais') {
        expect(
            tester
                .widgetList<CompanyLinkPill>(find.byType(CompanyLinkPill))
                .any((w) => w.url.contains('fuais.com')),
            isFalse);
      }
    });
  }

  for (final entry in studies.entries) {
    testWidgets('${entry.key}: at-a-glance summary sits under the masthead',
        (tester) async {
      await _open(tester, entry.value, const Size(1280, 800));
      final glance = find.byKey(const Key('case_study_at_a_glance'));
      expect(glance, findsOneWidget);
      final art = tester.getRect(find.byKey(const Key('study_artwork')));
      expect(art.width, lessThan(tester.getRect(glance).width * 0.55));
      expect(art.bottom, lessThan(tester.getRect(glance).top));
      expect(find.text('Challenge'), findsOneWidget);
      expect(find.text('What I built'), findsOneWidget);
      expect(find.text('Result'), findsOneWidget);
      expect(tester.getRect(find.text('Result')).bottom, lessThan(800));
      expect(tester.getRect(find.text('Result')).left,
          lessThan(tester.getRect(find.text('Challenge')).left));
    });

    testWidgets('${entry.key}: result leads on a phone', (tester) async {
      await _open(tester, entry.value, const Size(390, 844));
      final result = tester.getRect(find.text('Result'));
      final jump =
          tester.getRect(find.byKey(const Key('case_study_glance_outcomes')));
      expect(jump.top, greaterThan(result.bottom));
      expect(jump.bottom, lessThan(tester.getRect(find.text('Challenge')).top));
      expect(jump.bottom, lessThan(844));
      expect(
          result.bottom, lessThan(tester.getRect(find.text('Challenge')).top));
      expect(tester.getRect(find.text('What I built')).bottom,
          lessThan(tester.getRect(find.text('Core stack')).top));
    });
  }

  for (final size in const [Size(1280, 800), Size(390, 844)]) {
    testWidgets('"See all outcomes" reaches the outcomes from the top ($size)',
        (tester) async {
      await _open(tester, const NatHealthCaseStudy(), size);
      expect(_outcomesOnScreen(tester), isFalse);
      await tester.scrollUntilVisible(
        find.byKey(const Key('case_study_glance_outcomes')),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pump();
      for (int i = 0; i < 5; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(_outcomesOnScreen(tester), isFalse);
      await tester.tap(find.byKey(const Key('case_study_glance_outcomes')));
      await tester.pump();
      // Pump enough time for the sweep + scroll animation to finish.
      // PulsingDot has an infinite animation, so pumpAndSettle will timeout.
      for (int i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 300));
        if (_outcomesOnScreen(tester)) break;
      }
      expect(_outcomesOnScreen(tester), isTrue);
    });
  }

  // Regression: the article is a lazy list, so the dock's jump to a chapter
  // that wasn't built yet silently did nothing.
  testWidgets('chapter dock jumps to outcomes that are not built yet',
      (tester) async {
    await _open(tester, const NatHealthCaseStudy(), const Size(1280, 800));
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -500));
    await tester.pump();
    for (int i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(_outcomesOnScreen(tester), isFalse);
    await tester.tap(find.byKey(const Key('case_study_chapter_outcomes')));
    await tester.pump();
    for (int i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 300));
      if (_outcomesOnScreen(tester)) break;
    }
    expect(_outcomesOnScreen(tester), isTrue);

    // And back up to a chapter that has been disposed above.
    await tester.tap(find.byKey(const Key('case_study_chapter_problem')));
    await tester.pump();
    for (int i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 300));
      if (find.text('The problem').evaluate().isNotEmpty) break;
    }
    expect(find.text('The problem'), findsOneWidget);
  });
}
