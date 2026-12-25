import 'package:flutter/material.dart';
import 'package:profile/shared/widgets/screen_shell.dart';
import 'package:profile/core/theme/tokens.dart';

/// Full-viewport scrollable shell for desktop paged sections and continuous
/// mobile feeds.
///
/// On desktop (`!isContinuousMobile`), [SingleChildScrollView] spans the full
/// viewport width with the centered [maxWidth] column inside it — so mouse
/// wheel scrolling works smoothly even in wide side margins on 1440px/4K
/// monitors, and the scrollbar sits at the outer edge of the viewport.
class ScrollableAppScreenShell extends StatelessWidget {
  final Widget child;
  final bool isContinuousMobile;
  final double maxWidth;
  final double? verticalPadding;

  /// Vertically center short pages (e.g. Cover/Intro) within the viewport.
  final bool centerVertically;

  const ScrollableAppScreenShell({
    super.key,
    required this.child,
    this.isContinuousMobile = false,
    this.maxWidth = 1040,
    this.verticalPadding,
    this.centerVertically = false,
  });

  @override
  Widget build(BuildContext context) {
    final cachedChild = RepaintBoundary(child: child);
    final vPad =
        verticalPadding ?? (isContinuousMobile ? AppSpacing.md : AppSpacing.lg);

    return AppScreenShell(
      maxWidth: maxWidth,
      verticalPadding: vPad,
      reserveBottomNav: !isContinuousMobile,
      reserveMobileTop: !isContinuousMobile,
      scrollable: !isContinuousMobile,
      centerVertically: centerVertically,
      child: cachedChild,
    );
  }
}
