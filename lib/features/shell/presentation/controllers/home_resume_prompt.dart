import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart' show HardwareKeyboard;
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/services/url_sync_service.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_router.dart';
import 'package:profile/features/shell/presentation/controllers/home_navigation_helpers.dart';
import 'package:profile/features/shell/presentation/utils/home_route_parser.dart';
import 'package:profile/features/shell/presentation/widgets/portfolio_nav.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/app_toast.dart';

/// Prompts returning visitors on the cover page with a non-blocking corner
/// toast to jump back to their last visited portfolio section.
Future<void> offerHomeResume({
  required BuildContext context,
  required ValueNotifier<int> pageIndex,
  required ValueNotifier<double> consentInset,
  required int Function() readActivePageCount,
  required void Function(int target) onGoTo,
  required void Function(int target) onScrollMobile,
}) async {
  final saved = await HomeResumePersistence.loadLastSection(
    readIsDesktop: () => AppBreakpoints.isDesktop(context),
    isMounted: () => context.mounted,
  );
  if (!context.mounted || saved == null || saved <= 0) return;
  if (consentInset.value > 0 || MediaQuery.sizeOf(context).height < 660) {
    return;
  }
  await Future<void>.delayed(AppMotion.ambient);
  if (!context.mounted || pageIndex.value != 0 || CaseStudyRouter.hasOpen) {
    return;
  }
  final labels = TopNav.getLabels(context);
  final l10n = AppLocalizations.of(context)!;
  final target = saved.clamp(1, readActivePageCount() - 1);
  final prompt = AppToast.showCornerAction(
    context,
    message: l10n.welcomeBack(labels[target]),
    actionLabel: l10n.continueAction,
    onAction: () {
      if (!context.mounted) return;
      if (AppBreakpoints.isDesktop(context)) {
        onGoTo(target);
      } else {
        onScrollMobile(target);
      }
    },
  );
  void dismissOnLeave() {
    if (pageIndex.value != 0) prompt.close();
  }

  pageIndex.addListener(dismissOnLeave);
  unawaited(
      prompt.closed.then((_) => pageIndex.removeListener(dismissOnLeave)));
}

/// Syncs the URL hash, resume persistence, analytics screen name, and screen
/// reader announcement once section scrolling settles on [page].
void dispatchSectionSettled({
  required BuildContext context,
  required int page,
  required bool mobileLayout,
  required bool pushHistory,
}) {
  final currentHash = UrlSyncService.instance.getInitialHash();
  final currentSection = HomeRouteParser.sectionFromHash(currentHash);
  final hasSectionSubRoute = currentHash != null &&
      HomeRouteParser.subSlugFromHash(currentHash) != null &&
      (currentSection == 'engineering' ||
          currentSection == 'stack' ||
          currentSection == 'skills');
  final preserveSubRoute = !CaseStudyRouter.hasOpen &&
      hasSectionSubRoute &&
      UrlSyncService.instance.hashToIndex(currentHash) == page;
  final hash = preserveSubRoute
      ? currentHash
      : UrlSyncService.instance.indexToHash(
          page,
          mobileLayout: mobileLayout,
        );
  if (!CaseStudyRouter.hasOpen) {
    if (pushHistory) {
      UrlSyncService.instance.pushHash(hash);
    } else {
      UrlSyncService.instance.updateHash(hash);
    }
  }
  unawaited(
    HomeResumePersistence.rememberSection(page, mobileLayout: mobileLayout),
  );
  final labels = TopNav.getLabels(context);
  if (page >= 0 && page < labels.length) {
    Analytics.screen(labels[page], className: 'HomeScreen');
    unawaited(SemanticsService.sendAnnouncement(
      View.of(context),
      labels[page],
      Directionality.of(context),
    ));
  }
}

/// Runs a desktop [PageController] jump or animated page transition to [target],
/// pre-stepping adjacent neighbors cleanly on multi-page jumps.
void runDesktopPageTurn({
  required BuildContext context,
  required PageController controller,
  required int target,
  required bool instant,
  required ValueNotifier<bool> isPageTransitioning,
  required int Function() nextTurnId,
  required bool Function(int turnId) isCurrentTurn,
  required ValueNotifier<DateTime> lastPageTurnCompletedAt,
}) {
  if (!controller.hasClients || controller.positions.length != 1) return;
  final wasTransitioning = isPageTransitioning.value;
  isPageTransitioning.value = true;
  final current = controller.page?.round() ?? target;
  if (!wasTransitioning && (target - current).abs() > 1) {
    final preStep = target > current ? target - 1 : target + 1;
    controller.jumpToPage(preStep);
  }
  SoundService.instance.playPageTurn();
  final turnId = nextTurnId();
  void settle() {
    if (!isCurrentTurn(turnId)) return;
    isPageTransitioning.value = false;
    lastPageTurnCompletedAt.value = DateTime.now();
  }

  if (instant ||
      HardwareKeyboard.instance.logicalKeysPressed.isNotEmpty ||
      AppMedia.reduceMotion(context)) {
    controller.jumpToPage(target);
    settle();
    return;
  }
  controller
      .animateToPage(
        target,
        duration: AppMotion.pageTurn,
        curve: AppMotion.easeOutSnappy,
      )
      .then((_) => settle())
      .catchError((_) => settle());
}
