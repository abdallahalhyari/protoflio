import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profile/features/shell/presentation/widgets/desktop_home_layout.dart';
import 'package:profile/features/shell/presentation/controllers/home_controller.dart';
import 'package:profile/core/bloc/locale/locale_bloc.dart';
import 'package:profile/core/bloc/theme/theme_bloc.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/features/shell/presentation/pages/home_screen.dart';
import 'package:profile/features/shell/presentation/widgets/portfolio_nav.dart';

Widget _wrap() {
  return MultiBlocProvider(
    providers: [
      BlocProvider<ThemeBloc>(create: (_) => ThemeBloc()),
      BlocProvider<LocaleBloc>(create: (_) => LocaleBloc()),
    ],
    child: MaterialApp(
      shortcuts: <ShortcutActivator, Intent>{
        ...WidgetsApp.defaultShortcuts,
        const SingleActivator(LogicalKeyboardKey.enter): const ActivateIntent(),
        const SingleActivator(LogicalKeyboardKey.numpadEnter):
            const ActivateIntent(),
      },
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const HomeScreen(),
    ),
  );
}

/// The current 1-based page, as the folio counter used to show it.
int? _folioIndex(WidgetTester tester) {
  final bar = find.byType(DesktopHomeLayout);
  if (bar.evaluate().isEmpty) return null;
  return HomeController.of(tester.element(bar)).pageIndex.value + 1;
}

void main() {
  testWidgets('desktop arrow-down scrolls the portfolio', (tester) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(1400, 900);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(_wrap());
    // Multiple pumps to let PageController animation + FOLIO render settle.
    for (int i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
    expect(_folioIndex(tester), 1);

    final scroll = tester
        .widget<ListView>(
          find.byKey(const PageStorageKey<String>('desktop_continuous_scroll')),
        )
        .controller!;
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    for (int i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
    expect(scroll.offset, greaterThan(0));

    // tearDown registered above resets view state
  });

  testWidgets('desktop End key jumps to last section', (tester) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(1400, 900);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(_wrap());
    for (int i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }

    await tester.sendKeyEvent(LogicalKeyboardKey.end);
    for (int i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
    expect(_folioIndex(tester), 6);

    await tester.sendKeyEvent(LogicalKeyboardKey.home);
    for (int i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
    expect(_folioIndex(tester), 1);

    // tearDown registered above resets view state
  });

  testWidgets('desktop digit-5 key jumps to Engineering (page 5)',
      (tester) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(1400, 900);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(_wrap());
    for (int i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }

    await tester.sendKeyEvent(LogicalKeyboardKey.digit5);
    for (int i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
    expect(_folioIndex(tester), 5);

    // tearDown registered above resets view state
  });

  testWidgets('Space on focused theme toggle does not flip page section',
      (tester) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(1400, 900);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(_wrap());
    for (int i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
    expect(_folioIndex(tester), 1);

    final themeBtn = find.byIcon(Icons.dark_mode_rounded);
    expect(themeBtn, findsOneWidget);
    Focus.of(tester.element(themeBtn)).requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    for (int i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(_folioIndex(tester), 1);
    expect(find.byIcon(Icons.light_mode_rounded), findsOneWidget);
  });

  testWidgets('Enter on focused Work nav item jumps to Work (page 2)',
      (tester) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(1400, 900);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(_wrap());
    for (int i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
    expect(_folioIndex(tester), 1);

    final workNav = find.descendant(
      of: find.byType(TopNav),
      matching: find.text('Work'),
    );
    expect(workNav, findsOneWidget);
    Focus.of(tester.element(workNav)).requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    for (int i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
    expect(_folioIndex(tester), 2);
  });
}
