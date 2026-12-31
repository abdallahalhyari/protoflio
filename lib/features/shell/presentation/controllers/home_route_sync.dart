import 'package:flutter/material.dart';
import 'package:profile/core/services/url_sync_service.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/about/presentation/about_navigation.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_router.dart';
import 'package:profile/features/shell/presentation/utils/home_route_parser.dart';

/// Applies the initial browser hash to [pageIndex], section sub-routes,
/// document title, and case-study modal routing on startup.
///
/// Returns `true` when the route starts on Home so a saved-section resume
/// toast may be offered.
bool applyInitialPortfolioRoute({
  required BuildContext Function() contextOf,
  required bool Function() isMounted,
  required ValueNotifier<int> pageIndex,
  required int mobilePageCount,
}) {
  final initialHash = UrlSyncService.instance.getInitialHash();
  final initialSection = HomeRouteParser.sectionFromHash(initialHash);
  final initialSlug = HomeRouteParser.caseStudySlugFromHash(initialHash);

  if (initialSection != null) {
    pageIndex.value = UrlSyncService.instance
        .hashToIndex(initialSection)
        .clamp(0, mobilePageCount - 1);
    HomeRouteParser.applyAboutTabFromSection(initialSection);
    HomeRouteParser.applySectionSubRoute(initialHash, initialSection);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final knownSlug = initialSlug == null || CaseStudyRouter.has(initialSlug);
      UrlSyncService.instance.updateTitle(
        UrlSyncService.instance.titleForHash(
            knownSlug ? (initialHash ?? initialSection) : initialSection),
      );
    });
  } else {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      UrlSyncService.instance.updateTitle(UrlSyncService.baseTitle);
    });
  }

  if (initialSlug != null && !CaseStudyRouter.has(initialSlug)) {
    UrlSyncService.instance.updateHash('work');
  }
  if (initialSlug != null && CaseStudyRouter.has(initialSlug)) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!isMounted()) return;
      UrlSyncService.instance.updateHash('work');
      CaseStudyRouter.push(contextOf(), initialSlug);
    });
  }

  return initialSection == null || initialSection == 'home';
}

/// Subscribes to browser hash/popstate changes and synchronizes modal routes,
/// document titles, sub-routes, and the active portfolio page.
VoidCallback listenPortfolioHashChanges({
  required BuildContext Function() contextOf,
  required bool Function() isMounted,
  required ValueNotifier<int> pageIndex,
  required int Function() readActivePageCount,
  required void Function(int page, {bool syncUrl}) onGoTo,
}) {
  return UrlSyncService.instance.listenToHashChanges((hash) {
    final section = HomeRouteParser.sectionFromHash(hash);
    final slug = HomeRouteParser.caseStudySlugFromHash(hash);
    if (!isMounted()) return;
    UrlSyncService.instance
        .updateTitle(UrlSyncService.instance.titleForHash(hash));
    if (slug != null && CaseStudyRouter.has(slug)) {
      if (!CaseStudyRouter.isOpen(slug)) {
        CaseStudyRouter.closeFromUrl();
        CaseStudyRouter.push(contextOf(), slug, fromUrl: true);
      }
      return;
    }
    CaseStudyRouter.closeFromUrl();
    if (slug != null) UrlSyncService.instance.updateHash('work');
    if (section != null) {
      HomeRouteParser.applyAboutTabFromSection(section);
      HomeRouteParser.applySectionSubRoute(hash, section);
      final target = UrlSyncService.instance
          .hashToIndex(section)
          .clamp(0, readActivePageCount() - 1);
      if (target != pageIndex.value && isMounted()) {
        onGoTo(target, syncUrl: false);
      }
    }
  });
}

/// Clamps [pageIndex] and synchronizes the scroll viewport when crossing the
/// desktop/mobile breakpoint boundary.
bool? reconcileResponsivePortfolioLayout({
  required BuildContext context,
  required bool? previousDesktopLayout,
  required ValueNotifier<int> pageIndex,
  required int desktopPageCount,
  required int mobilePageCount,
  required PageController pageController,
  required bool Function() isMounted,
  required void Function(int page) onScheduleSettle,
  required void Function(int page) onScrollMobile,
}) {
  final isDesktop = AppBreakpoints.isDesktop(context);
  if (previousDesktopLayout == isDesktop) return previousDesktopLayout;
  if (isDesktop) {
    if (pageIndex.value >= desktopPageCount) {
      pageIndex.value = desktopPageCount - 1;
    }
    if (previousDesktopLayout != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (isMounted() && pageController.hasClients) {
          pageController.jumpToPage(pageIndex.value);
          onScheduleSettle(pageIndex.value);
        }
      });
    }
  } else {
    if (pageIndex.value == desktopPageCount - 1 &&
        aboutTabRequest.value != AboutTabs.profile) {
      pageIndex.value = mobilePageCount - 1;
    }
    if (previousDesktopLayout != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (isMounted()) {
          onScrollMobile(pageIndex.value);
        }
      });
    }
  }
  return isDesktop;
}
