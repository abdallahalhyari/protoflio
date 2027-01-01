import 'dart:async';

import 'package:flutter/material.dart';
import 'package:profile/core/services/analytics_service_stub.dart'
    if (dart.library.js_interop) 'package:profile/core/services/analytics_service_web.dart'
    show watchConsentInset;
import 'package:profile/core/services/url_sync_service.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_router.dart';
import 'package:profile/features/shell/presentation/controllers/home_navigation_helpers.dart';
import 'package:profile/features/shell/presentation/controllers/home_resume_prompt.dart';
import 'package:profile/features/shell/presentation/controllers/home_route_sync.dart';
import 'package:profile/features/shell/presentation/pages/home_desktop_pages.dart';
import 'package:profile/features/shell/presentation/utils/home_route_parser.dart';
import 'package:profile/shared/utils/portrait_asset.dart';

/// Coordinates shell-level route sync, URL hash jumping, consent banner
/// insets, resume toast prompt, idle chunk prefetch, and image warm-up so
/// `HomeScreen` can focus on pager and focus orchestration.
class HomeShellCoordinator {
  HomeShellCoordinator({
    required this.contextOf,
    required this.isMounted,
    required this.pageIndex,
    required this.mobilePageCount,
    required this.readActivePageCount,
    required this.onGoTo,
    required this.onScrollMobile,
  });

  final BuildContext Function() contextOf;
  final bool Function() isMounted;
  final ValueNotifier<int> pageIndex;
  final int mobilePageCount;
  final int Function() readActivePageCount;
  final void Function(int page, {bool syncUrl}) onGoTo;
  final void Function(int index, {bool syncUrl}) onScrollMobile;

  final ValueNotifier<double> consentInset = ValueNotifier<double>(0);
  late final VoidCallback _stopConsentListener;
  VoidCallback? _cancelHashListener;
  Timer? _idlePrefetchTimer;
  Timer? _settleTimer;
  bool _imagesPrecached = false;
  bool _workArtworkPrecached = false;
  bool _watchingWorkPrecache = false;

  void start() {
    _stopConsentListener =
        watchConsentInset((height) => consentInset.value = height);

    final shouldOfferResume = applyInitialPortfolioRoute(
      contextOf: contextOf,
      isMounted: isMounted,
      pageIndex: pageIndex,
      mobilePageCount: mobilePageCount,
    );
    if (shouldOfferResume) {
      unawaited(offerHomeResume(
        context: contextOf(),
        pageIndex: pageIndex,
        consentInset: consentInset,
        readActivePageCount: readActivePageCount,
        onGoTo: onGoTo,
        onScrollMobile: onScrollMobile,
      ));
    }

    _schedulePrefetch();
    CaseStudyRouter.pendingSectionRequest.addListener(_onCaseStudySectionJump);
    _cancelHashListener = listenPortfolioHashChanges(
      contextOf: contextOf,
      isMounted: isMounted,
      pageIndex: pageIndex,
      readActivePageCount: readActivePageCount,
      onGoTo: onGoTo,
    );

    if (pageIndex.value > 0) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (isMounted() && !AppBreakpoints.isDesktop(contextOf())) {
          onScrollMobile(pageIndex.value, syncUrl: false);
        }
      });
    }
  }

  void _schedulePrefetch() {
    if (WidgetsBinding.instance.runtimeType.toString().contains('Test')) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!isMounted()) return;
      _idlePrefetchTimer?.cancel();
      _idlePrefetchTimer = Timer(AppMotion.idleDesktopMount, () {
        if (!isMounted()) return;
        unawaited(prefetchPortfolioSections(
          currentPage: pageIndex.value,
          isMounted: isMounted,
        ));
      });
    });
  }

  void scheduleArtworkPrecache(BuildContext context) {
    if (_imagesPrecached) return;
    _imagesPrecached = true;
    if (!_workArtworkPrecached && pageIndex.value == 0) {
      _watchingWorkPrecache = true;
      pageIndex.addListener(_onPageChangedForArtwork);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!isMounted()) return;
      final ctx = contextOf();
      precacheImage(AssetImage(coverPortraitAsset(ctx)), ctx);
      if (pageIndex.value >= 1) {
        _precacheWorkArtworkOnce();
      }
    });
  }

  void _onPageChangedForArtwork() {
    if (_workArtworkPrecached || pageIndex.value < 1) return;
    _stopWatchingWorkPrecache();
    WidgetsBinding.instance
        .addPostFrameCallback((_) => _precacheWorkArtworkOnce());
  }

  void _precacheWorkArtworkOnce() {
    if (_workArtworkPrecached || !isMounted()) return;
    _workArtworkPrecached = true;
    _stopWatchingWorkPrecache();
    precacheDeferredProjectArtwork(contextOf());
  }

  void _stopWatchingWorkPrecache() {
    if (!_watchingWorkPrecache) return;
    _watchingWorkPrecache = false;
    pageIndex.removeListener(_onPageChangedForArtwork);
  }

  void _onCaseStudySectionJump() {
    final section = CaseStudyRouter.pendingSectionRequest.value;
    if (section == null || !isMounted()) return;
    CaseStudyRouter.pendingSectionRequest.value = null;
    HomeRouteParser.applyAboutTabFromSection(section);
    HomeRouteParser.applySectionSubRoute(
      section,
      HomeRouteParser.sectionFromHash(section),
    );
    final target = UrlSyncService.instance
        .hashToIndex(section)
        .clamp(0, readActivePageCount() - 1);
    onGoTo(target, syncUrl: false);
  }

  void scheduleSettle(int page, {bool pushHistory = false}) {
    _settleTimer?.cancel();
    _settleTimer = Timer(AppMotion.sm, () {
      if (!isMounted()) return;
      dispatchSectionSettled(
        context: contextOf(),
        page: page,
        mobileLayout: !AppBreakpoints.isDesktop(contextOf()),
        pushHistory: pushHistory,
      );
    });
  }

  void cancelSettle() => _settleTimer?.cancel();

  void dispose() {
    _settleTimer?.cancel();
    _idlePrefetchTimer?.cancel();
    _stopWatchingWorkPrecache();
    CaseStudyRouter.pendingSectionRequest
        .removeListener(_onCaseStudySectionJump);
    _cancelHashListener?.call();
    _stopConsentListener();
    consentInset.dispose();
  }
}
