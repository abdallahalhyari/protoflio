import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profile/features/contact/presentation/pages/contact_page.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_nathealth.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_router.dart';
import 'package:profile/core/bloc/locale/locale_bloc.dart';
import 'package:profile/core/bloc/theme/theme_bloc.dart';
import 'package:profile/features/projects/presentation/pages/projects_page.dart';
import 'package:profile/features/shell/presentation/controllers/home_controller.dart';
import 'package:profile/features/shell/presentation/pages/home_screen.dart';
import 'package:profile/features/shell/presentation/widgets/desktop_home_layout.dart';
import 'package:profile/features/shell/presentation/widgets/magazine_page_transformer.dart';
import 'package:profile/features/projects/domain/repositories/project_repository.dart';
import 'package:profile/features/experience/domain/repositories/experience_repository.dart';
import 'package:profile/features/skills/domain/repositories/skill_repository.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'helpers/test_data.dart';

Widget _wrapHome() {
  return MultiRepositoryProvider(
    providers: [
      RepositoryProvider<ProjectRepository>(
          create: (_) => TestProjectRepository()),
      RepositoryProvider<ExperienceRepository>(
          create: (_) => TestExperienceRepository()),
      RepositoryProvider<SkillRepository>(create: (_) => TestSkillRepository()),
    ],
    child: MultiBlocProvider(
      providers: [
        BlocProvider<ThemeBloc>(create: (_) => ThemeBloc()),
        BlocProvider<LocaleBloc>(create: (_) => LocaleBloc()),
      ],
      child: const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: HomeScreen(),
      ),
    ),
  );
}

/// The current 1-based page, as the folio counter used to show it.
int? _folioIndex(WidgetTester tester) {
  final bar = find.byType(DesktopHomeLayout);
  if (bar.evaluate().isEmpty) return null;
  return HomeController.of(tester.element(bar)).pageIndex.value + 1;
}

Future<void> _pumpDesktopHome(WidgetTester tester) async {
  tester.view.devicePixelRatio = 1.0;
  tester.view.physicalSize = const Size(1400, 900);
  addTearDown(tester.view.resetDevicePixelRatio);
  addTearDown(tester.view.resetPhysicalSize);
  await tester.pumpWidget(_wrapHome());
  for (int i = 0; i < 6; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
}

class _MountCounter extends StatefulWidget {
  const _MountCounter({required this.onMount});

  final VoidCallback onMount;

  @override
  State<_MountCounter> createState() => _MountCounterState();
}

class _MountCounterState extends State<_MountCounter> {
  @override
  void initState() {
    super.initState();
    widget.onMount();
  }

  @override
  Widget build(BuildContext context) => const Text('Page 0');
}

void main() {
  testWidgets('MagazinePageTransformer keeps page state through a turn',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(1200, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final controller = PageController();
    addTearDown(controller.dispose);
    var mounts = 0;

    await tester.pumpWidget(
      MaterialApp(
        home: PageView.builder(
          controller: controller,
          allowImplicitScrolling: true,
          scrollDirection: Axis.vertical,
          itemCount: 3,
          itemBuilder: (context, index) => MagazinePageTransformer(
            controller: controller,
            index: index,
            child: index == 0
                ? _MountCounter(onMount: () => mounts++)
                : Text('Page $index'),
          ),
        ),
      ),
    );
    expect(mounts, 1);

    controller.animateToPage(1,
        duration: const Duration(milliseconds: 300), curve: Curves.linear);
    await tester.pumpAndSettle();
    controller.animateToPage(0,
        duration: const Duration(milliseconds: 300), curve: Curves.linear);
    await tester.pumpAndSettle();

    // Switching rest ↔ turning ↔ offstage phases must not remount the page.
    expect(mounts, 1);
  });

  testWidgets('multi-page jump never highlights intermediate sections',
      (tester) async {
    await _pumpDesktopHome(tester);
    expect(_folioIndex(tester), 1);

    final pageIndex =
        HomeController.of(tester.element(find.byType(DesktopHomeLayout)))
            .pageIndex;
    final published = <int>[];
    void record() => published.add(pageIndex.value);
    pageIndex.addListener(record);
    addTearDown(() => pageIndex.removeListener(record));

    await tester.sendKeyEvent(LogicalKeyboardKey.digit5);
    for (int i = 0; i < 40; i++) {
      await tester.pump(const Duration(milliseconds: 16));
    }
    // Zero-based index 4 == Skills; nothing in between may be published.
    expect(published, [4]);
  });

  testWidgets('desktop section jump aligns the section under the fixed bar',
      (tester) async {
    await _pumpDesktopHome(tester);
    final layout = find.byType(DesktopHomeLayout);
    final controller = HomeController.of(tester.element(layout));
    controller.goTo(4);
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    final section = find.byKey(const ValueKey('desktop_page_repaint_4'));
    expect(tester.getTopLeft(section).dy, inInclusiveRange(40, 90));
    expect(controller.pageIndex.value, 4);
  });

  testWidgets('jumping home does not select sections passed on the way',
      (tester) async {
    await _pumpDesktopHome(tester);
    final controller =
        HomeController.of(tester.element(find.byType(DesktopHomeLayout)));
    controller.goTo(4);
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    final selected = <int>[];
    void record() => selected.add(controller.pageIndex.value);
    controller.pageIndex.addListener(record);
    addTearDown(() => controller.pageIndex.removeListener(record));

    controller.goTo(0);
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(selected, [0]);
  });

  testWidgets('a manual scroll interrupts a section jump', (tester) async {
    await _pumpDesktopHome(tester);
    final layout = find.byType(DesktopHomeLayout);
    final controller = HomeController.of(tester.element(layout));
    controller.goTo(4);
    await tester.pump(const Duration(milliseconds: 80));

    final list = find.byKey(
      const PageStorageKey<String>('desktop_continuous_scroll'),
    );
    await tester.drag(list, const Offset(0, 180));
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }

    final position = tester.widget<ListView>(list).controller!.position;
    expect(position.pixels, lessThan(position.maxScrollExtent));
    expect(controller.pageIndex.value, isNot(4));
  });

  testWidgets('closing a case study returns to the same Work position',
      (tester) async {
    await _pumpDesktopHome(tester);
    final layout = find.byType(DesktopHomeLayout);
    final controller = HomeController.of(tester.element(layout));
    controller.goTo(1);
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    final scroll = tester
        .widget<ListView>(
          find.byKey(const PageStorageKey<String>('desktop_continuous_scroll')),
        )
        .controller!;
    final offsetBefore = scroll.offset;

    unawaited(CaseStudyRouter.push(tester.element(layout), 'nathealth'));
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    final study = find.byType(NatHealthCaseStudy);
    expect(study, findsOneWidget);
    Navigator.of(tester.element(study)).pop();
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(scroll.offset, closeTo(offsetBefore, 1));
    expect(controller.pageIndex.value, 1);
  });

  testWidgets('rapid arrow presses scroll through the portfolio',
      (tester) async {
    await _pumpDesktopHome(tester);

    final scroll = tester
        .widget<ListView>(
          find.byKey(const PageStorageKey<String>('desktop_continuous_scroll')),
        )
        .controller!;
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump(const Duration(milliseconds: 60));
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    for (int i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
    expect(scroll.offset, greaterThan(0));
  });

  testWidgets('keyboard focus follows the visible page, not pre-built ones',
      (tester) async {
    await _pumpDesktopHome(tester);

    bool focusInside<T extends Widget>() {
      final ctx = FocusManager.instance.primaryFocus?.context;
      return ctx != null &&
          (ctx.widget is T || ctx.findAncestorWidgetOfExactType<T>() != null);
    }

    Future<void> goTo(LogicalKeyboardKey key) async {
      await tester.sendKeyEvent(key);
      for (int i = 0; i < 8; i++) {
        await tester.pump(const Duration(milliseconds: 200));
      }
    }

    // Engineering — Projects is pre-built next door but must not own focus.
    await goTo(LogicalKeyboardKey.digit3);
    expect(focusInside<ProjectsPage>(), isFalse);

    // Work has no shortcuts of its own, so it never claims focus.
    await goTo(LogicalKeyboardKey.digit2);
    expect(focusInside<ProjectsPage>(), isFalse);

    // Skills — Contact is pre-built next door.
    await goTo(LogicalKeyboardKey.digit5);
    expect(focusInside<ProjectsPage>(), isFalse);

    await goTo(LogicalKeyboardKey.digit6);
    expect(focusInside<ContactPage>(), isFalse);

    // Leaving the page must hand arrows back to section navigation.
    await goTo(LogicalKeyboardKey.digit5);
    expect(_folioIndex(tester), 5);
  });
}
