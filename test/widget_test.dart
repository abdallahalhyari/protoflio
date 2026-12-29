import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profile/main.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/features/projects/presentation/pages/projects_page.dart';
import 'package:profile/features/skills/presentation/pages/skills_page.dart';
import 'package:profile/features/engineering/presentation/pages/engineering_page.dart';
import 'helpers/test_data.dart';

Widget createTestApp(Widget child, [Size size = const Size(1200, 900)]) {
  return MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: MediaQuery(
      data: MediaQueryData(size: size),
      child: Scaffold(body: child),
    ),
  );
}

void main() {
  testWidgets('Portfolio smoke test - renders intro', (tester) async {
    await tester.pumpWidget(PortfolioApp(
      projectRepo: TestProjectRepository(),
      experienceRepo: TestExperienceRepository(),
      skillRepo: TestSkillRepository(),
    ));
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('Alhyari'), findsWidgets);
    expect(find.text('View work'), findsOneWidget);
    final role = find.text('Senior Flutter & Android engineer');
    final availability = find.textContaining('Based in Amman.');
    expect(tester.getTopLeft(role.first).dy,
        lessThan(tester.getTopLeft(availability).dy));
    expect(tester.getTopLeft(availability).dy,
        lessThan(tester.getTopLeft(find.text('View work')).dy));
    expect(find.text('Start a conversation'), findsWidgets);
  });

  testWidgets(
      'ProjectsPage renders master-detail and mobile tabs without scroll issues',
      (tester) async {
    // Desktop layout
    await tester.binding.setSurfaceSize(const Size(1200, 900));
    await tester.pumpWidget(createTestApp(const ProjectsPage()));
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.textContaining('NatHealth'), findsWidgets);
    expect(find.textContaining('ESKADENIA'), findsWidgets);

    // Mobile layout
    await tester.binding.setSurfaceSize(const Size(400, 800));
    await tester
        .pumpWidget(createTestApp(const ProjectsPage(), const Size(400, 800)));
    await tester.pumpAndSettle();

    // Mobile stacks every case study in one column; scroll down to the last.
    await tester.scrollUntilVisible(
      find.text('Checkout and fitness streaming'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Checkout and fitness streaming'), findsOneWidget);

    await tester.binding.setSurfaceSize(null);
  });

  testWidgets('SkillsPage opens with core skills', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1200, 900));
    await tester.pumpWidget(createTestApp(const SkillsPage()));
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Core skills'), findsOneWidget);
    await tester.binding.setSurfaceSize(null);
  });

  testWidgets('EngineeringPage shows a diagram only on request',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(1200, 900));
    await tester.pumpWidget(createTestApp(const EngineeringPage()));
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Engineering'), findsOneWidget);
    expect(find.textContaining('Clean architecture'), findsWidgets);
    expect(find.textContaining('Offline-first sync'), findsWidgets);

    // Tap second tab (Offline-First)
    await tester.tap(find.textContaining('Offline-first sync'));
    await tester.pumpAndSettle();

    expect(find.textContaining('WorkManager pipeline'), findsNothing);
    await tester.tap(find.text('Interactive diagram'));
    await tester.pumpAndSettle();
    expect(find.textContaining('WorkManager pipeline'), findsOneWidget);

    await tester.binding.setSurfaceSize(null);
  });

  testWidgets(
      'HomeScreen desktop pointer scroll advances pages when not over inner scrollable',
      (tester) async {
    tester.view.physicalSize = const Size(1200, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(PortfolioApp(
      projectRepo: TestProjectRepository(),
      experienceRepo: TestExperienceRepository(),
      skillRepo: TestSkillRepository(),
    ));
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Alhyari'), findsWidgets);

    // Send pointer scroll event downwards (dy: 150) to advance from Intro to Projects
    await tester.sendEventToBinding(
      const PointerScrollEvent(
        position: Offset(600, 450),
        scrollDelta: Offset(0, 150),
      ),
    );
    for (int i = 0; i < 15; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }

    // Now on Projects page
    expect(_desktopPages(tester).page!.round(), 1);
  });
}

/// The desktop page controller. Pages live in a custom Scrollable
/// (all pages prebuilt) rather than a PageView, keyed 'desktop_pageview'.
PageController _desktopPages(WidgetTester tester) => tester
    .widget<Scrollable>(
        find.byKey(const PageStorageKey<String>('desktop_pageview')))
    .controller! as PageController;
