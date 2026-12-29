import 'package:flutter/material.dart';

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
import 'package:profile/features/shell/presentation/widgets/mobile_progress_rail.dart';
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
  });

  final ScrollController scrollController;
  final List<GlobalKey> sectionKeys;

  static String _dividerLabel(List<String> labels, int index) {
    if (index < 0 || index >= labels.length) return '';
    return labels[index];
  }

  @override
  Widget build(BuildContext context) {
    final controller = HomeController.of(context);
    final labels = TopNav.getLabels(context);
    return Column(children: [
      Expanded(
          child: Stack(
        children: [
          // Layer 1: Continuous scrollable column containing all 7 sections
          ListView(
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
                    onScrollDown: () => controller.scrollToMobileSection(1),
                    onViewWork: () => controller.scrollToMobileSection(1),
                    onContact: () => controller.scrollToMobileSection(6),
                    isContinuousMobile: true,
                  ),
                ),
              ),
              MobileSectionDivider(
                  number: '02', title: _dividerLabel(labels, 1)),
              KeyedSubtree(
                key: sectionKeys[1],
                child: DeferredMount(
                  sectionIndex: 1,
                  placeholderHeight: 720,
                  // Below the fold on phones, so it stays out of the startup
                  // frames (one of the largest tasks right after the first frame)
                  // and builds on the reader's first scroll or once idle.
                  distance: 0,
                  mountWhenScrolled: true,
                  mountWhenIdleAfter: AppMotion.idleMount,
                  child: RepaintBoundary(
                    child: DeferredPage(
                      mountPriority: 1,
                      loader: projects_lib.loadLibrary,
                      builder: () =>
                          projects_lib.ProjectsPage(isContinuousMobile: true),
                    ),
                  ),
                ),
              ),
              MobileSectionDivider(
                  number: '03', title: _dividerLabel(labels, 2)),
              KeyedSubtree(
                key: sectionKeys[2],
                child: DeferredMount(
                  sectionIndex: 2,
                  placeholderHeight: 720,
                  distance: 1,
                  mountWhenIdleAfter: AppMotion.idleMount,
                  child: RepaintBoundary(
                    child: DeferredPage(
                      mountPriority: 2,
                      loader: experience_lib.loadLibrary,
                      builder: () => experience_lib.ExperiencePage(
                          isContinuousMobile: true),
                    ),
                  ),
                ),
              ),
              MobileSectionDivider(
                  number: '04', title: _dividerLabel(labels, 3)),
              KeyedSubtree(
                key: sectionKeys[3],
                child: DeferredMount(
                  sectionIndex: 3,
                  placeholderHeight: 720,
                  distance: 1,
                  mountWhenIdleAfter: AppMotion.idleMount,
                  child: RepaintBoundary(
                    child: DeferredPage(
                      mountPriority: 3,
                      loader: skills_lib.loadLibrary,
                      builder: () =>
                          skills_lib.SkillsPage(isContinuousMobile: true),
                    ),
                  ),
                ),
              ),
              MobileSectionDivider(
                  number: '05', title: _dividerLabel(labels, 4)),
              KeyedSubtree(
                key: sectionKeys[4],
                child: DeferredMount(
                  sectionIndex: 4,
                  placeholderHeight: 720,
                  distance: 1,
                  mountWhenIdleAfter: AppMotion.idleMount,
                  child: RepaintBoundary(
                    child: DeferredPage(
                      mountPriority: 4,
                      loader: engineering_lib.loadLibrary,
                      builder: () => engineering_lib.EngineeringPage(
                          isContinuousMobile: true),
                    ),
                  ),
                ),
              ),
              MobileSectionDivider(
                  number: '06', title: _dividerLabel(labels, 5)),
              KeyedSubtree(
                key: sectionKeys[5],
                child: DeferredMount(
                  sectionIndex: 5,
                  placeholderHeight: 720,
                  distance: 1,
                  mountWhenIdleAfter: AppMotion.idleMount,
                  child: RepaintBoundary(
                    child: DeferredPage(
                      mountPriority: 5,
                      loader: about_lib.loadLibrary,
                      builder: () =>
                          about_lib.AboutPage(isContinuousMobile: true),
                    ),
                  ),
                ),
              ),
              MobileSectionDivider(
                  number: '07', title: _dividerLabel(labels, 6)),
              KeyedSubtree(
                key: sectionKeys[6],
                child: DeferredMount(
                  sectionIndex: 6,
                  placeholderHeight: 720,
                  distance: 1,
                  mountWhenIdleAfter: AppMotion.idleMount,
                  child: RepaintBoundary(
                    child: DeferredPage(
                      mountPriority: 6,
                      loader: contact_lib.loadLibrary,
                      builder: () =>
                          contact_lib.ContactPage(isContinuousMobile: true),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const MobileFooter(),
            ],
          ),

          // Layer 2: Sticky frosted-glass MobileAppBar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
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

          if (MediaQuery.sizeOf(context).width >= AppBreakpoints.mobile &&
              MediaQuery.sizeOf(context).height >= 420)
            const PositionedDirectional(
              top: 60,
              bottom: 0,
              end: AppSpacing.sm + AppSpacing.xs,
              child: Center(child: MobileProgressRail()),
            ),
        ],
      )),
      // A browser can report a transient zero-sized viewport during resize.
      if (MediaQuery.sizeOf(context).height >= 180 &&
          MediaQuery.sizeOf(context).width >= 240)
        SafeArea(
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
    ]);
  }
}
