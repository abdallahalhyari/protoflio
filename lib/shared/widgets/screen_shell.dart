import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';

/// Vertical space (px) the floating desktop TopNav pill occupies from
/// the top edge of the viewport: SafeArea top + margin (smd) + pill
/// height (~44px) + shadow slop. Screens that live under the nav must
/// reserve this much extra top padding on desktop so their headings /
/// content don't render behind the pill.
const double kTopNavReserve = 64;

/// Space (px) the floating MobileNav pill occupies at the bottom on
/// narrow viewports: bottom:16 offset + pill (~48) + safe area slop.
/// Screens reserve this much bottom padding on narrow viewports so
/// trailing content doesn't render behind the pill.
const double kBottomNavReserve = 80;

/// Space (px) the floating global icon cluster occupies at the top on
/// narrow viewports. Screens reserve this much top padding so mastheads
/// don't collide with the globe/theme toggles.
const double kMobileTopReserve = 64;

/// Distance from the viewport's right edge kept clear on desktop for the
/// vertical page-indicator dots (pinned 12px in, ~20px wide).
const double kSideRailReserve = 48;

/// Max content width shared by the left-aligned desktop sections (Work,
/// Experience, Skills, Engineering, About). Each used to pick its
/// own (1200-1600), so the section header's left edge jumped between
/// 48px and 168px at 1440px as you paged. The centred Intro and Contact
/// compositions keep their narrower widths.
const double kSectionMaxWidth = 1280;

/// Canonical left index rail width shared across master-detail desktop
/// sections (Work, Skills, Engineering) so the rail-to-stage vertical split
/// stays locked on the same horizontal gridline as you page.
const double kMasterRailWidth = 318;

/// Shared screen shell: SafeArea + centered content column + capped
/// max-width + top-nav reserve. (backdrop system removed).
class AppScreenShell extends StatelessWidget {
  const AppScreenShell({
    super.key,
    required this.child,
    this.maxWidth = 1200,
    this.padding,
    this.verticalPadding = AppSpacing.lg,
    this.hPad,
    this.safeArea = true,
    this.reserveTopNav = true,
    this.reserveBottomNav = true,
    this.reserveMobileTop = true,
    this.scrollable = false,
    this.centerVertically = false,
  });

  final Widget child;
  final double maxWidth;
  final EdgeInsets? padding;
  final double verticalPadding;
  final double? hPad;
  final bool safeArea;

  /// Add `kTopNavReserve` to the top padding on viewports wide enough
  /// for the floating TopNav pill to render (>= `AppBreakpoints.tablet`,
  /// which matches the width at which `HomeScreen` mounts the pill).
  /// Turn off for pages that fully own the viewport (e.g. splash / hero
  /// wordmarks that intentionally sit under the nav).
  final bool reserveTopNav;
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
  /// padding (on both sides, to stay centred). Public so screens that
  /// build their own box line up with the shell.
  static double sideInset(BuildContext context, double maxWidth,
      {double? hPad}) {
    final side = hPad ?? horizontalPadding(context);
    if (!AppBreakpoints.isDesktop(context)) return side;
    final width = MediaQuery.sizeOf(context).width;
    final freeEachSide = math.max(0.0, (width - maxWidth) / 2);
    return math.max(side, kSideRailReserve - freeEachSide);
  }

  /// Canonical shell padding shared by [AppScreenShell] and
  /// [ScrollableAppScreenShell] so masthead baselines and side gutters stay
  /// pixel-identical across paged and scrollable screens.
  static EdgeInsetsGeometry resolvePadding(
    BuildContext context, {
    required double maxWidth,
    required double verticalPadding,
    double? hPad,
    bool reserveTopNav = true,
    bool reserveBottomNav = true,
    bool reserveMobileTop = true,
  }) {
    final wide = AppBreakpoints.isDesktop(context);
    final topExtra = wide
        ? (reserveTopNav ? kTopNavReserve : 0.0)
        : (reserveMobileTop ? kMobileTopReserve : 0.0);
    // Keep the scrolling viewport above the animated Next control, even
    // when its label has been enlarged by the system text scale.
    final bottom = !reserveBottomNav
        ? verticalPadding
        : wide
            ? math.max(verticalPadding,
                44.0 + MediaQuery.textScalerOf(context).scale(16))
            : verticalPadding + kBottomNavReserve;

    final side = sideInset(context, maxWidth, hPad: hPad);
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
    final shellPadding = padding ??
        resolvePadding(
          context,
          maxWidth: maxWidth,
          verticalPadding: verticalPadding,
          hPad: hPad,
          reserveTopNav: reserveTopNav,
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

    Widget content = scrollable
        ? _ScrollableViewportChrome(
            centerVertically: centerVertically,
            child: constrained,
          )
        : Center(child: constrained);

    if (safeArea) content = SafeArea(child: content);
    return Semantics(
      container: true,
      child: content,
    );
  }
}

/// Full-viewport desktop scroller with an outer-edge scrollbar thumb and a
/// subtle top/bottom edge fade that activates only when content overflows so
/// scrolled headings dissolve cleanly behind floating chrome without costing a
/// `saveLayer` on non-scrolling screens.
class _ScrollableViewportChrome extends StatefulWidget {
  const _ScrollableViewportChrome({
    required this.centerVertically,
    required this.child,
  });

  final bool centerVertically;
  final Widget child;

  @override
  State<_ScrollableViewportChrome> createState() =>
      _ScrollableViewportChromeState();
}

class _ScrollableViewportChromeState extends State<_ScrollableViewportChrome> {
  final ScrollController _controller = ScrollController();
  final GlobalKey _scrollerKey = GlobalKey();
  bool _fadeTop = false;
  bool _fadeBottom = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_recomputeFades);
    WidgetsBinding.instance.addPostFrameCallback((_) => _recomputeFades());
  }

  @override
  void dispose() {
    _controller.removeListener(_recomputeFades);
    _controller.dispose();
    super.dispose();
  }

  void _recomputeFades() {
    if (!mounted || !_controller.hasClients) return;
    final pos = _controller.position;
    if (!pos.hasContentDimensions) return;
    final top = pos.pixels > 2;
    final bottom = pos.pixels < pos.maxScrollExtent - 2;
    if (top != _fadeTop || bottom != _fadeBottom) {
      setState(() {
        _fadeTop = top;
        _fadeBottom = bottom;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollMetricsNotification>(
      onNotification: (_) {
        WidgetsBinding.instance.addPostFrameCallback((_) => _recomputeFades());
        return false;
      },
      child: LayoutBuilder(
        builder: (context, viewport) {
          final scroller = SingleChildScrollView(
            key: _scrollerKey,
            controller: _controller,
            primary: false,
            physics: const ClampingScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minWidth: viewport.hasBoundedWidth ? viewport.maxWidth : 0.0,
                minHeight: viewport.hasBoundedHeight ? viewport.maxHeight : 0.0,
              ),
              child: Align(
                alignment: widget.centerVertically
                    ? Alignment.center
                    : Alignment.topCenter,
                child: widget.child,
              ),
            ),
          );

          final withScrollbar = RawScrollbar(
            controller: _controller,
            thickness: 5,
            radius: const Radius.circular(AppRadius.sm),
            thumbColor: context.glassBorderStrong,
            mainAxisMargin: AppSpacing.xs,
            crossAxisMargin: AppSpacing.xs,
            fadeDuration: AppMotion.snap,
            timeToFade: AppMotion.ambient,
            child: scroller,
          );

          if (!_fadeTop && !_fadeBottom) {
            return withScrollbar;
          }

          const topFadeStop = 0.035;
          const bottomFadeStop = 0.075;
          return ShaderMask(
            blendMode: BlendMode.dstIn,
            shaderCallback: (rect) => LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: const [
                Colors.transparent,
                Colors.black,
                Colors.black,
                Colors.transparent,
              ],
              stops: [
                0.0,
                _fadeTop ? topFadeStop : 0.0,
                _fadeBottom ? 1.0 - bottomFadeStop : 1.0,
                1.0,
              ],
            ).createShader(rect),
            child: withScrollbar,
          );
        },
      ),
    );
  }
}
