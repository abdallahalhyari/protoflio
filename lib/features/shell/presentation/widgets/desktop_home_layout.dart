import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/shell/presentation/widgets/desktop_scroll_interceptor.dart';
import 'package:profile/features/shell/presentation/widgets/desktop_toolbar.dart';
import 'package:profile/features/shell/presentation/widgets/folio_bar.dart';
import 'package:profile/features/shell/presentation/widgets/magazine_page_transformer.dart';
import 'package:profile/features/shell/presentation/widgets/portfolio_nav.dart';
import 'package:profile/features/shell/presentation/widgets/quick_jump_dock_chip.dart';
import 'package:profile/shared/widgets/conditional_blur.dart';
import 'package:profile/shared/widgets/page_activity.dart';

class DesktopHomeLayout extends StatelessWidget {
  const DesktopHomeLayout({
    super.key,
    required this.controller,
    required this.pageIndex,
    required this.pageCount,
    required this.desktopPageKeys,
    required this.isPageTransitioning,
    required this.lastPageTurnCompletedAt,
    required this.onNext,
    required this.onPrev,
    required this.buildDesktopPage,
    this.onShowCommandPalette,
  });

  final PageController controller;
  final ValueNotifier<int> pageIndex;
  final int pageCount;
  final List<GlobalKey> desktopPageKeys;
  final ValueNotifier<bool> isPageTransitioning;
  final ValueNotifier<DateTime> lastPageTurnCompletedAt;
  final VoidCallback onNext;
  final VoidCallback onPrev;
  final Widget Function(int index) buildDesktopPage;
  final VoidCallback? onShowCommandPalette;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final showBottomFolio = size.height >= 360 && size.width >= 240;
    return DesktopScrollInterceptor(
      onNext: onNext,
      onPrev: onPrev,
      isPageTransitioning: isPageTransitioning,
      lastPageTurnCompletedAt: lastPageTurnCompletedAt,
      child: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                Scrollable(
                  key: const PageStorageKey<String>('desktop_pageview'),
                  controller: controller,
                  physics: const NeverScrollableScrollPhysics(),
                  viewportBuilder: (context, position) {
                    return Viewport(
                      offset: position,
                      // Keep every page laid out (100000px) so turns never stutter.
                      scrollCacheExtent: const ScrollCacheExtent.pixels(100000),
                      slivers: [
                        SliverFillViewport(
                          delegate: SliverChildBuilderDelegate(
                            (context, index) {
                              return MagazinePageTransformer(
                                controller: controller,
                                index: index,
                                // Pre-built neighbours and kept-alive pages stay mounted, so
                                // only the visible page may hold keyboard focus.
                                child: ValueListenableBuilder<int>(
                                  valueListenable: pageIndex,
                                  builder: (context, active, page) =>
                                      ExcludeFocus(
                                    excluding: active != index,
                                    child: PageActivity(
                                      isActive: active == index,
                                      child: page!,
                                    ),
                                  ),
                                  child: RepaintBoundary(
                                    key: ValueKey(
                                      'desktop_page_repaint_$index',
                                    ),
                                    child: KeyedSubtree(
                                      key: desktopPageKeys[index],
                                      child: buildDesktopPage(index),
                                    ),
                                  ),
                                ),
                              );
                            },
                            childCount: pageCount,
                          ),
                        ),
                      ],
                    );
                  },
                ),
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: ValueListenableBuilder<int>(
                    valueListenable: pageIndex,
                    builder: (context, active, _) {
                      final scrolledSection = active > 0;
                      return ConditionalBlur(
                        sigma: scrolledSection ? 18 : 0,
                        child: AnimatedContainer(
                          duration: AppMedia.reduceMotion(context)
                              ? Duration.zero
                              : AppMotion.snap,
                          curve: AppMotion.easeOutSnappy,
                          height: 68 + MediaQuery.paddingOf(context).top,
                          decoration: BoxDecoration(
                            color: scrolledSection
                                ? context.glassSurface
                                : Colors.transparent,
                            border: Border(
                              bottom: BorderSide(
                                color: scrolledSection
                                    ? context.divider
                                    : Colors.transparent,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: IgnorePointer(
                    child: ExcludeSemantics(
                      child: ValueListenableBuilder<int>(
                        valueListenable: pageIndex,
                        builder: (context, active, _) {
                          final factor =
                              ((active + 1) / pageCount).clamp(0.0, 1.0);
                          // Animate only the paint transform. For a keyboard jump the
                          // pager has already settled when this builder runs.
                          final instant = AppMedia.reduceMotion(context) ||
                              !isPageTransitioning.value;
                          final start = AlignmentDirectional.centerStart
                              .resolve(Directionality.of(context));
                          final isDark = context.isDarkMode;
                          return SizedBox(
                            height: 2.5,
                            child: RepaintBoundary(
                              child: TweenAnimationBuilder<double>(
                                key: const Key('section_progress'),
                                tween: Tween(end: factor),
                                duration: instant
                                    ? Duration.zero
                                    : AppMotion.switcher,
                                curve: AppMotion.easeOutSnappy,
                                builder: (_, value, child) => Transform.scale(
                                  scaleX: value,
                                  scaleY: 1,
                                  alignment: start,
                                  child: child,
                                ),
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    color: context.accentText,
                                    gradient: isDark
                                        ? const LinearGradient(
                                            colors: [
                                              AppColors.gold,
                                              AppColors.goldSoft,
                                            ],
                                          )
                                        : null,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
                const Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: SafeArea(child: TopNav()),
                ),
                const PositionedDirectional(
                  top: 12,
                  end: 24,
                  child: SafeArea(
                    child: RepaintBoundary(child: DesktopToolbar()),
                  ),
                ),
              ],
            ),
          ),
          if (showBottomFolio)
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(24, 6, 24, 12),
                child: Row(
                  children: [
                    const RepaintBoundary(child: FolioBar()),
                    const Spacer(),
                    if (onShowCommandPalette != null && size.width >= 680)
                      QuickJumpDockChip(onTap: onShowCommandPalette!),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
