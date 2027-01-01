import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';

part 'scrollable_viewport_chrome.dart';

/// Vertical space (px) the floating desktop TopNav pill occupies from
/// the top edge of the viewport: SafeArea top + margin (smd) + pill
/// height (~44px) + shadow slop. Screens that live under the nav must
/// reserve this much extra top padding on desktop so their headings /
/// content don't render behind the pill.
const double _kTopNavReserve = 64;

/// Space (px) the floating MobileNav pill occupies at the bottom on
/// narrow viewports: bottom:16 offset + pill (~48) + safe area slop.
/// Screens reserve this much bottom padding on narrow viewports so
/// trailing content doesn't render behind the pill.
const double _kBottomNavReserve = 80;

/// Space (px) the floating global icon cluster occupies at the top on
/// narrow viewports. Screens reserve this much top padding so mastheads
/// don't collide with the globe/theme toggles.
const double _kMobileTopReserve = 64;

/// Distance from the viewport's right edge kept clear on desktop for the
/// vertical page-indicator dots (pinned 12px in, ~20px wide).
const double _kSideRailReserve = 48;

/// Max content width shared by the left-aligned desktop sections (Work,
/// Experience, Skills, Engineering, About). Each used to pick its
/// own (1200-1600), so the section header's left edge jumped between
/// 48px and 168px at 1440px as you paged. The centred Intro and Contact
/// compositions keep their narrower widths.
const double kSectionMaxWidth = 1280;

/// Shared screen shell: SafeArea + centered content column + capped
/// max-width + top-nav reserve.
class AppScreenShell extends StatelessWidget {
  const AppScreenShell({
    super.key,
    required this.child,
    this.maxWidth = 1200,
    this.verticalPadding = AppSpacing.lg,
    this.reserveBottomNav = true,
    this.reserveMobileTop = true,
    this.scrollable = false,
    this.centerVertically = false,
  });

  final Widget child;
  final double maxWidth;
  final double verticalPadding;
  final bool reserveBottomNav;
  final bool reserveMobileTop;

  /// When true, wraps the full viewport width in a [SingleChildScrollView] so
  /// mouse wheel scrolling works anywhere on the screen (including wide side
  /// margins on 1440px/4K displays) and the scrollbar hugs the outer edge.
  final bool scrollable;

  /// Vertically center short content inside the scrollable viewport (e.g. Cover).
  final bool centerVertically;

  static double horizontalPadding(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= AppBreakpoints.desktopWide) return 48;
    if (width >= AppBreakpoints.desktop) return 32;
    if (width >= AppBreakpoints.mobile) return 24;
    if (width < 360) {
      return 12; // Extra breathability for compact displays (e.g. 320px iPhone SE)
    }
    return 16;
  }

  /// Horizontal padding inside a centred box of [maxWidth]. On desktop
  /// the content must not run under the page-indicator dots: whatever of
  /// [kSideRailReserve] the box doesn't already leave free becomes
  /// padding (on both sides, to stay centred).
  static double _sideInset(BuildContext context, double maxWidth) {
    final side = horizontalPadding(context);
    if (!AppBreakpoints.isDesktop(context)) return side;
    final width = MediaQuery.sizeOf(context).width;
    final freeEachSide = math.max(0.0, (width - maxWidth) / 2);
    return math.max(side, _kSideRailReserve - freeEachSide);
  }

  /// Canonical shell padding shared across screens so masthead baselines and
  /// side gutters stay pixel-identical across paged and scrollable views.
  static EdgeInsetsGeometry _resolvePadding(
    BuildContext context, {
    required double maxWidth,
    required double verticalPadding,
    bool reserveBottomNav = true,
    bool reserveMobileTop = true,
  }) {
    final wide = AppBreakpoints.isDesktop(context);
    final topExtra =
        wide ? _kTopNavReserve : (reserveMobileTop ? _kMobileTopReserve : 0.0);
    // Keep the scrolling viewport above the animated Next control, even
    // when its label has been enlarged by the system text scale.
    final bottom = !reserveBottomNav
        ? (wide ? math.max(verticalPadding, AppSpacing.xxl) : verticalPadding)
        : wide
            ? math.max(verticalPadding,
                44.0 + MediaQuery.textScalerOf(context).scale(16))
            : verticalPadding + _kBottomNavReserve;

    final side = _sideInset(context, maxWidth);
    final hasProgressRail =
        !wide && MediaQuery.sizeOf(context).width >= AppBreakpoints.mobile;
    // On portrait tablets the page-progress rail floats at the trailing edge;
    // phones omit the rail so both margins stay symmetrical.
    return EdgeInsetsDirectional.fromSTEB(
      side,
      verticalPadding + topExtra,
      hasProgressRail ? side + 8 : side,
      bottom,
    );
  }

  @override
  Widget build(BuildContext context) {
    final shellPadding = _resolvePadding(
      context,
      maxWidth: maxWidth,
      verticalPadding: verticalPadding,
      reserveBottomNav: reserveBottomNav,
      reserveMobileTop: reserveMobileTop,
    );

    final constrained = ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: Padding(
        padding: shellPadding,
        child: child,
      ),
    );

    final Widget content = scrollable
        ? _ScrollableViewportChrome(
            centerVertically: centerVertically,
            child: constrained,
          )
        : Center(child: constrained);

    return Semantics(
      container: true,
      child: SafeArea(child: content),
    );
  }
}
