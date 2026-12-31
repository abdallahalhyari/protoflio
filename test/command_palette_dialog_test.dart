import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profile/core/bloc/locale/locale_bloc.dart';
import 'package:profile/core/bloc/theme/theme_bloc.dart';
import 'package:profile/core/theme/app_theme.dart';
import 'package:profile/features/case_study/presentation/widgets/natring_telemetry_demo.dart';
import 'package:profile/features/engineering/presentation/engineering_navigation.dart';
import 'package:profile/features/shell/presentation/controllers/home_controller.dart';
import 'package:profile/features/shell/presentation/pages/home_screen.dart';
import 'package:profile/features/shell/presentation/widgets/command_palette_dialog.dart';
import 'package:profile/features/skills/presentation/skills_navigation.dart';
import 'package:profile/l10n/app_localizations.dart';

Widget _wrapHost({required Widget child, ThemeBloc? themeBloc}) {
  return MultiBlocProvider(
    providers: [
      if (themeBloc != null)
        BlocProvider<ThemeBloc>.value(value: themeBloc)
      else
        BlocProvider<ThemeBloc>(create: (_) => ThemeBloc()),
      BlocProvider<LocaleBloc>(create: (_) => LocaleBloc()),
    ],
    child: MaterialApp(
      theme: AppTheme.dark(),
      themeMode: ThemeMode.dark,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: child,
    ),
  );
}

void main() {
  testWidgets(
      'CommandPaletteDialog filters results and jumps to selected section',
      (tester) async {
    int? targetSection;
    final controller = HomeController(
      pageIndex: ValueNotifier<int>(0),
      showScrollToTop: ValueNotifier<bool>(false),
      pageCount: 6,
      goTo: (int page, {bool syncUrl = true}) => targetSection = page,
      next: () {},
      prev: () {},
      scrollToMobileSection: (int _, {bool syncUrl = true}) {},
      downloadResume: () async {},
    );

    await tester.pumpWidget(_wrapHost(
      child: Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: ElevatedButton(
              onPressed: () =>
                  showCommandPaletteDialog(context, controller: controller),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    ));

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    final searchField = find.byKey(const Key('command_palette_search_field'));
    expect(searchField, findsOneWidget);

    // Search for Skills section and trigger via Enter.
    await tester.enterText(searchField, 'Skills');
    await tester.pumpAndSettle();
    expect(find.text('Skills'), findsWidgets);

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(targetSection, 3);
  });

  testWidgets(
      'CommandPaletteDialog deep-links into #engineering/* and #stack/* sub-routes',
      (tester) async {
    int? targetSection;
    final pageIndex = ValueNotifier<int>(0);
    addTearDown(pageIndex.dispose);
    addTearDown(() {
      engineeringTopicRequest.value = null;
      skillsCategoryRequest.value = null;
    });

    final controller = HomeController(
      pageIndex: pageIndex,
      showScrollToTop: ValueNotifier<bool>(false),
      pageCount: 6,
      goTo: (int page, {bool syncUrl = true}) => targetSection = page,
      next: () {},
      prev: () {},
      scrollToMobileSection: (int _, {bool syncUrl = true}) {},
      downloadResume: () async {},
    );

    Future<Finder> openPalette() async {
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      return find.byKey(const Key('command_palette_search_field'));
    }

    await tester.pumpWidget(_wrapHost(
      child: Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: ElevatedButton(
              onPressed: () =>
                  showCommandPaletteDialog(context, controller: controller),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    ));

    // Jump directly to Engineering NFC topic via deep-link hash query.
    final engField = await openPalette();
    await tester.enterText(engField, '#engineering/nfc-apdu');
    await tester.pumpAndSettle();
    expect(find.text('NFC smart cards'), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(targetSection, 4);
    expect(engineeringTopicRequest.value, 2);

    // Jump directly to Skills Security category via deep-link hash query.
    targetSection = null;
    final stackField = await openPalette();
    await tester.enterText(stackField, '#stack/security');
    await tester.pumpAndSettle();
    expect(find.text('Security & protocols'), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(targetSection, 3);
    expect(skillsCategoryRequest.value, 'Security & Protocols');

    // Jump directly to Engineering BLE topic via wearable alias hash query.
    targetSection = null;
    final bleField = await openPalette();
    await tester.enterText(bleField, '#engineering/ble-wearables');
    await tester.pumpAndSettle();
    expect(find.text('Wearable devices'), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(targetSection, 4);
    expect(engineeringTopicRequest.value, 3);

    // Top-level hash queries match sections directly as well.
    targetSection = null;
    final workField = await openPalette();
    await tester.enterText(workField, '#work');
    await tester.pumpAndSettle();
    expect(find.text('Work'), findsWidgets);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(targetSection, 1);
  });

  testWidgets(
      'Mobile CommandPaletteDialog gives About its distinct subtitle and hides desktop ESC chip',
      (tester) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    int? selected;
    final controller = HomeController(
      pageIndex: ValueNotifier<int>(0),
      showScrollToTop: ValueNotifier<bool>(false),
      pageCount: 7,
      goTo: (int index, {bool syncUrl = true}) => selected = index,
      next: () {},
      prev: () {},
      scrollToMobileSection: (int _, {bool syncUrl = true}) {},
      downloadResume: () async {},
    );

    await tester.pumpWidget(_wrapHost(
      child: Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: ElevatedButton(
              onPressed: () =>
                  showCommandPaletteDialog(context, controller: controller),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    ));

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.text('Background and availability'), findsOneWidget);
    expect(find.text('Email, phone and profiles'), findsOneWidget);
    expect(find.text('ESC'), findsNothing);
    await tester.enterText(
        find.byKey(const Key('command_palette_search_field')), '#contact');
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(selected, 6);
  });

  testWidgets('Ctrl+K opens CommandPaletteDialog on desktop HomeScreen',
      (tester) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(1400, 900);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(_wrapHost(child: const HomeScreen()));
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }

    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyK);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await tester.pumpAndSettle();

    expect(
      find.byKey(const Key('command_palette_search_field')),
      findsOneWidget,
    );

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(
      find.byKey(const Key('command_palette_search_field')),
      findsNothing,
    );
  });

  testWidgets(
      'NatRingTelemetryDemo supports E-Health Gate NFC mode and toggles to NatRing BLE',
      (tester) async {
    await tester.pumpWidget(_wrapHost(
      child: const Scaffold(
        body: Padding(
          padding: EdgeInsets.all(16),
          child: NatRingTelemetryDemo(initialShowNatRing: false),
        ),
      ),
    ));

    expect(find.textContaining('NFC Tap'), findsWidgets);
    await tester.tap(find.byKey(const Key('natring_demo_step_btn')));
    await tester.pumpAndSettle();
    expect(find.textContaining('APDU Sequence'), findsWidgets);

    await tester.tap(find.text('NatRing · BLE Telemetry'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Receive readings'), findsWidgets);
  });

  testWidgets(
      'ArrowDown scrolls off-screen items into the Command Palette view',
      (tester) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(900, 440);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(_wrapHost(
      child: Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: ElevatedButton(
              onPressed: () => showCommandPaletteDialog(context),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    ));

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    final listFinder = find.descendant(
      of: find.byType(ListView),
      matching: find.byType(Scrollable),
    );
    expect(listFinder, findsOneWidget);
    expect(tester.state<ScrollableState>(listFinder).position.pixels, 0);

    for (var i = 0; i < 10; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
    }

    expect(
      tester.state<ScrollableState>(listFinder).position.pixels,
      greaterThan(0),
    );
  });
}
