import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart'
    show OrdinalSortKey, ScrollDirection, SemanticsRole;

import 'package:profile/core/services/cv_service.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/contact/presentation/pages/contact_page.dart'
    deferred as contact_lib;
import 'package:profile/features/about/presentation/pages/about_page.dart'
    deferred as about_lib;
import 'package:profile/features/engineering/presentation/pages/engineering_page.dart'
    deferred as engineering_lib;
import 'package:profile/features/experience/presentation/pages/experience_page.dart'
    deferred as experience_lib;
import 'package:profile/features/intro/presentation/pages/intro_page.dart';
import 'package:profile/features/projects/presentation/pages/projects_page.dart'
    deferred as projects_lib;
import 'package:profile/features/skills/presentation/pages/skills_page.dart'
    deferred as skills_lib;
import 'package:profile/features/shell/presentation/controllers/home_controller.dart';
import 'package:profile/features/shell/presentation/widgets/deferred_mount.dart';
import 'package:profile/features/shell/presentation/widgets/deferred_page.dart';
import 'package:profile/features/shell/presentation/widgets/mobile_app_bar.dart';
import 'package:profile/features/shell/presentation/widgets/mobile_footer.dart';
import 'package:profile/features/shell/presentation/widgets/mobile_nav_sheet.dart';
import 'package:profile/features/shell/presentation/widgets/mobile_pager.dart';
import 'package:profile/features/shell/presentation/widgets/mobile_section_divider.dart';
import 'package:profile/features/shell/presentation/widgets/portfolio_nav.dart'
    show TopNav;
import 'package:profile/features/shell/presentation/widgets/scroll_to_top_button.dart';

/// Keep navigation outside the scroll viewport so project and contact
/// actions remain fully visible all the way to the bottom edge.
class MobileHomeLayout extends StatelessWidget {
  const MobileHomeLayout({
    super.key,
    required this.scrollController,
    required this.sectionKeys,
    this.onUserScroll,
  });

  final ScrollController scrollController;
  final VoidCallback? onUserScroll;
  final List<GlobalKey> sectionKeys;

  static String _dividerLabel(List<String> labels, int index) {
    if (index < 0 || index >= labels.length) return '';
    return labels[index];
  }

  @override
  Widget build(BuildContext context) {
    final controller = HomeController.of(context);
    final labels = TopNav.getLabels(context);
    return FocusTraversalGroup(
      policy: OrderedTraversalPolicy(),
      child: Column(children: [
        Expanded(
            child: Stack(
          children: [
            // Layer 1: Continuous scrollable column containing all 7 sections
            FocusTraversalOrder(
              order: const NumericFocusOrder(1),
              child: Semantics(
                role: SemanticsRole.main,
                container: true,
                explicitChildNodes: true,
                sortKey: const OrdinalSortKey(1),
                child: NotificationListener<UserScrollNotification>(
                  onNotification: (notification) {
                    if (notification.depth == 0 &&
                        notification.metrics.axis == Axis.vertical &&
                        notification.direction != ScrollDirection.idle) {
                      onUserScroll?.call();
                    }
                    return false;
                  },
                  child: ListView(
                    key: const PageStorageKey<String>('mobile_scrollview'),
                    controller: scrollController,
                    // Lay out all seven top-level slots so every section key has a
                    // position for menu/hash jumps. Far sections are 720px
                    // DeferredMount placeholders, so this stays cheap.
                    scrollCacheExtent: const ScrollCacheExtent.pixels(100000),
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.only(
                      top: 60 + MediaQuery.paddingOf(context).top,
                      bottom: AppSpacing.md,
                    ),
                    children: [
                      RepaintBoundary(
                        child: KeyedSubtree(
                          key: sectionKeys[0],
                          child: IntroPage(
                            onScrollDown: () =>
                                controller.scrollToMobileSection(1),
                            onViewWork: () =>
                                controller.scrollToMobileSection(1),
                            onContact: () =>
                                controller.scrollToMobileSection(6),
                            isContinuousMobile: true,
                          ),
                        ),
                      ),
                      _MobileDeferredSection(
                        sectionKey: sectionKeys[1],
                        sectionIndex: 1,
                        number: '02',
                        title: _dividerLabel(labels, 1),
                        // Below the fold on phones, so it stays out of the startup
                        // frames and builds on the reader's first scroll or once idle.
                        distance: 0,
                        mountWhenScrolled: true,
                        loader: projects_lib.loadLibrary,
                        builder: () =>
                            projects_lib.ProjectsPage(isContinuousMobile: true),
                      ),
                      _MobileDeferredSection(
                        sectionKey: sectionKeys[2],
                        sectionIndex: 2,
                        number: '03',
                        title: _dividerLabel(labels, 2),
                        loader: experience_lib.loadLibrary,
                        builder: () => experience_lib.ExperiencePage(
                            isContinuousMobile: true),
                      ),
                      _MobileDeferredSection(
                        sectionKey: sectionKeys[3],
                        sectionIndex: 3,
                        number: '04',
                        title: _dividerLabel(labels, 3),
                        loader: skills_lib.loadLibrary,
                        builder: () =>
                            skills_lib.SkillsPage(isContinuousMobile: true),
                      ),
                      _MobileDeferredSection(
                        sectionKey: sectionKeys[4],
                        sectionIndex: 4,
                        number: '05',
                        title: _dividerLabel(labels, 4),
                        loader: engineering_lib.loadLibrary,
                        builder: () => engineering_lib.EngineeringPage(
                            isContinuousMobile: true),
                      ),
                      _MobileDeferredSection(
                        sectionKey: sectionKeys[5],
                        sectionIndex: 5,
                        number: '06',
                        title: _dividerLabel(labels, 5),
                        loader: about_lib.loadLibrary,
                        builder: () =>
                            about_lib.AboutPage(isContinuousMobile: true),
                      ),
                      _MobileDeferredSection(
                        sectionKey: sectionKeys[6],
                        sectionIndex: 6,
                        number: '07',
                        title: _dividerLabel(labels, 6),
                        loader: contact_lib.loadLibrary,
                        builder: () =>
                            contact_lib.ContactPage(isContinuousMobile: true),
                      ),
                      const SizedBox(height: 16),
                      const MobileFooter(),
                      // Bottom clearance keeps section 07 ("Contact") masthead below
                      // MobileAppBar and keeps footer copy clear of MobilePager.
                      const SizedBox(height: 152),
                    ],
                  ),
                ),
              ),
            ),

            // Layer 2: Sticky MobileAppBar
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: FocusTraversalOrder(
                order: const NumericFocusOrder(0),
                child: Semantics(
                  sortKey: const OrdinalSortKey(0),
                  child: MobileAppBar(
                    onMenuPressed: () {
                      MobileNavSheet.show(
                        context,
                        activeIndex: controller.pageIndex.value,
                        onSelectSection: controller.scrollToMobileSection,
                        onDownloadResume: () => CvService.open(context),
                      );
                    },
                    onLogoPressed: () => controller.scrollToMobileSection(0),
                  ),
                ),
              ),
            ),
          ],
        )),
        // A browser can report a transient zero-sized viewport during resize.
        if (MediaQuery.sizeOf(context).height >= 180 &&
            MediaQuery.sizeOf(context).width >= 240)
          FocusTraversalOrder(
            order: const NumericFocusOrder(2),
            child: Semantics(
              sortKey: const OrdinalSortKey(2),
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.sm,
                    AppSpacing.xs + 2,
                    AppSpacing.sm,
                    AppSpacing.sm + AppSpacing.xs,
                  ),
                  child: Row(children: [
                    const SizedBox(width: 48),
                    const Expanded(child: Center(child: MobilePager())),
                    SizedBox(
                        width: 48,
                        child: ValueListenableBuilder<bool>(
                          valueListenable: controller.showScrollToTop,
                          builder: (context, show, _) {
                            if (!show) return const SizedBox.shrink();
                            return Center(
                                child: ScrollToTopButton(
                              onPressed: () => AppMedia.reduceMotion(context)
                                  ? scrollController.jumpTo(0)
                                  : scrollController.animateTo(
                                      0,
                                      duration: AppMotion.sectionScroll,
                                      curve: AppMotion.easeOutSnappy,
                                    ),
                            ));
                          },
                        )),
                  ]),
                ),
              ),
            ),
          ),
      ]),
    );
  }
}

class _MobileDeferredSection extends StatelessWidget {
  const _MobileDeferredSection({
    required this.sectionKey,
    required this.sectionIndex,
    required this.number,
    required this.title,
    required this.loader,
    required this.builder,
    this.distance = 1,
    this.mountWhenScrolled = false,
  });

  final GlobalKey sectionKey;
  final int sectionIndex;
  final String number;
  final String title;
  final Future<void> Function() loader;
  final Widget Function() builder;
  final int distance;
  final bool mountWhenScrolled;

  @override
  Widget build(BuildContext context) {
    return KeyedSubtree(
      key: sectionKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MobileSectionDivider(number: number, title: title),
          DeferredMount(
            sectionIndex: sectionIndex,
            placeholderHeight: 720,
            distance: distance,
            mountWhenScrolled: mountWhenScrolled,
            mountWhenIdleAfter: AppMotion.idleMount,
            child: RepaintBoundary(
              child: DeferredPage(
                mountPriority: sectionIndex,
                loader: loader,
                builder: builder,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Pre-resolves mobile deferred library prefixes once before widget tests spin
/// up isolated `FakeAsync` zones.
@visibleForTesting
Future<void> warmDeferredMobileLibraries() => Future.wait([
      projects_lib.loadLibrary(),
      experience_lib.loadLibrary(),
      skills_lib.loadLibrary(),
      engineering_lib.loadLibrary(),
      about_lib.loadLibrary(),
      contact_lib.loadLibrary(),
    ]);
