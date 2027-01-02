import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show ScrollDirection, SemanticsRole;
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/shell/presentation/controllers/home_controller.dart';
import 'package:profile/features/shell/presentation/widgets/desktop_toolbar.dart';
import 'package:profile/features/shell/presentation/widgets/portfolio_nav.dart';
import 'package:profile/features/shell/presentation/widgets/scroll_to_top_button.dart';
import 'package:profile/shared/widgets/page_activity.dart';
import 'package:profile/shared/widgets/scrollable_screen_shell.dart';

/// A single scrollable portfolio with navigation fixed above its sections.
class DesktopHomeLayout extends StatelessWidget {
  const DesktopHomeLayout({
    super.key,
    required this.scrollController,
    required this.pageIndex,
    required this.pageCount,
    required this.desktopPageKeys,
    required this.onUserScroll,
    required this.buildDesktopPage,
  });

  final ScrollController scrollController;
  final ValueNotifier<int> pageIndex;
  final int pageCount;
  final List<GlobalKey> desktopPageKeys;
  final VoidCallback onUserScroll;
  final Widget Function(int index) buildDesktopPage;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          top: 68 + MediaQuery.paddingOf(context).top,
          child: Semantics(
            role: SemanticsRole.main,
            container: true,
            explicitChildNodes: true,
            child: ContinuousDesktopScope(
              child: NotificationListener<UserScrollNotification>(
                onNotification: (notification) {
                  if (notification.depth == 0 &&
                      notification.metrics.axis == Axis.vertical &&
                      notification.direction != ScrollDirection.idle) {
                    onUserScroll();
                  }
                  return false;
                },
                child: ListView.builder(
                  key:
                      const PageStorageKey<String>('desktop_continuous_scroll'),
                  controller: scrollController,
                  itemCount: pageCount,
                  scrollCacheExtent: const ScrollCacheExtent.pixels(100000),
                  itemBuilder: (context, index) => DecoratedBox(
                    decoration: BoxDecoration(
                      border: index == 0
                          ? null
                          : Border(top: BorderSide(color: context.divider)),
                    ),
                    child: ValueListenableBuilder<int>(
                      valueListenable: pageIndex,
                      builder: (context, active, child) => PageActivity(
                        isActive: active == index,
                        child: child!,
                      ),
                      child: RepaintBoundary(
                        key: ValueKey('desktop_page_repaint_$index'),
                        child: KeyedSubtree(
                          key: desktopPageKeys[index],
                          child: buildDesktopPage(index),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: IgnorePointer(
            child: Container(
              height: 68 + MediaQuery.paddingOf(context).top,
              decoration: BoxDecoration(
                color: context.glassSurface,
                border: Border(bottom: BorderSide(color: context.divider)),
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
          child: SafeArea(child: RepaintBoundary(child: DesktopToolbar())),
        ),
        if (HomeController.maybeOf(context) case final controller?)
          PositionedDirectional(
            bottom: 24,
            end: 24,
            child: SafeArea(
              child: ValueListenableBuilder<bool>(
                valueListenable: controller.showScrollToTop,
                builder: (context, show, _) {
                  if (!show) return const SizedBox.shrink();
                  return ScrollToTopButton(
                    onPressed: () => AppMedia.reduceMotion(context)
                        ? scrollController.jumpTo(0)
                        : scrollController.animateTo(
                            0,
                            duration: AppMotion.sectionScroll,
                            curve: AppMotion.easeOutSnappy,
                          ),
                  );
                },
              ),
            ),
          ),
      ],
    );
  }
}
