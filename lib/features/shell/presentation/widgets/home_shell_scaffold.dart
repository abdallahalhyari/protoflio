import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_router.dart';
import 'package:profile/features/shell/presentation/controllers/home_controller.dart';
import 'package:profile/features/shell/presentation/widgets/desktop_home_layout.dart';
import 'package:profile/features/shell/presentation/widgets/desktop_keyboard_nav.dart';
import 'package:profile/features/shell/presentation/widgets/mobile_home_layout.dart';
import 'package:profile/features/shell/presentation/widgets/page_background.dart';

/// Top-level shell frame wrapping keyboard navigation, consent spacing,
/// modal focus exclusion, and the desktop/mobile responsive layout switch.
class HomeShellScaffold extends StatelessWidget {
  const HomeShellScaffold({
    super.key,
    required this.controller,
    required this.consentInset,
    required this.focusNode,
    required this.pageCount,
    required this.mobilePageCount,
    required this.pageController,
    required this.pageIndex,
    required this.desktopPageKeys,
    required this.sectionKeys,
    required this.isPageTransitioning,
    required this.lastPageTurnCompletedAt,
    required this.mobileScrollController,
    required this.onGoTo,
    required this.onNext,
    required this.onPrev,
    required this.onShowHelp,
    required this.onShowCommandPalette,
    required this.onTryScrollActivePage,
    required this.buildDesktopPage,
  });

  final HomeController controller;
  final ValueListenable<double> consentInset;
  final FocusNode focusNode;
  final int pageCount;
  final int mobilePageCount;
  final PageController pageController;
  final ValueNotifier<int> pageIndex;
  final List<GlobalKey> desktopPageKeys;
  final List<GlobalKey> sectionKeys;
  final ValueNotifier<bool> isPageTransitioning;
  final ValueNotifier<DateTime> lastPageTurnCompletedAt;
  final ScrollController mobileScrollController;
  final void Function(int page, {bool instant}) onGoTo;
  final VoidCallback onNext;
  final VoidCallback onPrev;
  final VoidCallback onShowHelp;
  final VoidCallback onShowCommandPalette;
  final bool Function(bool forward, double pageFraction) onTryScrollActivePage;
  final Widget Function(int index) buildDesktopPage;

  @override
  Widget build(BuildContext context) {
    final isDesktop = AppBreakpoints.isDesktop(context);

    return HomeControllerScope(
      controller: controller,
      child: Scaffold(
        extendBody: true,
        backgroundColor: Colors.transparent,
        bottomNavigationBar: ValueListenableBuilder<double>(
          valueListenable: consentInset,
          builder: (context, height, _) => SizedBox(height: height),
        ),
        body: ValueListenableBuilder<bool>(
          valueListenable: CaseStudyRouter.hasOpenNotifier,
          builder: (context, studyOpen, child) => ExcludeFocus(
            excluding: studyOpen,
            child: child!,
          ),
          child: DesktopKeyboardNav(
            focusNode: focusNode,
            pageCount: isDesktop ? pageCount : mobilePageCount,
            onNext: () => onGoTo(pageIndex.value + 1, instant: true),
            onPrev: () => onGoTo(pageIndex.value - 1, instant: true),
            onGoTo: (page) => onGoTo(page, instant: true),
            onShowHelp: onShowHelp,
            onShowCommandPalette: onShowCommandPalette,
            onTryScrollActivePage: onTryScrollActivePage,
            child: PageBackground(
              child: isDesktop
                  ? DesktopHomeLayout(
                      controller: pageController,
                      pageIndex: pageIndex,
                      pageCount: pageCount,
                      desktopPageKeys: desktopPageKeys,
                      isPageTransitioning: isPageTransitioning,
                      lastPageTurnCompletedAt: lastPageTurnCompletedAt,
                      onNext: onNext,
                      onPrev: onPrev,
                      buildDesktopPage: buildDesktopPage,
                      onShowCommandPalette: onShowCommandPalette,
                    )
                  : MobileHomeLayout(
                      scrollController: mobileScrollController,
                      sectionKeys: sectionKeys,
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
