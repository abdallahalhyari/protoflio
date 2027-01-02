import 'package:flutter/material.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/contact/presentation/pages/contact_page.dart'
    deferred as contact_lib;
import 'package:profile/features/engineering/presentation/pages/engineering_page.dart'
    deferred as engineering_lib;
import 'package:profile/features/experience/presentation/pages/experience_page.dart'
    deferred as experience_lib;
import 'package:profile/features/intro/presentation/pages/intro_page.dart';
import 'package:profile/features/projects/presentation/pages/projects_page.dart'
    deferred as projects_lib;
import 'package:profile/features/shell/presentation/widgets/deferred_mount.dart';
import 'package:profile/features/shell/presentation/widgets/deferred_page.dart';
import 'package:profile/features/shell/presentation/widgets/mobile_footer.dart';
import 'package:profile/features/skills/presentation/pages/skills_page.dart'
    deferred as skills_lib;

/// Idle-prefetches deferred desktop portfolio section chunks ordered by
/// proximity to [currentPage].
Future<void> prefetchPortfolioSections({
  required int currentPage,
  required bool Function() isMounted,
}) async {
  final loaders = <(int, Future<void> Function())>[
    (1, projects_lib.loadLibrary),
    (2, experience_lib.loadLibrary),
    (3, skills_lib.loadLibrary),
    (4, engineering_lib.loadLibrary),
    (5, contact_lib.loadLibrary),
  ]..sort((a, b) =>
      (a.$1 - currentPage).abs().compareTo((b.$1 - currentPage).abs()));
  for (final entry in loaders) {
    if (!isMounted()) return;
    try {
      await DeferredPage.prefetch(entry.$2);
    } catch (_) {}
  }
}

/// Pre-resolves desktop deferred library prefixes once in the root Zone before
/// widget tests create per-test `FakeAsync` zones (avoids Dart VM `_issueLoad`
/// binding to an already-exited test zone).
@visibleForTesting
Future<void> warmDeferredDesktopLibraries() => Future.wait([
      projects_lib.loadLibrary(),
      experience_lib.loadLibrary(),
      skills_lib.loadLibrary(),
      engineering_lib.loadLibrary(),
      contact_lib.loadLibrary(),
    ]);

/// Builds the desktop section [index], gating secondary
/// sections behind [DeferredMount] + [DeferredPage] so cold `#home` startup
/// avoids mounting off-screen heavy trees and downloading Work artwork eagerly.
Widget buildDesktopPortfolioPage({
  required int index,
  required int activePage,
  required VoidCallback onNext,
  required void Function(int page) onGoTo,
}) {
  Widget deferredSection(
    Future<void> Function() loader,
    Widget Function() builder,
  ) =>
      DeferredMount(
        sectionIndex: index,
        placeholderHeight: 720,
        distance: 1,
        mountWhenScrolled: true,
        mountWhenIdleAfter: AppMotion.idleDesktopMount,
        child: DeferredPage(
          mountPriority: (index - activePage).abs(),
          loader: loader,
          builder: builder,
        ),
      );

  switch (index) {
    case 0:
      return IntroPage(
        onScrollDown: onNext,
        onViewWork: () => onGoTo(1),
        onContact: () => onGoTo(5),
      );
    case 1:
      return deferredSection(
        projects_lib.loadLibrary,
        () => projects_lib.ProjectsPage(),
      );
    case 2:
      return deferredSection(
        experience_lib.loadLibrary,
        () => experience_lib.ExperiencePage(),
      );
    case 3:
      return deferredSection(
        skills_lib.loadLibrary,
        () => skills_lib.SkillsPage(),
      );
    case 4:
      return deferredSection(
        engineering_lib.loadLibrary,
        () => engineering_lib.EngineeringPage(),
      );
    case 5:
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          deferredSection(
            contact_lib.loadLibrary,
            () => contact_lib.ContactPage(),
          ),
          const Padding(
            padding: EdgeInsets.only(bottom: AppSpacing.xl),
            child: MobileFooter(),
          ),
        ],
      );
    default:
      return const SizedBox.shrink();
  }
}
