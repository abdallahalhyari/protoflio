import 'package:flutter/material.dart';
import 'package:profile/features/shell/presentation/widgets/folio_bar.dart';
import 'package:profile/features/shell/presentation/widgets/mobile_pager.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profile/core/bloc/locale/locale_bloc.dart';
import 'package:profile/core/bloc/theme/theme_bloc.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_widgets.dart';
import 'package:profile/features/shell/presentation/controllers/home_controller.dart';
import 'package:profile/features/experience/presentation/pages/experience_page.dart';
import 'package:profile/features/experience/presentation/widgets/experience_header.dart';
import 'package:profile/features/shell/presentation/widgets/mobile_home_layout.dart';
import 'package:profile/features/shell/presentation/widgets/portfolio_nav.dart';
import 'package:profile/shared/widgets/edge_fade_scroller.dart';
import 'package:profile/shared/widgets/screen_shell.dart';
import 'package:profile/shared/widgets/scrollable_screen_shell.dart';
import 'package:profile/core/theme/app_theme.dart';
import 'package:profile/core/theme/tokens.dart';

HomeController _mockController([ValueNotifier<int>? index]) {
  return HomeController(
    pageIndex: index ?? ValueNotifier<int>(0),
    showScrollToTop: ValueNotifier<bool>(false),
    pageCount: 7,
    goTo: (int _, {bool syncUrl = true}) {},
    next: () {},
    prev: () {},
    scrollToMobileSection: (int _, {bool syncUrl = true}) {},
    downloadResume: () async {},
  );
}

Widget _wrap(Widget child,
    {Size? size, EdgeInsets? padding, ValueNotifier<int>? page}) {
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
        controller: _mockController(page),
        child: MediaQuery(
          data: MediaQueryData(
            size: size ?? const Size(1200, 900),
            padding: padding ?? EdgeInsets.zero,
          ),
          child: Scaffold(body: child),
        ),
      ),
    ),
  );
}

void main() {
  group('Page Padding & Spacing Audit Regression Tests', () {
    testWidgets('desktop content clears the Next control during page changes',
        (tester) async {
      const size = Size(1250, 726);
      await tester.binding.setSurfaceSize(size);
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final index = ValueNotifier<int>(0);
      addTearDown(index.dispose);
      const frame = Key('content-frame');
      await tester.pumpWidget(_wrap(
          const Stack(children: [
            AppScreenShell(child: SizedBox.expand(key: frame)),
            Positioned(bottom: 12, left: 16, child: FolioBar()),
          ]),
          size: size,
          page: index));
      final bottom = tester.getBottomLeft(find.byKey(frame)).dy;
      expect(bottom, lessThan(tester.getTopLeft(find.byType(FolioBar)).dy));
      index.value = 1;
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      expect(bottom, lessThan(tester.getTopLeft(find.byType(FolioBar)).dy));
      await tester.pumpAndSettle();
    });

    testWidgets(
        'ExperiencePage does not double-pad horizontally inside ScrollableAppScreenShell',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1200, 900));
      await tester.pumpWidget(_wrap(const ExperiencePage()));
      await tester.pumpAndSettle();

      final shellFinder = find.byType(ScrollableAppScreenShell);
      expect(shellFinder, findsOneWidget);

      // Verify ExperienceHeader has no redundant inner horizontal padding
      final headerFinder = find.byType(ExperienceHeader);
      expect(headerFinder, findsOneWidget);

      // Header is a direct child of Column inside ScrollableAppScreenShell without an extra Padding wrapper.
      final directParent = tester.widget<Column>(find
          .ancestor(
            of: headerFinder,
            matching: find.byType(Column),
          )
          .first);
      expect(directParent.children.any((w) => w is ExperienceHeader), isTrue);

      await tester.binding.setSurfaceSize(null);
    });

    testWidgets(
        'TopNav reserves clearance for DesktopToolbar on desktop viewports',
        (tester) async {
      // 960px desktop viewport
      await tester.binding.setSurfaceSize(const Size(960, 800));
      await tester
          .pumpWidget(_wrap(const TopNav(), size: const Size(960, 800)));
      await tester.pumpAndSettle();

      // The 182px utility group sits 24px from the trailing edge.
      Rect resumeButton() => tester.getRect(
          find.byWidgetPredicate((widget) => widget is OutlinedButton));
      expect(resumeButton().right, lessThan(960 - 206));
      await tester.binding.setSurfaceSize(const Size(1280, 800));
      await tester
          .pumpWidget(_wrap(const TopNav(), size: const Size(1280, 800)));
      await tester.pumpAndSettle();
      expect(resumeButton().right, lessThan(1280 - 206));
      // A long label can extend beyond the clipped scroll viewport.
      expect(tester.getRect(find.byType(EdgeFadeScroller)).right,
          lessThan(resumeButton().left));
      await tester.binding.setSurfaceSize(null);
    });

    testWidgets('TopNav on mobile viewports uses AppSpacing.xl reserve',
        (tester) async {
      // 400px mobile viewport
      await tester.binding.setSurfaceSize(const Size(400, 800));
      await tester
          .pumpWidget(_wrap(const TopNav(), size: const Size(400, 800)));
      await tester.pumpAndSettle();

      final links = tester.getRect(find
          .descendant(
              of: find.byType(TopNav), matching: find.byType(RepaintBoundary))
          .first);
      expect(links.width, 400 - AppSpacing.xl);
      expect(links.left, AppSpacing.md);
      await tester.binding.setSurfaceSize(null);
    });

    testWidgets(
        'MobileHomeLayout keeps scrolling content above the pager and safe area',
        (tester) async {
      final keys = List.generate(7, (_) => GlobalKey());
      final scrollController = ScrollController();
      addTearDown(scrollController.dispose);

      const bottomSafeArea = 34.0;
      await tester.pumpWidget(_wrap(
        MobileHomeLayout(
          scrollController: scrollController,
          sectionKeys: keys,
        ),
        size: const Size(390, 844),
        padding: const EdgeInsets.only(bottom: bottomSafeArea),
      ));
      await tester.pump(const Duration(milliseconds: 300));

      final scrollView = tester.getRect(
          find.byKey(const PageStorageKey<String>('mobile_scrollview')));
      final pager = tester.getRect(find.byType(MobilePager));
      expect(scrollView.bottom, lessThanOrEqualTo(pager.top));
      expect(pager.bottom, lessThanOrEqualTo(844 - bottomSafeArea));
    });

    testWidgets('CaseStudyLayout caps reading width to 960px on wide monitors',
        (tester) async {
      // 1920px wide monitor
      await tester.pumpWidget(_wrap(
        Builder(builder: (context) {
          final hPad = CaseStudyLayout.horizontalPadding(context);
          return Text('pad: $hPad');
        }),
        size: const Size(1920, 1080),
      ));
      await tester.pump();

      // (1920 - 960) / 2 = 480
      expect(find.text('pad: 480.0'), findsOneWidget);

      // 4K monitor (3840px)
      await tester.pumpWidget(_wrap(
        Builder(builder: (context) {
          final hPad = CaseStudyLayout.horizontalPadding(context);
          return Text('pad: $hPad');
        }),
        size: const Size(3840, 2160),
      ));
      await tester.pump();

      // (3840 - 960) / 2 = 1440
      expect(find.text('pad: 1440.0'), findsOneWidget);

      // Mobile phone (390px)
      await tester.pumpWidget(_wrap(
        Builder(builder: (context) {
          final hPad = CaseStudyLayout.horizontalPadding(context);
          return Text('pad: $hPad');
        }),
        size: const Size(390, 844),
      ));
      await tester.pump();

      // AppSpacing.lg = 24.0
      expect(find.text('pad: ${AppSpacing.lg}'), findsOneWidget);
    });
  });
}
