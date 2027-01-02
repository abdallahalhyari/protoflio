import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'helpers/test_data.dart';
import 'package:profile/core/bloc/locale/locale_bloc.dart';
import 'package:profile/core/bloc/theme/theme_bloc.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/features/engineering/data/datasources/architecture_data.dart';

import 'package:profile/features/shell/presentation/controllers/home_controller.dart';
import 'package:profile/features/projects/presentation/pages/projects_page.dart';
import 'package:profile/features/about/presentation/widgets/credential_sheet.dart';
import 'package:profile/features/shell/presentation/widgets/desktop_toolbar.dart';
import 'package:profile/features/engineering/presentation/widgets/layer_stack.dart';
import 'package:profile/features/engineering/presentation/widgets/engineering_header.dart';
import 'package:profile/features/experience/presentation/widgets/experience_card.dart';
import 'package:profile/features/experience/presentation/widgets/experience_header.dart';
import 'package:profile/features/shell/presentation/widgets/folio_bar.dart';
import 'package:profile/features/intro/presentation/widgets/intro_cta_row.dart';
import 'package:profile/features/shell/presentation/widgets/mobile_app_bar.dart';
import 'package:profile/features/shell/presentation/widgets/mobile_nav_sheet.dart';
import 'package:profile/features/shell/presentation/widgets/app_bar/app_bar_audio_toggle.dart';
import 'package:profile/features/shell/presentation/widgets/app_bar/app_bar_language_toggle.dart';
import 'package:profile/features/shell/presentation/widgets/scroll_to_top_button.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/features/projects/presentation/widgets/pipeline_topology_diagram.dart';
import 'package:profile/shared/widgets/screen_shell.dart';
import 'package:profile/shared/widgets/tactile_step_button.dart';
import 'package:profile/features/skills/presentation/widgets/skills_header.dart';
import 'package:profile/core/theme/app_theme.dart';

HomeController _mockController({int initialPage = 0}) {
  final pageNotifier = ValueNotifier<int>(initialPage);
  return HomeController(
    pageIndex: pageNotifier,
    showScrollToTop: ValueNotifier<bool>(false),
    pageCount: 7,
    goTo: (int page, {bool syncUrl = true}) {
      pageNotifier.value = page;
    },
    next: () {},
    prev: () {},
    scrollToMobileSection: (int page, {bool syncUrl = true}) {},
    downloadResume: () async {},
  );
}

Widget _wrapWithHarness({
  required Widget child,
  Size size = const Size(1200, 900),
  HomeController? controller,
}) {
  final ctrl = controller ?? _mockController();
  return MultiBlocProvider(
    providers: [
      BlocProvider<ThemeBloc>(create: (_) => ThemeBloc()),
      BlocProvider<LocaleBloc>(create: (_) => LocaleBloc()),
    ],
    child: MaterialApp(
      theme: AppTheme.dark(),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: HomeControllerScope(
        controller: ctrl,
        child: MediaQuery(
          data: MediaQueryData(size: size),
          child: Scaffold(body: child),
        ),
      ),
    ),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Accessibility & Screen Reader Audit — Interactive Controls', () {
    testWidgets('DesktopToolbar buttons declare button and toggled semantics',
        (tester) async {
      await tester.pumpWidget(_wrapWithHarness(child: const DesktopToolbar()));
      await tester.pumpAndSettle();

      // Language picker puck
      final langSemantics = find.byWidgetPredicate(
        (w) =>
            w is Semantics &&
            w.properties.button == true &&
            (w.properties.label?.contains('Change language') ?? false),
      );
      expect(langSemantics, findsOneWidget);

      // Theme toggle puck
      final themeSemantics = find.byWidgetPredicate(
        (w) =>
            w is Semantics &&
            w.properties.button == true &&
            w.properties.toggled != null &&
            (w.properties.label?.contains('mode') ?? false),
      );
      expect(themeSemantics, findsOneWidget);

      final sound = SoundService.instance.isEnabled;
      final initial = sound.value;
      addTearDown(() => sound.value = initial);
      final menu = find.byKey(const Key('toolbar_more'));
      expect(find.text('Enable sound effects'), findsNothing);
      await tester.tap(menu);
      await tester.pumpAndSettle();
      expect(
          find.ancestor(
            of: find.textContaining('sound effects'),
            matching: find.byWidgetPredicate(
                (w) => w is Semantics && w.properties.toggled == initial),
          ),
          findsOneWidget);
      await tester.tap(find.textContaining('sound effects'));
      await tester.pumpAndSettle();
      expect(sound.value, !initial);
      expect(find.textContaining('sound effects'), findsNothing);
    });

    testWidgets('MobileAppBar declares semantics for quick controls and menu',
        (tester) async {
      await tester.pumpWidget(_wrapWithHarness(
        size: const Size(500, 800),
        child: MobileAppBar(onMenuPressed: () {}),
      ));
      await tester.pumpAndSettle();

      // Brand logo
      expect(
        find.byWidgetPredicate((w) =>
            w is Semantics &&
            w.properties.button == true &&
            (w.properties.label?.contains('Abdallah') ?? false)),
        findsOneWidget,
      );

      // Language quick control
      expect(
        find.byWidgetPredicate((w) =>
            w is Semantics &&
            w.properties.button == true &&
            (w.properties.label?.contains('Change language') ?? false)),
        findsOneWidget,
      );

      // Theme quick control
      expect(
        find.byWidgetPredicate((w) =>
            w is Semantics &&
            w.properties.button == true &&
            w.properties.toggled != null &&
            (w.properties.label?.contains('mode') ?? false)),
        findsOneWidget,
      );

      expect(find.byIcon(Icons.volume_off_rounded), findsNothing);
      expect(find.byIcon(Icons.volume_up_rounded), findsNothing);

      // Menu button
      expect(
        find.byWidgetPredicate((w) =>
            w is Semantics &&
            w.properties.button == true &&
            (w.properties.label?.contains('navigation menu') ?? false)),
        findsOneWidget,
      );
    });

    testWidgets('Mobile menu exposes a labeled sound switch', (tester) async {
      const size = Size(320, 568);
      await tester.binding.setSurfaceSize(size);
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(_wrapWithHarness(
        size: size,
        child: MobileNavSheet(
            activeIndex: 0, onSelectSection: (_) {}, onDownloadResume: () {}),
      ));
      await tester.pumpAndSettle();
      final audio = find.byType(AppBarAudioToggle);
      await tester.ensureVisible(audio);
      await tester.pumpAndSettle();
      expect(audio.hitTestable(), findsOneWidget);
      expect(
          find.byWidgetPredicate((w) =>
              w is Semantics &&
              w.properties.button == true &&
              w.properties.toggled != null &&
              (w.properties.label?.contains('sound effects') ?? false)),
          findsOneWidget);
    });

    testWidgets(
        'ExperienceCard declares container semantics and action buttons',
        (tester) async {
      final exp = testExperience.first;
      await tester.pumpWidget(_wrapWithHarness(
        child: SingleChildScrollView(
            child: ExperienceCard(
          exp: exp,
          scheme: AppTheme.dark().colorScheme,
          isDesktop: true,
        )),
      ));
      await tester.pumpAndSettle();

      // Card container semantics
      final cardSemantics = find.byWidgetPredicate(
        (w) =>
            w is Semantics &&
            w.container &&
            (w.properties.label?.contains(exp.company) ?? false),
      );
      expect(cardSemantics, findsOneWidget);

      // Company pills (Website / LinkedIn) are links, named once.
      if (exp.websiteUrl != null || exp.linkedinUrl != null) {
        final actionPillSemantics = find.byWidgetPredicate(
          (w) =>
              w is Semantics &&
              w.properties.link == true &&
              w.properties.linkUrl != null &&
              (w.properties.label?.contains(exp.company) ?? false),
        );
        expect(actionPillSemantics, findsNothing);
        await tester.tap(find.text('Role details'));
        await tester.pumpAndSettle();
        expect(actionPillSemantics, findsWidgets);
      }
    });

    testWidgets('toolbar menu opens keyboard shortcut help', (tester) async {
      await tester.pumpWidget(_wrapWithHarness(
        child: const DesktopToolbar(),
      ));
      await tester.pumpAndSettle();

      final more = find.byKey(const Key('toolbar_more'));
      expect(
          find.byTooltip(
              MaterialLocalizations.of(tester.element(more)).moreButtonTooltip),
          findsOneWidget);
      await tester.tap(more);
      await tester.pumpAndSettle();
      final item = find.text('Keyboard shortcuts');
      expect(item, findsOneWidget);
      await tester.tap(item);
      await tester.pumpAndSettle();
      expect(find.byType(Dialog), findsOneWidget);
      expect(item, findsOneWidget);
    });

    testWidgets('IntroCtaRow names its contact action', (tester) async {
      await tester.pumpWidget(_wrapWithHarness(
        child: IntroCtaRow(
          onViewWork: () {},
          onContact: () {},
        ),
      ));
      await tester.pumpAndSettle();
      expect(find.bySemanticsLabel('Start a conversation'), findsOneWidget);
      expect(
        find.byWidgetPredicate((w) =>
            w is Semantics &&
            w.properties.button == true &&
            (w.properties.label?.contains('Copy email') ?? false)),
        findsNothing,
        reason: 'copy-email moved off the cover to About & Contact',
      );
    });
  });

  group(
      'Accessibility & Screen Reader Audit — Heading Landmarks (header: true)',
      () {
    testWidgets('ProjectsPage declares header landmark on section title',
        (tester) async {
      await tester.pumpWidget(_wrapWithHarness(child: const ProjectsPage()));
      await tester.pumpAndSettle();

      final headerFinder = find.byWidgetPredicate(
        (w) => w is Semantics && w.properties.header == true,
      );
      expect(headerFinder, findsWidgets);
    });

    testWidgets('EngineeringHeader declares header landmark', (tester) async {
      await tester.pumpWidget(_wrapWithHarness(
        child: const EngineeringHeader(isDesktop: true),
      ));
      await tester.pumpAndSettle();

      final headerFinder = find.byWidgetPredicate(
        (w) => w is Semantics && w.properties.header == true,
      );
      expect(headerFinder, findsOneWidget);
    });

    testWidgets('ExperienceHeader declares header landmark', (tester) async {
      await tester.pumpWidget(_wrapWithHarness(
        child: const ExperienceHeader(isDesktop: true),
      ));
      await tester.pumpAndSettle();

      final headerFinder = find.byWidgetPredicate(
        (w) => w is Semantics && w.properties.header == true,
      );
      expect(headerFinder, findsOneWidget);
    });

    testWidgets('SkillsHeader declares header landmark', (tester) async {
      await tester.pumpWidget(_wrapWithHarness(
        child: const SkillsHeader(isDesktop: true),
      ));
      await tester.pumpAndSettle();

      final headerFinder = find.byWidgetPredicate(
        (w) => w is Semantics && w.properties.header == true,
      );
      expect(headerFinder, findsOneWidget);
    });

    testWidgets('Contact sheet declares its question as a header landmark',
        (tester) async {
      await tester.pumpWidget(_wrapWithHarness(
        // In the app the sheet always sits inside the page's scroll shell.
        child: SingleChildScrollView(
          child: CredentialSheet(
            part: CredentialSheetPart.reach,
            isDesktop: true,
            onSendEmail: () {},
            onCopyEmail: () {},
            onOpenUrl: (_) {},
            onOpenCv: () {},
          ),
        ),
      ));
      await tester.pumpAndSettle();

      final headerFinder = find.byWidgetPredicate(
        (w) => w is Semantics && w.properties.header == true,
      );
      expect(headerFinder, findsOneWidget);
    });
  });

  group(
      'Accessibility & Screen Reader Audit — Diagrams, Metric Cards, Folio & Shell',
      () {
    testWidgets('LayerStack declares container semantics with the layer count',
        (tester) async {
      final topic = kArchitectureTopics.first;
      await tester.pumpWidget(_wrapWithHarness(
        child: LayerStack(topic: topic),
      ));
      await tester.pumpAndSettle();

      final diagramFinder = find.byWidgetPredicate(
        (w) =>
            w is Semantics &&
            w.container &&
            (w.properties.label?.contains('Layers of') ?? false),
      );
      expect(diagramFinder, findsOneWidget);
    });

    testWidgets(
        'PipelineTopologyDiagram declares container semantics with stage flow',
        (tester) async {
      final project = testProjects.first;
      await tester.pumpWidget(_wrapWithHarness(
        child: PipelineTopologyDiagram(
          project: project,
          isDesktop: true,
          isDark: true,
        ),
      ));
      await tester.pumpAndSettle();

      final pipelineFinder = find.byWidgetPredicate(
        (w) =>
            w is Semantics &&
            w.container &&
            (w.properties.label?.contains('Pipeline architecture') ?? false),
      );
      expect(pipelineFinder, findsOneWidget);
    });

    testWidgets('FolioBar is its own node with a button to the next section',
        (tester) async {
      final controller = _mockController(initialPage: 2);
      await tester.pumpWidget(_wrapWithHarness(
        controller: controller,
        child: const FolioBar(),
      ));
      await tester.pumpAndSettle();

      // The top nav marks the current section (selected); the folio bar
      // only offers the next one, inside its own semantics boundary.
      expect(
        find.descendant(
          of: find.byType(FolioBar),
          matching:
              find.byWidgetPredicate((w) => w is Semantics && w.container),
        ),
        findsWidgets,
      );
      expect(
        find.byWidgetPredicate((w) =>
            w is Semantics &&
            w.properties.button == true &&
            (w.properties.label?.startsWith('Next: ') ?? false)),
        findsOneWidget,
      );
    });

    testWidgets('AppScreenShell wraps page content in Semantics container',
        (tester) async {
      await tester.pumpWidget(_wrapWithHarness(
        child: const AppScreenShell(
          child: Text('Screen Shell Content'),
        ),
      ));
      await tester.pumpAndSettle();

      final shellFinder = find.byWidgetPredicate(
        (w) => w is Semantics && w.container,
      );
      expect(shellFinder, findsWidgets);
    });

    testWidgets('Touch controls satisfy minimum interactive tap dimensions',
        (tester) async {
      await tester.pumpWidget(_wrapWithHarness(
        child: Wrap(
          spacing: 12,
          children: [
            TactileStepButton(
              tooltip: 'Next item',
              icon: Icons.arrow_forward_rounded,
              onPressed: () {},
            ),
            ScrollToTopButton(onPressed: () {}),
            const AppBarLanguageToggle(),
          ],
        ),
      ));
      await tester.pumpAndSettle();

      final stepSize = tester.getSize(find.byType(TactileStepButton));
      expect(stepSize.width, greaterThanOrEqualTo(48));
      expect(stepSize.height, greaterThanOrEqualTo(48));

      final topSize = tester.getSize(find.byType(ScrollToTopButton));
      expect(topSize.width, greaterThanOrEqualTo(48));
      expect(topSize.height, greaterThanOrEqualTo(48));

      final langSize = tester.getSize(find.byType(AppBarLanguageToggle));
      expect(langSize.width, greaterThanOrEqualTo(44));
      expect(langSize.height, greaterThanOrEqualTo(44));
    });
  });
}
