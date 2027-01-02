import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profile/core/bloc/locale/locale_bloc.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/features/shell/presentation/controllers/home_controller.dart';
import 'package:profile/features/shell/presentation/widgets/portfolio_nav.dart';
import 'package:profile/features/shell/presentation/widgets/mobile_nav_sheet.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/core/theme/app_theme.dart';

HomeController _stub({
  ValueNotifier<int>? pageIndex,
  void Function(int page)? onGoTo,
  Future<void> Function()? onResume,
}) {
  return HomeController(
    pageIndex: pageIndex ?? ValueNotifier<int>(0),
    showScrollToTop: ValueNotifier<bool>(false),
    pageCount: 7,
    goTo: (int page, {bool syncUrl = true}) {
      onGoTo?.call(page);
    },
    next: () {},
    prev: () {},
    scrollToMobileSection: (int _, {bool syncUrl = true}) {},
    downloadResume: onResume ?? () async {},
  );
}

Widget _wrap(Widget child, HomeController controller) {
  return MaterialApp(
    theme: AppTheme.dark(),
    themeMode: ThemeMode.dark,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: HomeControllerScope(
      controller: controller,
      child: Scaffold(body: child),
    ),
  );
}

void main() {
  testWidgets('mobile section labels and menu rows use the seven-section order',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    List<String>? labels;
    List<NavSectionItem>? sections;
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(
        builder: (context) {
          labels = TopNav.getLabels(context);
          sections = MobileNavSheet.getSections(context);
          return const SizedBox.shrink();
        },
      ),
    ));
    await tester.pumpAndSettle();

    final l10n = AppLocalizations.of(tester.element(find.byType(SizedBox)))!;
    expect(labels, [
      l10n.navHome,
      l10n.navWork,
      l10n.navExperience,
      l10n.navStack,
      l10n.navEngineering,
      l10n.navSectionAbout,
      l10n.navSectionContact,
    ]);
    expect(sections!.map((section) => section.index), [0, 1, 2, 3, 4, 5, 6]);
    expect(sections!.map((section) => section.title), [
      l10n.navSectionCover,
      l10n.navSectionWork,
      l10n.navSectionExperience,
      l10n.navSectionStack,
      l10n.navSectionEngineering,
      l10n.navSectionAbout,
      l10n.navSectionContact,
    ]);
  });

  testWidgets('desktop labels combine About and Contact at the end',
      (tester) async {
    tester.view.physicalSize = const Size(1200, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    List<String>? labels;
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(
        builder: (context) {
          labels = TopNav.getLabels(context);
          return const SizedBox.shrink();
        },
      ),
    ));
    await tester.pumpAndSettle();

    final l10n = AppLocalizations.of(tester.element(find.byType(SizedBox)))!;
    expect(labels, [
      l10n.navHome,
      l10n.navWork,
      l10n.navExperience,
      l10n.navStack,
      l10n.navEngineering,
      '${l10n.navAbout} & ${l10n.navContact}',
    ]);
  });

  testWidgets('TopNav highlights label matching controller.pageIndex',
      (tester) async {
    tester.view.physicalSize = const Size(1200, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    final pageIndex = ValueNotifier<int>(3);
    await tester.pumpWidget(_wrap(const TopNav(), _stub(pageIndex: pageIndex)));
    await tester.pumpAndSettle();

    // NavItem for the fourth label (index 3) is the selected Semantics node.
    final selected = find.byWidgetPredicate((w) => w is NavItem && w.active);
    expect(selected, findsOneWidget);
    expect(tester.widget<NavItem>(selected).label, 'Skills');
    expect(tester.getSize(selected).height, greaterThanOrEqualTo(44));
    pageIndex.value = 1;
    await tester.pumpAndSettle();
    expect(tester.widget<NavItem>(selected).label, 'Work');
    expect(
        find.descendant(
            of: selected,
            matching: find.byWidgetPredicate(
                (w) => w is Semantics && w.properties.selected == true)),
        findsOneWidget);
  });

  testWidgets('TopNav goTo is invoked on non-active nav item tap',
      (tester) async {
    tester.view.physicalSize = const Size(1200, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    int? goToArg;
    // Start on section 0 so tapping the last NavItem is not a no-op.
    await tester.pumpWidget(_wrap(
      const TopNav(),
      _stub(
        pageIndex: ValueNotifier<int>(0),
        onGoTo: (page) => goToArg = page,
      ),
    ));
    await tester.pumpAndSettle();

    final items = find.byType(NavItem);
    expect(items, findsWidgets);

    // Tap a non-active NavItem (index != 0) — should call HomeController.goTo.
    // The links scroll horizontally beside the pinned Resume button, so
    // bring the last one into view first, as a user would.
    await tester.ensureVisible(items.last);
    await tester.pumpAndSettle();
    await tester.tap(items.last);
    await tester.pumpAndSettle();
    expect(goToArg, 5);
  });

  testWidgets(
      'TopNav goTo is invoked when re-tapping the active nav item to scroll to top',
      (tester) async {
    tester.view.physicalSize = const Size(1200, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    int? goToArg;
    await tester.pumpWidget(_wrap(
      const TopNav(),
      _stub(
        pageIndex: ValueNotifier<int>(0),
        onGoTo: (page) => goToArg = page,
      ),
    ));
    await tester.pumpAndSettle();

    // Tapping the active nav item triggers goTo(0) to return to the section top.
    await tester.tap(find.byType(NavItem).first);
    await tester.pumpAndSettle();
    expect(goToArg, 0);
  });

  testWidgets('phone menu lists sections by number and opens the one tapped',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    int? selected;
    await tester.pumpWidget(MaterialApp(
      theme: AppTheme.dark(),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: MobileNavSheet(
          activeIndex: 1,
          onSelectSection: (i) => selected = i,
          onDownloadResume: () {},
        ),
      ),
    ));
    await tester.pumpAndSettle();

    // The pager's numbers, no per-row icons or copy-link buttons.
    for (final n in ['01', '02', '03', '04', '05']) {
      expect(find.text(n), findsOneWidget);
    }
    expect(find.byIcon(Icons.link_rounded), findsNothing);
    expect(find.text('Directory'), findsNothing);
    // The section on screen uses the secondary accent.
    final work = tester.widget<Text>(find.text('Work'));
    expect(work.style!.color, AppColors.sapphireLight);

    await tester.tap(find.text('Skills'));
    expect(selected, 3);
  });

  testWidgets(
      'phone menu exposes EN / العربية / CS switcher when LocaleBloc is provided',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final localeBloc = LocaleBloc();
    addTearDown(localeBloc.close);

    await tester.pumpWidget(BlocProvider<LocaleBloc>.value(
      value: localeBloc,
      child: MaterialApp(
        theme: AppTheme.dark(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: MobileNavSheet(
            activeIndex: 0,
            onSelectSection: (_) {},
            onDownloadResume: () {},
          ),
        ),
      ),
    ));
    await tester.pumpAndSettle();

    expect(find.text('EN'), findsOneWidget);
    expect(find.text('العربية'), findsOneWidget);
    expect(find.text('CS'), findsOneWidget);

    await tester.tap(find.text('CS'));
    await tester.pumpAndSettle();
    expect(localeBloc.state.locale.languageCode, 'cs');
  });
}
