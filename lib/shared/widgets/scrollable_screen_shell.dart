import 'package:flutter/material.dart';
import 'package:profile/shared/widgets/screen_shell.dart';
import 'package:profile/core/theme/tokens.dart';

/// Marks desktop sections that participate in the shared vertical page.
class ContinuousDesktopScope extends InheritedWidget {
  const ContinuousDesktopScope({super.key, required super.child});

  static bool of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ContinuousDesktopScope>() !=
      null;

  @override
  bool updateShouldNotify(ContinuousDesktopScope oldWidget) => false;
}

/// Centers section content and gives standalone sections their own scroll view.
///
/// In a continuous portfolio, the parent owns vertical scrolling and the
/// section retains its responsive padding and width.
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
    final continuousDesktop = ContinuousDesktopScope.of(context);
    final vPad =
        verticalPadding ?? (isContinuousMobile ? AppSpacing.md : AppSpacing.lg);

    return AppScreenShell(
      maxWidth: maxWidth,
      verticalPadding: vPad,
      reserveBottomNav: !isContinuousMobile && !continuousDesktop,
      reserveMobileTop: !isContinuousMobile,
      scrollable: !isContinuousMobile && !continuousDesktop,
      centerVertically: centerVertically,
      child: cachedChild,
    );
  }
}
