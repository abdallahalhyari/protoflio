import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:profile/core/bloc/locale/locale_bloc.dart';
import 'package:profile/core/bloc/theme/theme_bloc.dart';
import 'package:profile/core/services/url_sync_service.dart';
import 'package:profile/core/services/url_sync_service_stub.dart';
import 'package:profile/core/theme/app_theme.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_eskadenia.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_fais.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_nathealth.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_raqibjo.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_router.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_solutions.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_widgets.dart';
import 'package:profile/features/engineering/presentation/engineering_navigation.dart';
import 'package:profile/features/experience/domain/repositories/experience_repository.dart';
import 'package:profile/features/projects/domain/repositories/project_repository.dart';
import 'package:profile/features/shell/presentation/pages/home_screen.dart';
import 'package:profile/features/skills/domain/repositories/skill_repository.dart';
import 'package:profile/l10n/app_localizations.dart';

import 'helpers/test_data.dart';

Widget _wrap(Widget child, [Size size = const Size(1200, 900)]) {
  return MaterialApp(
    theme: AppTheme.dark(),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: MediaQuery(
      data: MediaQueryData(size: size),
      child: RepositoryProvider<ProjectRepository>(
        create: (_) => TestProjectRepository(),
        child: Material(child: child),
      ),
    ),
  );
}

class _DeepLinkUrlSyncStub extends UrlSyncServiceStub {
  _DeepLinkUrlSyncStub(this._hash);
  String? _hash;

  @override
  String? getInitialHash() => _hash;

  @override
  void updateHash(String hash) {
    _hash = hash;
    super.updateHash(hash);
  }

  @override
  void pushHash(String hash) {
    _hash = hash;
    super.pushHash(hash);
  }
}

void main() {
  group('Case Study Pages Test Suite', () {
    testWidgets(
        'NatHealthCaseStudy renders all chapters and outcomes (Desktop & Mobile)',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1200, 5000));
      await tester.pumpWidget(_wrap(const NatHealthCaseStudy()));
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.text('NatHealth case study'), findsOneWidget);
      expect(find.text('E-Health Gate claims'), findsOneWidget);
      expect(find.text('How NatRing records a live ECG'), findsOneWidget);
      expect(find.text('NatRing BLE & TelemetryBloc pipeline'), findsNothing);
      expect(find.text('The problem'), findsOneWidget);
      expect(find.text('My role'), findsOneWidget);
      expect(find.text('System architecture'), findsOneWidget);
      await tester.scrollUntilVisible(
          find.widgetWithText(ChapterHeading, 'Outcomes'), 400,
          scrollable: find.byType(Scrollable).first);
      expect(find.widgetWithText(ChapterHeading, 'Outcomes'), findsOneWidget);
      await tester.scrollUntilVisible(
          find.widgetWithText(ChapterHeading, 'Lessons'), 400,
          scrollable: find.byType(Scrollable).first);
      expect(find.widgetWithText(ChapterHeading, 'Lessons'), findsOneWidget);
      expect(find.byType(OutcomeNotes), findsOneWidget);
      await tester.scrollUntilVisible(find.text('Back to portfolio'), 800,
          scrollable: find.byType(Scrollable).first);
      expect(find.text('Back to portfolio'), findsOneWidget);
      expect(tester.takeException(), isNull);

      // Mobile
      await tester.binding.setSurfaceSize(const Size(390, 844));
      await tester
          .pumpWidget(_wrap(const NatHealthCaseStudy(), const Size(390, 844)));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('NatHealth case study'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.binding.setSurfaceSize(null);
    });

    testWidgets(
        'EskadeniaCaseStudy renders all chapters and outcomes (Desktop & Mobile)',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1200, 5000));
      await tester.pumpWidget(_wrap(const EskadeniaCaseStudy()));
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.text('ESKADENIA case study'), findsOneWidget);
      expect(find.text('Hospital and university apps'), findsOneWidget);
      expect(find.text('The problem'), findsOneWidget);
      expect(find.text('My role'), findsOneWidget);
      expect(find.text('System architecture'), findsOneWidget);
      expect(find.widgetWithText(ChapterHeading, 'Outcomes'), findsOneWidget);
      expect(find.widgetWithText(ChapterHeading, 'Lessons'), findsOneWidget);
      expect(find.byType(OutcomeNotes), findsOneWidget);
      await tester.scrollUntilVisible(find.text('Back to portfolio'), 800,
          scrollable: find.byType(Scrollable).first);
      expect(find.text('Back to portfolio'), findsOneWidget);
      expect(tester.takeException(), isNull);

      // Mobile
      await tester.binding.setSurfaceSize(const Size(390, 844));
      await tester
          .pumpWidget(_wrap(const EskadeniaCaseStudy(), const Size(390, 844)));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('ESKADENIA case study'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.binding.setSurfaceSize(null);
    });

    testWidgets(
        'SolutionsCaseStudy renders all chapters and outcomes (Desktop & Mobile)',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1200, 5000));
      await tester.pumpWidget(_wrap(const SolutionsCaseStudy()));
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.text('Solutions Now case study'), findsOneWidget);
      expect(find.text('Loyalty rewards and video stories'), findsOneWidget);
      expect(find.text('The problem'), findsOneWidget);
      expect(find.text('My role'), findsOneWidget);
      expect(find.text('System architecture'), findsOneWidget);
      expect(find.widgetWithText(ChapterHeading, 'Outcomes'), findsOneWidget);
      expect(find.widgetWithText(ChapterHeading, 'Lessons'), findsOneWidget);
      expect(find.byType(OutcomeNotes), findsOneWidget);
      await tester.scrollUntilVisible(find.text('Back to portfolio'), 800,
          scrollable: find.byType(Scrollable).first);
      expect(find.text('Back to portfolio'), findsOneWidget);
      expect(tester.takeException(), isNull);

      // Mobile
      await tester.binding.setSurfaceSize(const Size(390, 844));
      await tester
          .pumpWidget(_wrap(const SolutionsCaseStudy(), const Size(390, 844)));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Solutions Now case study'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.binding.setSurfaceSize(null);
    });

    testWidgets(
        'FaisCaseStudy renders all chapters and outcomes (Desktop & Mobile)',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1200, 5000));
      await tester.pumpWidget(_wrap(const FaisCaseStudy()));
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.text('FuAIS case study'), findsOneWidget);
      expect(find.text('Checkout and fitness streaming'), findsOneWidget);
      expect(find.text('The problem'), findsOneWidget);
      expect(find.text('My role'), findsOneWidget);
      expect(find.text('System architecture'), findsOneWidget);
      expect(find.widgetWithText(ChapterHeading, 'Outcomes'), findsOneWidget);
      expect(find.widgetWithText(ChapterHeading, 'Lessons'), findsOneWidget);
      // No measured figures for this role: outcomes are plain statements.
      expect(find.text('99.8%'), findsNothing);
      expect(find.byType(OutcomeNotes), findsOneWidget);
      await tester.scrollUntilVisible(find.text('Back to portfolio'), 800,
          scrollable: find.byType(Scrollable).first);
      expect(find.text('Back to portfolio'), findsOneWidget);
      expect(tester.takeException(), isNull);

      // Mobile
      await tester.binding.setSurfaceSize(const Size(390, 844));
      await tester
          .pumpWidget(_wrap(const FaisCaseStudy(), const Size(390, 844)));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('FuAIS case study'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.binding.setSurfaceSize(null);
    });

    testWidgets(
        'RaqibJoCaseStudy renders all chapters, interactive safety demo, and omits legacy repo links',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1200, 5000));
      await tester.pumpWidget(_wrap(const RaqibJoCaseStudy()));
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.text('RaqibJo case study'), findsOneWidget);
      expect(find.text('RaqibJo'), findsOneWidget);
      expect(find.text('The problem'), findsOneWidget);
      expect(find.text('My role'), findsOneWidget);
      expect(find.text('System architecture'), findsOneWidget);
      expect(find.byKey(const Key('raqibjo_safety_demo')), findsOneWidget);
      expect(find.byType(CaseStudyCorporateHeader), findsNothing);
      await tester.tap(find.byKey(const Key('raqibjo_demo_step_btn')));
      await tester.pumpAndSettle();
      expect(find.textContaining('MapsActivity'), findsWidgets);
      expect(find.widgetWithText(ChapterHeading, 'Outcomes'), findsOneWidget);
      expect(find.widgetWithText(ChapterHeading, 'Lessons'), findsOneWidget);
      expect(find.byType(OutcomeNotes), findsOneWidget);
      await tester.scrollUntilVisible(find.text('Back to portfolio'), 800,
          scrollable: find.byType(Scrollable).first);
      expect(find.text('Back to portfolio'), findsOneWidget);
      expect(tester.takeException(), isNull);

      // Mobile
      await tester.binding.setSurfaceSize(const Size(390, 844));
      await tester
          .pumpWidget(_wrap(const RaqibJoCaseStudy(), const Size(390, 844)));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('RaqibJo case study'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.binding.setSurfaceSize(null);
    });

    testWidgets('AtAGlance renders company metrics properly', (tester) async {
      await tester.binding.setSurfaceSize(const Size(1200, 800));
      await tester
          .pumpWidget(_wrap(const NatHealthCaseStudy(), const Size(1200, 800)));
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(find.byType(CaseStudyAtAGlance), 300,
          scrollable: find.byType(Scrollable).first);
      expect(find.byType(CaseStudyAtAGlance), findsOneWidget);
      expect(find.text('Challenge'), findsOneWidget);
      expect(find.text('What I built'), findsOneWidget);
      expect(find.text('Result'), findsOneWidget);
      await tester.binding.setSurfaceSize(null);
    });

    testWidgets('Outcomes notes render qualitative impact statements',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1200, 800));
      await tester
          .pumpWidget(_wrap(const NatHealthCaseStudy(), const Size(1200, 800)));
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(find.byType(OutcomeNotes), 500,
          scrollable: find.byType(Scrollable).first);
      expect(find.byType(OutcomeNotes), findsOneWidget);
      expect(find.widgetWithText(ChapterHeading, 'Outcomes'), findsOneWidget);
      await tester.binding.setSurfaceSize(null);
    });

    testWidgets(
        'Technical topics open on demand and keep their state after scrolling',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1200, 800));
      await tester
          .pumpWidget(_wrap(const NatHealthCaseStudy(), const Size(1200, 800)));
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.text('ISO-7816 APDU protocol'),
        500,
        scrollable: find.byType(Scrollable).first,
      );
      final topic = find.text('ISO-7816 APDU protocol');
      await tester.ensureVisible(topic);
      await tester.pumpAndSettle();
      final detail = find.text('Hardware-backed signing');
      expect(detail, findsNothing);
      await tester.tap(topic);
      await tester.pumpAndSettle();
      expect(detail, findsOneWidget);
      expect(find.byType(TechStepEntry), findsNWidgets(3));
      await tester.scrollUntilVisible(find.text('Back to portfolio'), 500,
          scrollable: find.byType(Scrollable).first);
      await tester.scrollUntilVisible(topic, -400,
          scrollable: find.byType(Scrollable).first);
      await tester.ensureVisible(topic);
      await tester.pumpAndSettle();
      expect(detail, findsOneWidget);
      await tester.tap(topic);
      await tester.pumpAndSettle();
      expect(detail, findsNothing);
      await tester.binding.setSurfaceSize(null);
    });

    testWidgets('NatRing leads with its own design and keeps the NFC details',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1200, 5000));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester
          .pumpWidget(_wrap(const NatHealthCaseStudy(showNatRing: true)));
      await tester.pump(const Duration(milliseconds: 300));
      expect(
          find.text('NatRing BLE telemetry & TelemetryBloc'), findsOneWidget);
      expect(find.text('ISO-7816 APDU protocol'), findsNothing);
      final otherProject = find.text('How E-Health Gate reads insurance cards');
      await tester.ensureVisible(otherProject);
      await tester.tap(otherProject);
      await tester.pumpAndSettle();
      expect(find.text('ISO-7816 APDU protocol'), findsOneWidget);
      expect(find.textContaining('NatRing had to draw'), findsOneWidget);
    });

    testWidgets(
        'One related study follows contact and the other studies expand on request',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1200, 5000));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(_wrap(const EskadeniaCaseStudy()));
      await tester.pumpAndSettle();
      final contact = tester.getTopLeft(find.text('Discuss a similar project'));
      expect(find.byKey(const ValueKey('related_eskadenia')), findsNothing);
      final next = find.byKey(const ValueKey('related_nathealth'));
      final loc = AppLocalizations.of(tester.element(next))!;
      expect(find.descendant(of: next, matching: find.text(loc.studyNatResult)),
          findsOneWidget);
      expect(find.byKey(const ValueKey('related_fais')), findsNothing);
      final more = find.text(loc.studyMore);
      await tester.ensureVisible(more);
      await tester.tap(more);
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('related_eskadenia')), findsNothing);
      for (final slug in ['nathealth', 'fais', 'solutions', 'raqibjo']) {
        expect(tester.getTopLeft(find.byKey(ValueKey('related_$slug'))).dy,
            greaterThan(contact.dy));
      }
    });

    testWidgets(
        'Technical topics work by keyboard with large text and reduced motion',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(320, 640));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(_wrap(const MediaQuery(
        data: MediaQueryData(
            size: Size(320, 640),
            disableAnimations: true,
            textScaler: TextScaler.linear(2)),
        child: SingleChildScrollView(
          child: TechnicalChapter(
            title: 'Hardware',
            steps: [
              TechStep(
                  layer: 'Ingestion',
                  title: 'Live ECG',
                  body: 'Encrypted batches')
            ],
          ),
        ),
      )));
      expect(find.text('Live ECG'), findsNothing);
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      expect(find.text('Live ECG'), findsOneWidget);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      expect(find.text('Live ECG'), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets(
        'Case study masthead renders corporate verification links; share lives in the toolbar',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1200, 800));
      await tester
          .pumpWidget(_wrap(const NatHealthCaseStudy(), const Size(1200, 800)));
      await tester.pumpAndSettle();

      expect(find.byType(CaseStudyCorporateHeader), findsOneWidget);
      expect(find.byType(CaseStudyToolbarShareButton), findsOneWidget);
      expect(find.text('Company website'), findsOneWidget);
      expect(find.text('Company LinkedIn'), findsOneWidget);
      // One share action, in the toolbar; the masthead no longer repeats it.
      expect(find.text('Share'), findsNothing);

      // Tap toolbar share button
      await tester.tap(find.byType(CaseStudyToolbarShareButton));
      await tester.pump(const Duration(milliseconds: 500));
      if (find.text('COPY LINK').evaluate().isNotEmpty) {
        await tester.tap(find.text('COPY LINK'));
        await tester.pumpAndSettle();
      }

      expect(tester.takeException(), isNull);
      await tester.binding.setSurfaceSize(null);
    });

    testWidgets(
        'CaseStudyReadingCompanion renders top progress bar, reveals dock on scroll, jumps to chapters and back to top',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1200, 800));
      await tester
          .pumpWidget(_wrap(const NatHealthCaseStudy(), const Size(1200, 800)));
      await tester.pump(const Duration(milliseconds: 300));

      // Verify top reading progress bar is present
      expect(find.byType(CaseStudyReadingCompanion), findsOneWidget);

      // Scroll down to trigger the floating chapter dock
      final scrollable = find.byType(Scrollable).first;
      await tester.drag(scrollable, const Offset(0, -600));
      await tester.pumpAndSettle();

      // Tap chapter 2 jump button in companion dock
      final ch2Button = find.byKey(const Key('case_study_chapter_role'));
      expect(ch2Button, findsOneWidget);
      expect(tester.getSize(ch2Button).height, greaterThanOrEqualTo(44));
      Focus.of(tester.element(
              find.descendant(of: ch2Button, matching: find.text('Role'))))
          .requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(tester.getTopLeft(find.text('My role')).dy,
          inInclusiveRange(56, 220));

      // Tap back-to-top pill
      final backToTopButton = find.byKey(const Key('case_study_back_to_top'));
      expect(backToTopButton, findsOneWidget);
      await tester.tap(backToTopButton);
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      await tester.binding.setSurfaceSize(null);
    });

    testWidgets('CaseStudyReadingCompanion adapts cleanly to mobile viewport',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(390, 844));
      await tester
          .pumpWidget(_wrap(const NatHealthCaseStudy(), const Size(390, 844)));
      await tester.pump(const Duration(milliseconds: 300));

      final scrollable = find.byType(Scrollable).first;
      await tester.drag(scrollable, const Offset(0, -600));
      await tester.pumpAndSettle();

      final menu = find.byKey(const Key('case_study_chapter_menu'));
      expect(tester.getSize(menu).height, greaterThanOrEqualTo(48));
      await tester.tap(menu);
      await tester.pumpAndSettle();
      final outcomes = find.byKey(const Key('case_study_chapter_outcomes'));
      expect(outcomes.hitTestable(), findsOneWidget);
      await tester.tap(outcomes);
      await tester.pumpAndSettle();
      expect(outcomes, findsNothing);
      expect(find.descendant(of: menu, matching: find.text('Results')),
          findsOneWidget);
      expect(
          tester.getTopLeft(find.widgetWithText(ChapterHeading, 'Outcomes')).dy,
          inInclusiveRange(40, 230));
      expect(tester.takeException(), isNull);
      await tester.binding.setSurfaceSize(null);
    });

    testWidgets('Escape key closes an open case study route', (tester) async {
      await tester.binding.setSurfaceSize(const Size(1200, 800));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(MaterialApp(
        theme: AppTheme.dark(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: RepositoryProvider<ProjectRepository>(
          create: (_) => TestProjectRepository(),
          child: Builder(
            builder: (ctx) => Scaffold(
              body: ElevatedButton(
                onPressed: () => Navigator.of(ctx).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const EskadeniaCaseStudy(),
                  ),
                ),
                child: const Text('Open'),
              ),
            ),
          ),
        ),
      ));

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(find.text('ESKADENIA case study'), findsOneWidget);

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(find.text('ESKADENIA case study'), findsNothing);
      expect(find.text('Open'), findsOneWidget);
    });

    testWidgets('Case study footer opens the portfolio PDF on mobile',
        (tester) async {
      const size = Size(320, 700);
      await tester.binding.setSurfaceSize(size);
      addTearDown(() => tester.binding.setSurfaceSize(null));
      const launcher = MethodChannel('plugins.flutter.io/url_launcher');
      final messenger = tester.binding.defaultBinaryMessenger;
      final opened = <String>[];
      messenger.setMockMethodCallHandler(launcher, (call) async {
        final arguments = call.arguments as Map<Object?, Object?>;
        opened.add(arguments['url'] as String);
        return true;
      });
      addTearDown(() => messenger.setMockMethodCallHandler(launcher, null));
      await tester.pumpWidget(_wrap(
          const Scaffold(body: CaseStudyFooterCta(slug: 'nathealth')), size));
      final cv = find.widgetWithText(OutlinedButton, 'Download CV (PDF)');
      expect(
          tester.getTopLeft(cv).dy,
          greaterThan(
              tester.getTopLeft(find.text('Discuss a similar project')).dy));
      await tester.tap(cv);
      await tester.pump();
      expect(opened, ['https://alhyari.web.app/cv.pdf']);
      expect(find.text('Back to portfolio'), findsOneWidget);
    });

    testWidgets(
        'Discuss a similar project CTA pops and publishes contact section request',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1200, 900));
      addTearDown(() {
        CaseStudyRouter.pendingSectionRequest.value = null;
        engineeringTopicRequest.value = null;
        tester.binding.setSurfaceSize(null);
      });

      await tester.pumpWidget(MaterialApp(
        theme: AppTheme.dark(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (ctx) => Scaffold(
            body: ElevatedButton(
              onPressed: () => Navigator.of(ctx).push(
                MaterialPageRoute<void>(
                  builder: (_) => const Scaffold(
                    body: CaseStudyFooterCta(slug: 'eskadenia'),
                  ),
                ),
              ),
              child: const Text('Open CTA'),
            ),
          ),
        ),
      ));

      await tester.tap(find.text('Open CTA'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Discuss a similar project'));
      await tester.pumpAndSettle();

      expect(CaseStudyRouter.pendingSectionRequest.value, 'contact');
      expect(find.text('Open CTA'), findsOneWidget);
    });

    testWidgets(
        'Ctrl+K / toolbar search inside CaseStudyScaffold opens Command Palette and jumps to section',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1200, 900));
      addTearDown(() {
        CaseStudyRouter.pendingSectionRequest.value = null;
        engineeringTopicRequest.value = null;
        tester.binding.setSurfaceSize(null);
      });

      await tester.pumpWidget(MaterialApp(
        theme: AppTheme.dark(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: RepositoryProvider<ProjectRepository>(
          create: (_) => TestProjectRepository(),
          child: Builder(
            builder: (ctx) => Scaffold(
              body: ElevatedButton(
                onPressed: () => Navigator.of(ctx).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const EskadeniaCaseStudy(),
                  ),
                ),
                child: const Text('Open Study'),
              ),
            ),
          ),
        ),
      ));

      await tester.tap(find.text('Open Study'));
      await tester.pumpAndSettle();

      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyK);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await tester.pumpAndSettle();

      final searchField = find.byKey(const Key('command_palette_search_field'));
      expect(searchField, findsOneWidget);

      await tester.enterText(searchField, '#engineering/nfc-apdu');
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();

      expect(CaseStudyRouter.pendingSectionRequest.value, isNotNull);
      expect(engineeringTopicRequest.value, 2);
      expect(find.text('Open Study'), findsOneWidget);
    });

    testWidgets(
        'Mobile cold deep-link to #work/nathealth keeps focus inside CaseStudyScaffold so Ctrl+K opens Command Palette',
        (tester) async {
      tester.view.devicePixelRatio = 1.0;
      tester.view.physicalSize = const Size(390, 844);
      final prevSync = UrlSyncService.instance;
      UrlSyncService.debugInstance = _DeepLinkUrlSyncStub('work/nathealth');
      addTearDown(() {
        UrlSyncService.debugInstance = prevSync;
        CaseStudyRouter.pendingSectionRequest.value = null;
        engineeringTopicRequest.value = null;
        tester.view.resetDevicePixelRatio();
        tester.view.resetPhysicalSize();
      });

      await tester.pumpWidget(
        MultiRepositoryProvider(
          providers: [
            RepositoryProvider<ProjectRepository>(
                create: (_) => TestProjectRepository()),
            RepositoryProvider<ExperienceRepository>(
                create: (_) => TestExperienceRepository()),
            RepositoryProvider<SkillRepository>(
                create: (_) => TestSkillRepository()),
          ],
          child: MultiBlocProvider(
            providers: [
              BlocProvider<ThemeBloc>(create: (_) => ThemeBloc()),
              BlocProvider<LocaleBloc>(create: (_) => LocaleBloc()),
            ],
            child: MaterialApp(
              theme: AppTheme.dark(),
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: const HomeScreen(),
            ),
          ),
        ),
      );

      // Pump past AppMotion.idleMount (4000ms) so lazily mounted background
      // mobile sections (including AboutContactPage) finish mounting while the
      // case study is open and cannot steal primary focus.
      for (var i = 0; i < 24; i++) {
        await tester.pump(const Duration(milliseconds: 200));
      }

      expect(CaseStudyRouter.isOpen('nathealth'), isTrue);

      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      final focusCtx = FocusManager.instance.primaryFocus?.context;
      expect(
        focusCtx?.findAncestorWidgetOfExactType<CaseStudyScaffold>(),
        isNotNull,
      );

      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyK);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await tester.pumpAndSettle();

      final searchField = find.byKey(const Key('command_palette_search_field'));
      expect(searchField, findsOneWidget);

      await tester.enterText(searchField, '#work');
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(UrlSyncService.instance.getInitialHash(), 'work');
      expect(CaseStudyRouter.hasOpen, isFalse);
    });
  });
}
