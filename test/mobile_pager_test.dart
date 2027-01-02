import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/features/shell/presentation/controllers/home_controller.dart';
import 'package:profile/features/shell/presentation/widgets/mobile_pager.dart';
import 'package:profile/core/theme/app_theme.dart';

HomeController _stub({
  required ValueNotifier<int> pageIndex,
  void Function(int index)? onScrollToMobileSection,
}) {
  return HomeController(
    pageIndex: pageIndex,
    showScrollToTop: ValueNotifier<bool>(false),
    pageCount: 7,
    goTo: (int _, {bool syncUrl = true}) {},
    next: () {},
    prev: () {},
    scrollToMobileSection: (int i, {bool syncUrl = true}) {
      onScrollToMobileSection?.call(i);
    },
    downloadResume: () async {},
  );
}

Widget _host(HomeController controller) {
  return MaterialApp(
    theme: AppTheme.dark(),
    themeMode: ThemeMode.dark,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: HomeControllerScope(
      controller: controller,
      child: const Scaffold(body: Center(child: MobilePager())),
    ),
  );
}

void main() {
  testWidgets('MobilePager renders "0N / 07" counter for current page',
      (tester) async {
    final pageIndex = ValueNotifier<int>(2);
    await tester.pumpWidget(_host(_stub(pageIndex: pageIndex)));
    await tester.pumpAndSettle();
    expect(find.text('03 / 07'), findsOneWidget);
    expect(find.text('Experience'), findsOneWidget);
    pageIndex.value = 6;
    await tester.pumpAndSettle();
    expect(find.text('Contact'), findsOneWidget);
    expect(find.text('07 / 07'), findsOneWidget);
  });

  testWidgets('MobilePager next-tap calls scrollToMobileSection',
      (tester) async {
    final pageIndex = ValueNotifier<int>(2);
    int? scrolledTo;
    await tester.pumpWidget(_host(_stub(
      pageIndex: pageIndex,
      onScrollToMobileSection: (i) => scrolledTo = i,
    )));
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsLabel('Next section'));
    await tester.pumpAndSettle();

    expect(scrolledTo, 3);
  });

  testWidgets('MobilePager prev is disabled on the first section',
      (tester) async {
    final pageIndex = ValueNotifier<int>(0);
    await tester.pumpWidget(_host(_stub(pageIndex: pageIndex)));
    await tester.pumpAndSettle();

    final prevFinder = find.byWidgetPredicate(
      (w) => w is Semantics && w.properties.label == 'Previous section',
    );
    expect(prevFinder, findsOneWidget);
    expect(tester.widget<Semantics>(prevFinder).properties.enabled, isFalse);
    expect(find.byTooltip('Previous section'), findsNothing);
    expect(pageIndex.value, 0);
  });

  testWidgets('MobilePager next is disabled on the last section',
      (tester) async {
    final pageIndex = ValueNotifier<int>(6);
    await tester.pumpWidget(_host(_stub(pageIndex: pageIndex)));
    await tester.pumpAndSettle();

    final nextFinder = find.byWidgetPredicate(
      (w) => w is Semantics && w.properties.label == 'Next section',
    );
    expect(nextFinder, findsOneWidget);
    expect(tester.widget<Semantics>(nextFinder).properties.enabled, isFalse);
    expect(find.byTooltip('Next section'), findsNothing);
    expect(pageIndex.value, 6);
  });

  testWidgets('MobilePager fits 320px at 2x textScale and sets liveRegion',
      (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 640);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final pageIndex = ValueNotifier<int>(1);
    await tester.pumpWidget(MaterialApp(
      theme: AppTheme.dark(),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: HomeControllerScope(
        controller: _stub(pageIndex: pageIndex),
        child: const MediaQuery(
          data: MediaQueryData(
            size: Size(320, 640),
            textScaler: TextScaler.linear(2.0),
          ),
          child: Scaffold(body: Center(child: MobilePager())),
        ),
      ),
    ));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(
      find.byWidgetPredicate(
        (w) => w is Semantics && w.properties.liveRegion == true,
      ),
      findsOneWidget,
    );
  });
}
