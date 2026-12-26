import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profile/l10n/app_localizations.dart';

import 'package:profile/features/skills/presentation/pages/skills_page.dart';
import 'package:profile/features/skills/presentation/skills_navigation.dart';
import 'package:profile/features/skills/presentation/widgets/skill_search_bar.dart';
import 'package:profile/features/skills/presentation/widgets/skill_list.dart';
import 'package:profile/features/skills/presentation/widgets/skills_empty_state.dart';
import 'package:profile/features/skills/presentation/widgets/skills_header.dart';
import 'package:profile/features/skills/presentation/widgets/skills_spotlight_studio.dart';
import 'package:profile/core/theme/app_theme.dart';
import 'helpers/test_data.dart';

Widget _wrap(Widget child, [Size size = const Size(1200, 900)]) {
  return MaterialApp(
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

    testWidgets('SkillList shows each skill\'s evidence on demand',
        (tester) async {
      final skill = testSkills.first;
      await tester.pumpWidget(_wrap(
        SkillList(
          skills: [skill],
          isDesktop: false,
        ),
      ));
      await tester.pumpAndSettle();

      expect(find.text(skill.name), findsOneWidget);
      expect(find.text(skill.description), findsNothing);
      final preview = find.text(skill.tags.take(2).join(' · '));
      expect(tester.widget<Text>(preview).maxLines, isNull);
      expect(
          tester.widget<Text>(preview).overflow, isNot(TextOverflow.ellipsis));
      await tester.tap(find.text(skill.name));
      await tester.pumpAndSettle();
      expect(find.text(skill.provenIn), findsOneWidget);
      expect(find.text(skill.description), findsOneWidget);
      for (final tag in skill.tags) {
        expect(find.text(tag), findsOneWidget);
      }
      await tester.tap(find.text(skill.name));
      await tester.pumpAndSettle();
      expect(find.text(skill.description), findsNothing);
      // No self-rated level.
      expect(find.text('Lead'), findsNothing);
      expect(find.text('Core'), findsNothing);
    });

    test('Skills header copy is translated in every supported locale',
        () async {
      final english = await AppLocalizations.delegate.load(const Locale('en'));
      expect(english.skillsHeaderTitle, 'Skills');

      final arabic = await AppLocalizations.delegate.load(const Locale('ar'));
      expect(arabic.skillsHeaderTitle, 'المهارات');
      expect(arabic.skillsHeaderSubtitle, contains('منصات'));

      final czech = await AppLocalizations.delegate.load(const Locale('cs'));
      expect(czech.skillsHeaderTitle, 'Dovednosti');
      expect(czech.skillsHeaderSubtitle, contains('uspořádáno'));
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
        'SkillSearchBar renders search input, count badge, and clears text',
        (tester) async {
      final controller = TextEditingController(text: 'flutter');
      addTearDown(controller.dispose);
      bool cleared = false;
      await tester.pumpWidget(_wrap(
        SkillSearchBar(
          controller: controller,
          onChanged: (_) {},
          onClear: () {
            controller.clear();
            cleared = true;
          },
          totalCount: 24,
          filteredCount: 5,
          isDesktop: true,
        ),
      ));
      await tester.pumpAndSettle();

      expect(find.byType(TextField), findsOneWidget);
      expect(find.text('5 of 24 skills'), findsOneWidget);

      // Tap clear button
      expect(find.byIcon(Icons.close_rounded), findsOneWidget);
      await tester.tap(find.byIcon(Icons.close_rounded));
      await tester.pumpAndSettle();

      expect(controller.text, '');
      expect(cleared, isTrue);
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

      // Tap next button and tab into the studio so keyboard focus sits inside it.
      await tester.tap(find.byIcon(Icons.arrow_forward_rounded));
      await tester.pumpAndSettle();
      expect(find.text('02 / 03'), findsOneWidget);

      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pumpAndSettle();

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      expect(find.text('03 / 03'), findsOneWidget);

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await tester.pumpAndSettle();
      expect(find.text('02 / 03'), findsOneWidget);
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
      expect(find.text('NFC & Smart Cards'), findsWidgets);

      skillsCategoryRequest.value = 'Mobile Systems';
      await tester.pumpAndSettle();
      expect(skillsCategoryRequest.value, isNull);
      expect(find.text('NFC & Smart Cards'), findsNothing);
    });
  });
}
