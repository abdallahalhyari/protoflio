import 'dart:async';

import 'package:flutter/material.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/shell/presentation/controllers/home_navigation_helpers.dart';
import 'package:profile/features/shell/presentation/widgets/deferred_page.dart';
import 'package:profile/features/shell/presentation/widgets/mobile_app_bar.dart';

/// Coordinates the continuous mobile scroll feed: updates the active section
/// indicator as the visitor scrolls, shows/hides the scroll-to-top pill, and
/// animates targeted section jumps while waiting for lazy sections to settle.
class MobileSectionScrollCoordinator {
  MobileSectionScrollCoordinator({
    required this.pageIndex,
    required this.sectionKeys,
    required this.showScrollToTop,
    required this.mobilePageCount,
    required this.contextOf,
    required this.isMounted,
    required this.focusKeyboardNav,
    required this.onScheduleSettle,
    required this.onCancelSettle,
    required this.onRememberSection,
  }) {
    controller.addListener(_onScroll);
  }

  final ScrollController controller = ScrollController();
  final ValueNotifier<int> pageIndex;
  final List<GlobalKey> sectionKeys;
  final ValueNotifier<bool> showScrollToTop;
  final int mobilePageCount;
  final BuildContext Function() contextOf;
  final bool Function() isMounted;
  final VoidCallback focusKeyboardNav;
  final void Function(int page, {bool pushHistory}) onScheduleSettle;
  final VoidCallback onCancelSettle;
  final Future<void> Function(int page) onRememberSection;

  double _lastScrollSample = -1e9;
  int _jumpId = 0;
  bool _jumpInFlight = false;
  bool _sweepScheduled = false;

  void _onScroll() {
    if (!controller.hasClients) return;
    final offset = controller.offset;
    final showTop = offset > 400;
    if (showTop != showScrollToTop.value) {
      showScrollToTop.value = showTop;
    }

    if (_jumpInFlight) return;
    if ((offset - _lastScrollSample).abs() < 10) return;
    _lastScrollSample = offset;

    if (_sweepScheduled) return;
    _sweepScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _sweepScheduled = false;
      if (isMounted() && !_jumpInFlight) {
        final visibleIndex = findVisibleMobileSectionIndex(sectionKeys);
        if (visibleIndex != null && visibleIndex != pageIndex.value) {
          pageIndex.value = visibleIndex;
          onScheduleSettle(visibleIndex);
        }
      }
    });
  }

  void scrollTo(int index, {bool syncUrl = true}) {
    final target = index.clamp(0, mobilePageCount - 1);
    pageIndex.value = target;
    focusKeyboardNav();
    if (syncUrl) {
      onScheduleSettle(target, pushHistory: true);
    } else {
      onCancelSettle();
      unawaited(onRememberSection(target));
    }
    if (target == 0 && controller.hasClients) {
      final context = contextOf();
      if (AppMedia.reduceMotion(context)) {
        controller.jumpTo(0);
        return;
      }
      controller.animateTo(
        0,
        duration: AppMotion.sectionScroll,
        curve: AppMotion.standard,
      );
      return;
    }
    _animateSectionIntoView(target);
  }

  void _animateSectionIntoView(int target, {int retry = 0, int? jumpId}) {
    final id = jumpId ?? ++_jumpId;
    if (id != _jumpId) return;
    final keyContext = sectionKeys[target].currentContext;
    if (keyContext == null) {
      if (retry < 1 && controller.hasClients) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (isMounted()) {
            _animateSectionIntoView(target, retry: retry + 1, jumpId: id);
          }
        });
      }
      return;
    }
    if (!controller.hasClients) return;
    final box = keyContext.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize || !box.attached) return;

    final context = contextOf();
    final currentOffset = controller.offset;
    final topInViewport = box.localToGlobal(Offset.zero).dy;
    final barClearance =
        MobileAppBar.kBarHeight + MediaQuery.paddingOf(context).top;
    final targetOffset = (currentOffset + (topInViewport - barClearance)).clamp(
      controller.position.minScrollExtent,
      controller.position.maxScrollExtent,
    );

    if ((targetOffset - currentOffset).abs() < 4) {
      if (id == _jumpId) _jumpInFlight = false;
      return;
    }

    _jumpInFlight = true;
    final Future<void> move = AppMedia.reduceMotion(context)
        ? Future<void>.sync(() => controller.jumpTo(targetOffset))
        : controller.animateTo(
            targetOffset,
            duration: retry == 0 ? AppMotion.sectionScroll : AppMotion.sm,
            curve: AppMotion.standard,
          );
    move.whenComplete(() {
      if (!isMounted() || id != _jumpId) return;
      if (!StaggeredMount.isIdle) {
        StaggeredMount.idle.then((_) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (isMounted()) {
              _animateSectionIntoView(target, retry: retry, jumpId: id);
            }
          });
        });
        return;
      }
      if (retry < 3) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (isMounted()) {
            _animateSectionIntoView(target, retry: retry + 1, jumpId: id);
          }
        });
      } else {
        _jumpInFlight = false;
      }
    });
  }

  void dispose() {
    controller.removeListener(_onScroll);
    controller.dispose();
  }
}
