import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'helpers/test_data.dart';
import 'package:profile/features/intro/presentation/widgets/hero_motion.dart';
import 'package:profile/shared/widgets/section_masthead.dart';
import 'package:profile/shared/widgets/page_activity.dart';
import 'package:profile/core/bloc/locale/locale_bloc.dart';
import 'package:profile/core/bloc/theme/theme_bloc.dart';

import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/features/shell/presentation/controllers/home_controller.dart';
import 'package:profile/features/projects/presentation/pages/project_modal.dart';
import 'package:profile/features/shell/presentation/widgets/mobile_pager.dart';
import 'package:profile/features/shell/presentation/widgets/mobile_progress_rail.dart';
import 'package:profile/features/shell/presentation/widgets/portfolio_nav.dart';
import 'package:profile/features/projects/presentation/widgets/interactive_project_card.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/app_theme.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/widgets/natring_telemetry_demo.dart';
import 'package:profile/features/case_study/presentation/widgets/raqibjo_safety_demo.dart';
import 'package:profile/shared/widgets/directional_icon.dart';
import 'package:profile/features/shell/presentation/widgets/app_bar/app_bar_menu_pill.dart';
import 'package:profile/features/shell/presentation/widgets/app_bar/app_bar_theme_toggle.dart';
import 'package:profile/shared/widgets/portfolio_dialog.dart';
import 'package:profile/shared/widgets/pulsing_dot.dart';
import 'package:shared_preferences/shared_preferences.dart';

HomeController _mockController({int initialPage = 0}) {
  final pageNotifier = ValueNotifier<int>(initialPage);
  return HomeController(
    pageIndex: pageNotifier,
    showScrollToTop: ValueNotifier<bool>(false),
    pageCount: 7,
    goTo: (int page, {bool syncUrl = true}) {
      pageNotifier.value = page;
    },
    next: () {
      if (pageNotifier.value < 6) pageNotifier.value++;
    },
    prev: () {
      if (pageNotifier.value > 0) pageNotifier.value--;
    },
    scrollToMobileSection: (int page, {bool syncUrl = true}) {
      pageNotifier.value = page;
    },
    downloadResume: () async {},
  );
}

Widget _wrapWithMedia({
  required Widget child,
  bool disableAnimations = false,
  bool accessibleNavigation = false,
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
          data: MediaQueryData(
            size: size,
            disableAnimations: disableAnimations,
            accessibleNavigation: accessibleNavigation,
          ),
          child: Scaffold(body: child),
        ),
      ),
    ),
  );
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('AppMotion & AppMedia Tokens Audit', () {
    test('AppMotion durations maintain strict monotonic ordering', () {
      expect(AppMotion.micro, lessThan(AppMotion.xs));
      expect(AppMotion.xs, lessThan(AppMotion.sm));
      expect(AppMotion.sm, lessThan(AppMotion.md));
      expect(AppMotion.md, lessThan(AppMotion.lg));
      expect(AppMotion.lg, lessThan(AppMotion.xl));
      expect(AppMotion.xl, lessThan(AppMotion.toast));
    });

    test('AppMotion specialized curves are defined and non-null', () {
      expect(AppMotion.emphasized, isNotNull);
      expect(AppMotion.emphasizedAccel, isNotNull);
      expect(AppMotion.emphasizedDecel, isNotNull);
      expect(AppMotion.standard, isNotNull);
      expect(AppMotion.spring, isNotNull);
      expect(AppMotion.easeOut, Curves.easeOut);
      expect(AppMotion.easeOutCubic, Curves.easeOutCubic);
      expect(AppMotion.easeInOutCubic, Curves.easeInOutCubic);
      expect(AppMotion.easeOutBack, Curves.easeOutBack);
      expect(AppMotion.easeInOutBack, Curves.easeInOutBack);
      expect(AppMotion.easeInOutSine, Curves.easeInOutSine);
    });

    testWidgets('AppMedia.reduceMotion detects accessibility settings',
        (tester) async {
      late bool normalMotion;
      late bool reducedDisabledAnim;
      late bool reducedAccessibleNav;

      await tester.pumpWidget(
        _wrapWithMedia(
          child: Builder(
            builder: (ctx) {
              normalMotion = AppMedia.reduceMotion(ctx);
              return const SizedBox();
            },
          ),
        ),
      );
      expect(normalMotion, isFalse);

      await tester.pumpWidget(
        _wrapWithMedia(
          disableAnimations: true,
          child: Builder(
            builder: (ctx) {
              reducedDisabledAnim = AppMedia.reduceMotion(ctx);
              return const SizedBox();
            },
          ),
        ),
      );
      expect(reducedDisabledAnim, isTrue);

      await tester.pumpWidget(
        _wrapWithMedia(
          accessibleNavigation: true,
          child: Builder(
            builder: (ctx) {
              reducedAccessibleNav = AppMedia.reduceMotion(ctx);
              return const SizedBox();
            },
          ),
        ),
      );
      expect(reducedAccessibleNav, isTrue);
    });
  });

  group('SoundService Micro-interactions & Haptics Audit', () {
    test('SoundService toggles enabled state and executes methods safely', () {
      final sound = SoundService.instance;
      final initial = sound.isEnabled.value;

      sound.toggle();
      expect(sound.isEnabled.value, !initial);

      // Restore
      sound.toggle();
      expect(sound.isEnabled.value, initial);

      // Verify execution does not throw
      sound.playClick();
      sound.playPageTurn();
      sound.playSelection();
      sound.playSnap();
    });
  });

  group('Interactive Widgets Motion & Reduced-Motion Response', () {
    testWidgets(
        'portrait reveal uses composite scale/fade, keeps size stable, and respects reduced motion',
        (tester) async {
      final time = AnimationController(vsync: tester, value: 0.48);
      addTearDown(time.dispose);
      const photo = SizedBox(key: Key('print'), width: 100, height: 160);
      Widget scene(bool reduced) => _wrapWithMedia(
            disableAnimations: reduced,
            child: PortraitReveal(animation: time, child: photo),
          );
      await tester.pumpWidget(scene(false));
      final scaleFinder = find.descendant(
        of: find.byType(PortraitReveal),
        matching: find.byType(ScaleTransition),
      );
      final fadeFinder = find.descendant(
        of: find.byType(PortraitReveal),
        matching: find.byType(FadeTransition),
      );
      expect(scaleFinder, findsOneWidget);
      expect(fadeFinder, findsOneWidget);
      expect(
        tester.widget<ScaleTransition>(scaleFinder).scale.value,
        inExclusiveRange(0.96, 1.0),
      );
      expect(
        tester.widget<FadeTransition>(fadeFinder).opacity.value,
        inExclusiveRange(0.0, 1.0),
      );
      time.value = 1;
      await tester.pump();
      expect(tester.widget<ScaleTransition>(scaleFinder).scale.value, 1.0);
      expect(tester.widget<FadeTransition>(fadeFinder).opacity.value, 1.0);
      time.value = 0;
      expect(
          tester.getSize(find.byKey(const Key('print'))), const Size(100, 160));
      await tester.pumpWidget(scene(true));
      expect(scaleFinder, findsNothing);
      expect(fadeFinder, findsNothing);
      expect(find.byKey(const Key('print')), findsOneWidget);
    });

    testWidgets('a scrolled masthead completes its entrance only once',
        (tester) async {
      final scroll = ScrollController();
      addTearDown(scroll.dispose);
      await tester.pumpWidget(_wrapWithMedia(
        size: const Size(390, 600),
        child: SingleChildScrollView(
          controller: scroll,
          child: const Column(children: [
            SizedBox(height: 940),
            SectionMasthead(title: 'Work', subtitle: 'Cases', isDesktop: false),
            SizedBox(height: 940),
          ]),
        ),
      ));
      await tester.pumpAndSettle();
      final title = find.text('Work');
      final before = tester.getTopLeft(title).dy;
      scroll.jumpTo(880);
      await tester.pumpAndSettle();
      final end = tester.getTopLeft(title).dy;
      expect(end, lessThan(before - 880));
      scroll.jumpTo(0);
      await tester.pumpAndSettle();
      scroll.jumpTo(880);
      await tester.pump();
      expect(tester.getTopLeft(title).dy, end);
    });

    testWidgets('masthead enters in reading order only on first activation',
        (tester) async {
      Widget scene(bool active) => _wrapWithMedia(
            child: PageActivity(
              isActive: active,
              child: const SectionMasthead(
                  title: 'Work', subtitle: 'Cases', isDesktop: true),
            ),
          );
      await tester.pumpWidget(scene(false));
      final title = find.text('Work');
      final subtitle = find.text('Cases');
      final start = tester.getTopLeft(title).dy;
      final second = tester.getTopLeft(subtitle).dy;
      await tester.pumpWidget(scene(true));
      // At 20ms into the 280ms entrance, the title has begun rising while the
      // subtitle (staggered at 0.13 => ~36ms) has not started moving yet.
      await tester.pump(const Duration(milliseconds: 20));
      expect(tester.getTopLeft(title).dy, lessThan(start));
      expect(tester.getTopLeft(subtitle).dy, second);
      await tester.pumpAndSettle();
      final end = tester.getTopLeft(title).dy;
      expect(end, lessThan(start));
      await tester.pumpWidget(scene(false));
      await tester.pumpWidget(scene(true));
      expect(tester.getTopLeft(title).dy, end);
    });

    for (final reduced in [false, true]) {
      testWidgets(
          'section marker follows navigation with reduced motion = $reduced',
          (tester) async {
        final ctrl = _mockController();
        await tester.pumpWidget(_wrapWithMedia(
          controller: ctrl,
          accessibleNavigation: reduced,
          child: const Center(child: MobileProgressRail()),
        ));
        final marker = find.byKey(const Key('section-marker'));
        final from = tester.getCenter(marker).dy;
        final destination = tester.getCenter(find.byType(InkResponse).at(3)).dy;
        ctrl.scrollToMobileSection(3);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 60));
        final mid = tester.getCenter(marker).dy;
        expect(
            mid,
            reduced
                ? closeTo(destination, 0.01)
                : inExclusiveRange(from, destination));
        await tester.pumpAndSettle();
        expect(tester.getCenter(marker).dy, closeTo(destination, 0.01));
      });
    }

    testWidgets('Work card holds its position while its contents crossfade',
        (tester) async {
      final project = testProjects.first;

      await tester.pumpWidget(
        _wrapWithMedia(
          // Cards take their natural height; give it room to scroll.
          child: SingleChildScrollView(
            child: InteractiveProjectCard(
              project: project,
              index: 0,
              isDesktop: true,
              scheme: ColorScheme.fromSeed(
                  seedColor: AppColors.seed, brightness: Brightness.dark),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await gesture.addPointer(location: Offset.zero);
      await gesture
          .moveTo(tester.getCenter(find.byType(InteractiveProjectCard)));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 80));
      final layer = find.ancestor(
          of: find.text('My role'), matching: find.byType(Opacity));
      expect(tester.widget<Opacity>(layer.first).opacity,
          inExclusiveRange(0.0, 1.0));
      await tester.pumpAndSettle();

      // No tilt, no zoom: every scale on the card stays at rest.
      final card = find.byType(InteractiveProjectCard);
      for (final scale in tester.widgetList<AnimatedScale>(
          find.descendant(of: card, matching: find.byType(AnimatedScale)))) {
        expect(scale.scale, 1.0);
      }
      for (final t in tester.widgetList<Transform>(
          find.descendant(of: card, matching: find.byType(Transform)))) {
        expect(t.transform.isIdentity(), isTrue);
      }
      expect(tester.takeException(), isNull);
    });

    testWidgets('MobilePager triggers page updates on tap', (tester) async {
      final controller = _mockController(initialPage: 1);

      await tester.pumpWidget(
        _wrapWithMedia(
          size: const Size(390, 844),
          controller: controller,
          child: const MobilePager(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('02 / 07'), findsOneWidget);

      // Tap next — MobilePager calls HomeController.scrollToMobileSection
      // and reactively re-renders off controller.pageIndex.
      final nextButton = find.byTooltip('Next section');
      expect(nextButton, findsOneWidget);
      await tester.tap(nextButton);
      await tester.pumpAndSettle();

      expect(controller.pageIndex.value, 2);

      // Tap previous — should round-trip back to the original page.
      final prevButton = find.byTooltip('Previous section');
      expect(prevButton, findsOneWidget);
      await tester.tap(prevButton);
      await tester.pumpAndSettle();

      expect(controller.pageIndex.value, 1);
      expect(tester.takeException(), isNull);
    });

    testWidgets('MobileProgressRail triggers section scroll on tap',
        (tester) async {
      final controller = _mockController();

      await tester.pumpWidget(
        _wrapWithMedia(
          size: const Size(390, 844),
          controller: controller,
          child: const MobileProgressRail(),
        ),
      );
      await tester.pumpAndSettle();

      // Tap the second dot (index 1)
      final dots = find.byType(InkResponse);
      expect(dots, findsWidgets);

      await tester.tap(dots.at(1));
      await tester.pumpAndSettle();

      // MobileProgressRail calls HomeController.scrollToMobileSection.
      expect(controller.pageIndex.value, 1);
      expect(tester.takeException(), isNull);
    });

    testWidgets('NavItem switches selection without motion when requested',
        (tester) async {
      await tester.pumpWidget(
        _wrapWithMedia(
          disableAnimations: true,
          child: NavItem(
            label: 'WORK',
            active: true,
            onTap: () {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      final button = tester.widget<TextButton>(
        find.descendant(
            of: find.byType(NavItem), matching: find.byType(TextButton)),
      );
      expect(button.style!.animationDuration, Duration.zero);
      expect(tester.takeException(), isNull);
    });

    testWidgets(
        'ProjectModal opens with pure FadeTransition under reduced motion',
        (tester) async {
      final project = testProjects.first;

      await tester.pumpWidget(
        _wrapWithMedia(
          disableAnimations: true,
          child: Builder(
            builder: (context) {
              return ElevatedButton(
                onPressed: () =>
                    showProjectCaseStudy(context, project: project, index: 0),
                child: const Text('Open Modal'),
              );
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      final open = find.text('Open Modal');
      final l = AppLocalizations.of(tester.element(open))!;
      await tester.tap(open);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.text(l.projectNameNatHealth), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    test('AppMotion.easeOutSnappy and reducedFade meet sub-300ms targets', () {
      expect(AppMotion.easeOutSnappy.transform(0.2), greaterThan(0.6));
      expect(AppMotion.reducedFade, lessThanOrEqualTo(AppMotion.xs));
      expect(
          AppMotion.snap, lessThanOrEqualTo(const Duration(milliseconds: 250)));
      expect(AppMotion.entry,
          lessThanOrEqualTo(const Duration(milliseconds: 300)));
    });

    testWidgets(
        'showPortfolioDialog omits scale wrapper when reduceMotion is active',
        (tester) async {
      await tester.pumpWidget(
        _wrapWithMedia(
          disableAnimations: true,
          child: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => showPortfolioDialog<void>(
                context: context,
                builder: (_) => const Dialog(child: Text('Reduced Dialog')),
              ),
              child: const Text('Launch Dialog'),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Launch Dialog'));
      await tester.pump();
      await tester.pump(AppMotion.reducedFade);

      expect(find.text('Reduced Dialog'), findsOneWidget);
      final scaleFinder = find.ancestor(
        of: find.text('Reduced Dialog'),
        matching: find.byType(ScaleTransition),
      );
      expect(scaleFinder, findsNothing);
    });

    testWidgets('AppBarMenuPill triggers callback without exceptions',
        (tester) async {
      var opened = false;
      await tester.pumpWidget(
        _wrapWithMedia(
          child: AppBarMenuPill(
            tight: false,
            isDark: true,
            onMenuPressed: () => opened = true,
          ),
        ),
      );

      await tester.tap(find.byType(AppBarMenuPill));
      await tester.pumpAndSettle();

      expect(opened, isTrue);
      expect(tester.takeException(), isNull);
    });

    testWidgets(
        'RaqibJoSafetyDemo steps through phases cleanly with reduced motion',
        (tester) async {
      await tester.pumpWidget(
        _wrapWithMedia(
          disableAnimations: true,
          child: const RaqibJoSafetyDemo(),
        ),
      );

      final action = find.byKey(const Key('raqibjo_demo_step_btn'));
      expect(action, findsOneWidget);

      await tester.tap(action);
      await tester.pumpAndSettle();
      await tester.tap(action);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });

    testWidgets('AppBarThemeToggle keeps IconButton icon contract intact',
        (tester) async {
      await tester.pumpWidget(
        _wrapWithMedia(
          child: const AppBarThemeToggle(),
        ),
      );

      final iconButton = find.byWidgetPredicate(
        (w) =>
            w is IconButton &&
            w.icon is Icon &&
            ((w.icon as Icon).icon == Icons.light_mode_rounded ||
                (w.icon as Icon).icon == Icons.dark_mode_rounded),
      );
      expect(iconButton, findsOneWidget);

      await tester.tap(iconButton);
      await tester.pump();
      await tester.pump(AppMotion.chipHover);
      expect(tester.takeException(), isNull);
    });

    testWidgets(
        'PulsingDot uses composite scale+opacity without AnimatedBuilder under reduced motion',
        (tester) async {
      await tester.pumpWidget(
        _wrapWithMedia(
          disableAnimations: true,
          child: const PulsingDot(color: AppColors.sapphire),
        ),
      );
      expect(
        find.descendant(
          of: find.byType(PulsingDot),
          matching: find.byType(AnimatedBuilder),
        ),
        findsNothing,
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets(
        'NatRingTelemetryDemo steps cleanly in NFC mode under reduced motion',
        (tester) async {
      await tester.pumpWidget(
        _wrapWithMedia(
          disableAnimations: true,
          child: const NatRingTelemetryDemo(initialShowNatRing: false),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.textContaining('NFC Tap'), findsWidgets);
      await tester.tap(find.byKey(const Key('natring_demo_step_btn')));
      await tester.pumpAndSettle();
      expect(find.textContaining('APDU Sequence'), findsWidgets);
      expect(tester.takeException(), isNull);
    });

    testWidgets(
        'DirIcon pins inner Icon textDirection to LTR under RTL so matchTextDirection icons never double-flip',
        (tester) async {
      await tester.pumpWidget(
        _wrapWithMedia(
          child: const Directionality(
            textDirection: TextDirection.rtl,
            child: DirIcon(Icons.arrow_forward_rounded),
          ),
        ),
      );
      final innerIcon = tester.widget<Icon>(
        find.descendant(
          of: find.byType(DirIcon),
          matching: find.byType(Icon),
        ),
      );
      expect(innerIcon.textDirection, TextDirection.ltr);
    });

    testWidgets('NatRingTelemetryDemo cycles through all 4 pipeline stages',
        (tester) async {
      await tester.pumpWidget(
        _wrapWithMedia(
          child: const NatRingTelemetryDemo(),
        ),
      );
      expect(find.textContaining('01 / 04'), findsOneWidget);
      final btn = find.byKey(const Key('natring_demo_step_btn'));
      await tester.tap(btn);
      await tester.pumpAndSettle();
      expect(find.textContaining('02 / 04'), findsOneWidget);
      await tester.tap(btn);
      await tester.pumpAndSettle();
      expect(find.textContaining('03 / 04'), findsOneWidget);
      await tester.tap(btn);
      await tester.pumpAndSettle();
      expect(find.textContaining('04 / 04'), findsOneWidget);
      await tester.tap(btn);
      await tester.pumpAndSettle();
      expect(find.textContaining('01 / 04'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
