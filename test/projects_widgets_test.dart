import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'helpers/test_data.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_template_parts.dart';

import 'package:profile/features/projects/presentation/widgets/featured_demo_card.dart';
import 'package:profile/features/projects/presentation/widgets/interactive_project_card.dart';
import 'package:profile/features/projects/presentation/widgets/card/body/project_card_cta.dart';
import 'package:profile/features/projects/presentation/widgets/natring_telemetry_diagram.dart';
import 'package:profile/features/projects/presentation/widgets/nfc_architecture_diagram.dart';
import 'package:profile/features/projects/presentation/widgets/raqibjo_showcase_card.dart';

import 'package:profile/features/projects/domain/repositories/project_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:profile/features/projects/presentation/widgets/pipeline_topology_diagram.dart';
import 'package:profile/features/projects/presentation/pages/projects_page.dart';
import 'package:profile/features/projects/presentation/widgets/project_dossier_card.dart';
import 'package:profile/shared/widgets/secondary_button.dart';
import 'package:profile/core/theme/app_theme.dart';
import 'package:profile/core/theme/tokens.dart';

Widget _wrap(Widget child,
    [Size size = const Size(1200, 900),
    bool scrollable = true,
    Locale? locale]) {
  return MaterialApp(
    theme: AppTheme.dark(),
    locale: locale,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: MediaQuery(
      data: MediaQueryData(size: size),
      child: RepositoryProvider<ProjectRepository>(
        create: (_) => TestProjectRepository(),
        child: Scaffold(
          body: scrollable ? SingleChildScrollView(child: child) : child,
        ),
      ),
    ),
  );
}

void main() {
  group('Projects Widgets Test Suite', () {
    testWidgets('PipelineTopologyDiagram renders pipeline topology stages',
        (tester) async {
      final project = testProjects.first; // NatHealth
      await tester.pumpWidget(_wrap(
        PipelineTopologyDiagram(
          project: project,
          isDesktop: true,
          isDark: true,
        ),
      ));
      await tester.pumpAndSettle();

      expect(find.text('Production pipeline topology'), findsOneWidget);
      expect(find.text('NFC APDU'), findsOneWidget);
      expect(find.text('SQLCipher DB'), findsOneWidget);
    });

    testWidgets('NfcArchitectureDiagram renders full node topology',
        (tester) async {
      await tester.pumpWidget(_wrap(
        const NfcArchitectureDiagram(
          isDesktop: true,
          isDark: true,
        ),
      ));
      await tester.pumpAndSettle();

      expect(find.text('System architecture topology'), findsOneWidget);
      expect(find.textContaining('NFC Hardware'), findsOneWidget);
      expect(find.textContaining('APDU Channel'), findsOneWidget);
      expect(find.textContaining('Clean Arch'), findsOneWidget);
      expect(find.textContaining('Background Sync'), findsOneWidget);
      expect(find.textContaining('TPA Backend'), findsOneWidget);
    });

    testWidgets(
        'NatRingTelemetryDiagram renders BLE and TelemetryBloc pipeline',
        (tester) async {
      await tester.pumpWidget(_wrap(
        const NatRingTelemetryDiagram(
          isDesktop: true,
          isDark: true,
        ),
      ));
      await tester.pumpAndSettle();

      expect(find.text('NatRing BLE & TelemetryBloc pipeline'), findsOneWidget);
      expect(find.textContaining('Sensor Stream'), findsOneWidget);
      expect(find.textContaining('TelemetryMapper'), findsOneWidget);
      expect(find.textContaining('SQLCipher ADR-1'), findsOneWidget);
      expect(find.textContaining('TelemetryBloc'), findsWidgets);
      expect(find.textContaining('Live 30s ECG'), findsOneWidget);
    });

    testWidgets(
        'architecture diagrams stack on a phone instead of shrinking the row',
        (tester) async {
      tester.view.devicePixelRatio = 1.0;
      tester.view.physicalSize = const Size(360, 1600);
      addTearDown(tester.view.reset);
      await tester.pumpWidget(_wrap(
        Column(children: [
          const NfcArchitectureDiagram(
            isDesktop: false,
            isDark: true,
            showTitle: false,
          ),
          PipelineTopologyDiagram(
            project: testProjects.first,
            isDesktop: false,
            isDark: true,
            showTitle: false,
          ),
        ]),
        const Size(360, 1600),
      ));
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.arrow_downward_rounded), findsWidgets);
      expect(find.byIcon(Icons.arrow_forward_rounded), findsNothing);
      expect(find.text('System architecture topology'), findsNothing);
      expect(find.text('Production pipeline topology'), findsNothing);
      // Node labels keep their full size: nothing scales them down.
      final label = tester.widget<Text>(find.textContaining('NFC Hardware'));
      expect(label.style!.fontSize, AppTypography.label);
      expect(
        find.ancestor(
          of: find.textContaining('NFC Hardware'),
          matching: find.byType(FittedBox),
        ),
        findsNothing,
      );
    });

    testWidgets('ProjectDossierCard renders label and content', (tester) async {
      await tester.pumpWidget(_wrap(
        const ProjectDossierCard(
          label: 'CORE PROBLEM',
          value: 'Offline medical sync failure under low network bandwidth.',
          accentColor: Colors.red,
          isDesktop: true,
          isDark: true,
        ),
      ));
      await tester.pumpAndSettle();

      expect(find.text('CORE PROBLEM'), findsOneWidget);
      expect(
          find.text(
              'Offline medical sync failure under low network bandwidth.'),
          findsOneWidget);
    });

    testWidgets('ProjectHighlightRow formats prefix and body', (tester) async {
      await tester.pumpWidget(_wrap(
        const ProjectHighlightRow(
          highlight: 'SECURITY: Keystore backed JWT encryption',
          isDesktop: true,
          isDark: true,
        ),
      ));
      await tester.pumpAndSettle();

      expect(find.textContaining('SECURITY:'), findsOneWidget);
      expect(find.textContaining('Keystore backed JWT encryption'),
          findsOneWidget);
    });

    testWidgets(
        'InteractiveProjectCard renders company website and linkedin quick-link buttons',
        (tester) async {
      final project = testProjects.first;
      await tester.pumpWidget(_wrap(
        InteractiveProjectCard(
          project: project,
          index: 0,
          scheme: AppTheme.dark().colorScheme,
          isDesktop: true,
        ),
      ));
      await tester.pumpAndSettle();

      expect(
          find.byTooltip('Visit NatHealth official website'), findsOneWidget);
      expect(find.byTooltip('View NatHealth on LinkedIn'), findsOneWidget);
      expect(find.text('in'), findsOneWidget);
      // No claim badge on the image: the card states its figure below.
      expect(find.text('100% Offline SLA'), findsNothing);
    });

    testWidgets('InteractiveProjectCard reveals implementation on hover',
        (tester) async {
      final project = testProjects.first;
      await tester.pumpWidget(_wrap(
        InteractiveProjectCard(
          project: project,
          index: 0,
          scheme: AppTheme.dark().colorScheme,
          isDesktop: true,
        ),
      ));
      await tester.pumpAndSettle();

      expect(find.text('Problem'), findsNothing);
      expect(find.text('System'), findsNothing);
      final cta = find.byType(ReadCaseStudyCta);
      final top = tester.getTopLeft(cta);
      final outcomeText = find.textContaining('contactless smart-card');
      expect(tester.getTopLeft(outcomeText).dy, lessThan(top.dy));
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: const Offset(10, 20));
      await mouse.moveTo(tester.getCenter(outcomeText));
      await tester.pumpAndSettle();
      expect(tester.getTopLeft(cta).dy, closeTo(top.dy, 2));
      expect(find.text('Problem'), findsOneWidget);
      expect(find.text('System'), findsOneWidget);
      expect(find.text('My role'), findsOneWidget);
      for (final tag in project.stack) {
        expect(find.text(tag), findsOneWidget);
      }
      await mouse.removePointer();
      await tester.pumpAndSettle();
      expect(find.text('System'), findsNothing);
      // No hidden-tags counter like '+3'.
      expect(find.textContaining(RegExp(r'^\+\d+$')), findsNothing);
    });

    testWidgets(
        'Gallery previews expand independently and reset on product change',
        (tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(_wrap(
        const ProjectsPage(),
        const Size(1280, 900),
        false,
      ));
      await tester.pump(const Duration(milliseconds: 250));

      expect(find.byKey(const Key('work_gallery')), findsOneWidget);
      for (var i = 0; i < 4; i++) {
        expect(find.byKey(ValueKey('work_gallery_card_$i')), findsOneWidget);
      }

      // First row renders two cards side by side at equal height.
      final firstRect =
          tester.getRect(find.byKey(const ValueKey('work_gallery_card_0')));
      final secondRect =
          tester.getRect(find.byKey(const ValueKey('work_gallery_card_1')));
      expect(secondRect.left, greaterThan(firstRect.right));
      expect(secondRect.height, closeTo(firstRect.height, 1.0));

      // Section bands, all four case studies, and interactive toggles are present.
      expect(find.text('01 · CLIENT SYSTEMS'), findsOneWidget);
      expect(find.text('02 · LIVE PROTOTYPE & CAPSTONE'), findsOneWidget);
      expect(find.text('NatHealth'), findsOneWidget);
      expect(find.byKey(const Key('nathealth_hero_nfc_btn')), findsOneWidget);
      expect(find.byKey(const Key('nathealth_hero_ring_btn')), findsOneWidget);
      final ringLayer = find.byKey(const Key('nathealth_natring_hero_layer'));
      expect(tester.widget<AnimatedOpacity>(ringLayer).opacity, 0);
      final disclosure = find.text('How I built it').first;
      expect(find.text('My role'), findsNothing);
      await tester.pumpAndSettle();
      final otherAction = find.byType(ReadCaseStudyCta).at(1);
      final beforeExpansion = tester.getTopLeft(otherAction);
      await tester.tap(disclosure);
      await tester.pumpAndSettle();
      expect(tester.getTopLeft(otherAction), beforeExpansion);
      expect(find.text('My role'), findsOneWidget);
      expect(find.text('Problem'), findsOneWidget);
      expect(find.text('System'), findsOneWidget);
      await tester.tap(find.byKey(const Key('nathealth_hero_ring_btn')));
      await tester.pumpAndSettle();
      expect(find.text('My role'), findsNothing);
      await tester.tap(disclosure);
      await tester.pumpAndSettle();
      expect(find.textContaining('TelemetryBloc handles'), findsOneWidget);
      await tester.tap(disclosure);
      await tester.pumpAndSettle();
      expect(tester.widget<AnimatedOpacity>(ringLayer).opacity, 1);
      expect(find.text('NatRing smart-ring companion'), findsOneWidget);
      expect(find.textContaining('continuous ECG waveforms'), findsOneWidget);

      expect(find.text('ESKADENIA Software'), findsOneWidget);
      expect(find.byKey(const Key('featured_demo_jordan_erp')), findsOneWidget);
      expect(
          find.byKey(const Key('featured_capstone_raqibjo')), findsOneWidget);
      expect(find.text('Mizan ERP'), findsOneWidget);
      expect(find.text('RaqibJo'), findsOneWidget);
      final demoRect =
          tester.getRect(find.byKey(const Key('featured_demo_jordan_erp')));
      final capstoneRect =
          tester.getRect(find.byKey(const Key('featured_capstone_raqibjo')));
      expect(capstoneRect.left, greaterThan(demoRect.right));
      expect(capstoneRect.height, closeTo(demoRect.height, 1.0));
      expect(find.byType(ReadCaseStudyCta), findsNWidgets(4));
      expect(tester.takeException(), isNull);
    });

    for (final width in [390.0, 1280.0]) {
      testWidgets('NatRing selection survives opening and returning at $width',
          (tester) async {
        final size = Size(width, 900);
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        await tester.pumpWidget(_wrap(const ProjectsPage(), size, false));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('nathealth_hero_ring_btn')));
        await tester.pumpAndSettle();
        final cta = find.byType(ReadCaseStudyCta).first;
        await tester.ensureVisible(cta);
        await tester.pumpAndSettle();
        await tester.tap(cta);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 400));
        final masthead =
            tester.widget<CaseStudyMasthead>(find.byType(CaseStudyMasthead));
        expect(masthead.heroImagePath, endsWith('/natring.webp'));
        expect(masthead.techStack, contains('Live ECG'));
        expect(find.textContaining('30-second ECG'), findsWidgets);
        await tester.tap(find.byTooltip('Back to portfolio'));
        await tester.pumpAndSettle();
        expect(find.text('NatRing smart-ring companion'), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('ProjectsPage mobile stacks the projects in one column',
        (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(_wrap(
        const ProjectsPage(),
        const Size(390, 844),
        false,
      ));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('projects_list')), findsOneWidget);
      expect(find.text('Project 1 of 6'), findsOneWidget);
      expect(find.text('Project 6 of 6'), findsOneWidget);
      expect(find.text('Swipe up for more projects'), findsOneWidget);
      expect(find.text('My role'), findsNothing);
      await tester.ensureVisible(find.text('How I built it').first);
      await tester.tap(find.text('How I built it').first);
      await tester.pumpAndSettle();
      expect(find.text('My role'), findsOneWidget);
      final cards = find.byType(InteractiveProjectCard);
      final first = tester.getRect(cards.at(0));
      final second = tester.getRect(cards.at(1));
      expect(second.left, first.left);
      expect(second.top, greaterThan(first.bottom));
      expect(tester.takeException(), isNull);
    });

    testWidgets(
        'InteractiveProjectCard activates focus styling when keyboard focused',
        (tester) async {
      final project = testProjects.first;
      await tester.pumpWidget(_wrap(
        InteractiveProjectCard(
          project: project,
          index: 0,
          scheme: AppTheme.dark().colorScheme,
          isDesktop: true,
        ),
      ));
      await tester.pumpAndSettle();

      // Keyboard focus lands on the card's "Read case study" control (the
      // card-wide InkWell is pointer-only).
      final cta = find.descendant(
        of: find.byType(ReadCaseStudyCta),
        matching: find.byType(InkWell),
      );
      expect(cta, findsOneWidget);
      expect(find.text('My role'), findsNothing);
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pumpAndSettle();
      expect(find.text('My role'), findsOneWidget);

      // Card elevation and border should be highlighted
      final container = tester.widget<AnimatedContainer>(
        find
            .descendant(
              of: find.byType(InteractiveProjectCard),
              matching: find.byType(AnimatedContainer),
            )
            .first,
      );
      final decoration = container.foregroundDecoration as BoxDecoration;
      final border = decoration.border as Border;
      expect(border.top.width, equals(1.5));
    });

    testWidgets(
        'FeaturedDemoCard showcases Jordan ERP live demo on desktop and mobile',
        (tester) async {
      await tester.pumpWidget(_wrap(
        const FeaturedDemoCard(isDesktop: true),
      ));
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.byKey(const Key('featured_demo_jordan_erp')), findsOneWidget);
      expect(find.text('Mizan ERP'), findsOneWidget);
      expect(find.text('Mizan sales dashboard'), findsOneWidget);
      expect(find.textContaining('simulated JoFotara'), findsOneWidget);
      final layer = find.byKey(const Key('preview_ar_layer'));
      expect(tester.widget<AnimatedOpacity>(layer).opacity, 0);
      await tester.tap(find.byKey(const Key('preview_ar')));
      await tester.pump();
      expect(tester.widget<AnimatedOpacity>(layer).opacity, 1);
      await tester.pump(const Duration(milliseconds: 50));
      await tester.tap(find.byKey(const Key('preview_en')));
      await tester.pumpAndSettle();
      expect(tester.widget<AnimatedOpacity>(layer).opacity, 0);
      expect(find.byKey(const Key('jordan_erp_launch_btn')), findsOneWidget);
      expect(find.byKey(const Key('jordan_erp_repo_btn')), findsOneWidget);
      expect(find.byType(SecondaryButton), findsOneWidget);
      expect(find.text('mizan-erp.web.app'), findsOneWidget);
      expect(find.text('LIVE'), findsOneWidget);
      expect(tester.takeException(), isNull);

      // Mobile RTL Arabic
      await tester.pumpWidget(_wrap(
        const FeaturedDemoCard(isDesktop: false),
        const Size(390, 844),
        true,
        const Locale('ar'),
      ));
      await tester.pump(const Duration(milliseconds: 200));

      expect(tester.widget<AnimatedOpacity>(layer).opacity, 1);
      expect(find.text('تشغيل العرض المباشر'), findsOneWidget);
      expect(find.text('مستودع GitHub'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets(
        'RaqibJoShowcaseCard renders architecture preview and opens RaqibJo study',
        (tester) async {
      await tester.pumpWidget(_wrap(
        const RaqibJoShowcaseCard(isDesktop: true),
      ));
      await tester.pump(const Duration(milliseconds: 200));

      expect(
          find.byKey(const Key('featured_capstone_raqibjo')), findsOneWidget);
      expect(find.text('RaqibJo'), findsOneWidget);
      expect(find.text('raqibjo · android'), findsOneWidget);
      expect(find.text('Safety architecture & telemetry'), findsOneWidget);
      expect(find.text('CAPSTONE'), findsOneWidget);
      expect(find.text('Android (Java)'), findsOneWidget);
      expect(find.byKey(const Key('raqibjo_read_study_btn')), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.tap(find.byKey(const Key('raqibjo_read_study_btn')));
      await tester.pumpAndSettle();
      expect(find.text('RaqibJo case study'), findsOneWidget);
    });
  });
}
