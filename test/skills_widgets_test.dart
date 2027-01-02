import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profile/core/theme/app_theme.dart';
import 'package:profile/features/engineering/presentation/engineering_navigation.dart';
import 'package:profile/features/shell/presentation/controllers/home_controller.dart';
import 'package:profile/features/skills/presentation/pages/skills_page.dart';
import 'package:profile/features/skills/presentation/skills_navigation.dart';
import 'package:profile/features/skills/presentation/widgets/skills_empty_state.dart';
import 'package:profile/features/skills/presentation/widgets/skills_header.dart';
import 'package:profile/features/skills/presentation/widgets/skills_spotlight_studio.dart';
import 'package:profile/l10n/app_localizations.dart';

import 'helpers/test_data.dart';

Widget _wrap(Widget child,
    [Size size = const Size(1200, 900), Locale locale = const Locale('en')]) {
  return MaterialApp(
    locale: locale,
    theme: AppTheme.dark(),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: MediaQuery(
      data: MediaQueryData(size: size),
      child: Scaffold(body: SingleChildScrollView(child: child)),
    ),
  );
}

void main() {
  group('Skills Widgets Test Suite', () {
    testWidgets('empty search result names the search, not a category',
        (tester) async {
      await tester
          .pumpWidget(_wrap(SkillsEmptyState(onShowAll: () {}, query: ' 5G ')));
      expect(find.text('No skills match “5G”'), findsOneWidget);
      await tester.pumpWidget(_wrap(SkillsEmptyState(onShowAll: () {})));
      expect(find.text('No skills in this category yet'), findsOneWidget);
    });

    testWidgets('SkillsHeader leads with the chapter index and section name',
        (tester) async {
      await tester.pumpWidget(_wrap(const SkillsHeader(isDesktop: true)));
      await tester.pumpAndSettle();

      expect(find.text('03'), findsOneWidget);
      expect(find.text('Skills'), findsOneWidget);
      expect(find.byType(Text), findsNWidgets(2));
    });

    test('Skills header copy is translated in every supported locale',
        () async {
      final english = await AppLocalizations.delegate.load(const Locale('en'));
      expect(english.skillsHeaderTitle, 'Skills');

      final arabic = await AppLocalizations.delegate.load(const Locale('ar'));
      expect(arabic.skillsHeaderTitle, 'المهارات');

      final czech = await AppLocalizations.delegate.load(const Locale('cs'));
      expect(czech.skillsHeaderTitle, 'Dovednosti');
    });

    testWidgets('SkillsEmptyState renders and triggers onShowAll',
        (tester) async {
      bool resetTriggered = false;
      await tester.pumpWidget(_wrap(
        SkillsEmptyState(onShowAll: () => resetTriggered = true),
      ));
      await tester.pumpAndSettle();

      expect(find.text('Show all skills'), findsOneWidget);
      await tester.tap(find.byType(TextButton));
      await tester.pumpAndSettle();

      expect(resetTriggered, isTrue);
    });

    testWidgets(
        'SkillsSpotlightStudio steps skills with ArrowLeft and ArrowRight',
        (tester) async {
      final subset = testSkills.take(3).toList();
      final counts = <String, int>{};
      for (final s in subset) {
        counts[s.category] = (counts[s.category] ?? 0) + 1;
      }

      await tester.pumpWidget(_wrap(
        SkillsSpotlightStudio(
          skills: subset,
          selectedCategory: 'ALL',
          categoryCounts: counts,
          totalCount: subset.length,
          onSelectCategory: (_) {},
          isDesktop: true,
          isContinuousMobile: false,
        ),
      ));
      await tester.pumpAndSettle();

      expect(find.text('01 / 03'), findsOneWidget);

      await tester.tap(find.byTooltip('Next skill'));
      await tester.pumpAndSettle();
      expect(find.text('02 / 03'), findsOneWidget);

      Focus.of(tester.element(find.descendant(
        of: find.byKey(ValueKey('skill_tile_${subset[1].name}')),
        matching: find.byType(AnimatedContainer),
      ))).requestFocus();
      await tester.pumpAndSettle();

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      expect(find.text('03 / 03'), findsOneWidget);

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await tester.pumpAndSettle();
      expect(find.text('02 / 03'), findsOneWidget);
    });

    testWidgets(
        'Starts with six skills, reveals deep-dive + pattern, and switches all skills in one click',
        (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(1280, 900);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(MaterialApp(
        theme: AppTheme.dark(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: SkillsPage()),
      ));
      await tester.pumpAndSettle();
      final flutter = testSkills.firstWhere((s) => s.name == 'Flutter / Dart');
      expect(find.text('01 / 06'), findsOneWidget);
      expect(find.text('Primary craft'), findsOneWidget);
      expect(find.text(flutter.description), findsNothing);
      await tester.tap(find.text('Tools and techniques'));
      await tester.pumpAndSettle();
      expect(find.text(flutter.description), findsOneWidget);
      expect(find.text('Production pattern'), findsOneWidget);
      await tester.tap(find.byTooltip('Next skill'));
      await tester.pumpAndSettle();
      expect(find.text(flutter.description), findsNothing);
      expect(find.text('02 / 06'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('skill_group_ALL')));
      await tester.pumpAndSettle();
      expect(find.text('01 / ${testSkills.length}'), findsOneWidget);
      for (final skill in testSkills) {
        expect(
            find.byKey(ValueKey('skill_tile_${skill.name}')), findsOneWidget);
      }
    });

    testWidgets(
        'Dossier blueprint pill jumps to Engineering with matching topic index',
        (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(1280, 900);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      engineeringTopicRequest.value = null;
      addTearDown(() => engineeringTopicRequest.value = null);

      int? navigatedPage;
      final controller = HomeController(
        pageIndex: ValueNotifier<int>(3),
        showScrollToTop: ValueNotifier<bool>(false),
        pageCount: 6,
        goTo: (int page, {bool syncUrl = true}) => navigatedPage = page,
        next: () {},
        prev: () {},
        scrollToMobileSection: (int _, {bool syncUrl = true}) {},
        downloadResume: () async {},
      );

      await tester.pumpWidget(MaterialApp(
        theme: AppTheme.dark(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: HomeControllerScope(
          controller: controller,
          child: const Scaffold(body: SkillsPage()),
        ),
      ));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('skill_blueprint_5')));
      await tester.pumpAndSettle();
      expect(engineeringTopicRequest.value, 5);
      expect(navigatedPage, 4);
    });

    testWidgets('Evidence dossier displays localized deep-dive copy in Arabic',
        (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(1280, 900);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
          _wrap(const SkillsPage(), const Size(1280, 900), const Locale('ar')));
      await tester.pumpAndSettle();
      final ar = await AppLocalizations.delegate.load(const Locale('ar'));
      final disclosure = find.text(ar.skillsTools);
      await tester.ensureVisible(disclosure);
      await tester.pumpAndSettle();
      await tester.tap(disclosure);
      await tester.pumpAndSettle();
      expect(find.text(ar.skillDetailFlutter), findsOneWidget);
    });

    testWidgets('SkillsPage consumes skillsCategoryRequest deep links',
        (tester) async {
      skillsCategoryRequest.value = 'Security & Protocols';
      addTearDown(() => skillsCategoryRequest.value = null);

      await tester.pumpWidget(MaterialApp(
        theme: AppTheme.dark(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: SkillsPage()),
      ));
      await tester.pumpAndSettle();

      expect(skillsCategoryRequest.value, isNull);
      expect(find.byKey(const ValueKey('skill_tile_NFC & Smart Cards')),
          findsWidgets);

      skillsCategoryRequest.value = 'Mobile Systems';
      await tester.pumpAndSettle();
      expect(skillsCategoryRequest.value, isNull);
      expect(find.byKey(const ValueKey('skill_tile_NFC & Smart Cards')),
          findsNothing);
    });

    testWidgets(
        'Arrow keys on focused domain filter bar do not hijack active skill',
        (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(1280, 900);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(_wrap(const SkillsPage()));
      await tester.pumpAndSettle();

      expect(find.text('01 / 06'), findsOneWidget);
      final allPill = find.byKey(const ValueKey('skill_group_ALL'));
      Focus.of(tester.element(find.descendant(
        of: allPill,
        matching: find.byType(AnimatedContainer),
      ))).requestFocus();
      await tester.pump();

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      expect(find.text('01 / 06'), findsOneWidget);
    });
  });
}
