import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profile/core/bloc/locale/locale_bloc.dart';
import 'package:profile/core/bloc/theme/theme_bloc.dart';
import 'package:profile/core/theme/app_theme.dart';
import 'package:profile/features/case_study/presentation/widgets/natring_telemetry_demo.dart';
import 'package:profile/features/shell/presentation/controllers/home_controller.dart';
import 'package:profile/features/shell/presentation/pages/home_screen.dart';
import 'package:profile/features/shell/presentation/widgets/command_palette_dialog.dart';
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
}
