import 'package:flutter/material.dart';
import 'package:profile/features/contact/presentation/pages/contact_page.dart'
    deferred as contact_lib;
import 'package:profile/features/engineering/presentation/pages/engineering_page.dart'
    deferred as engineering_lib;
import 'package:profile/features/experience/presentation/pages/experience_page.dart'
    deferred as experience_lib;
import 'package:profile/features/intro/presentation/pages/intro_page.dart';
import 'package:profile/features/projects/presentation/pages/projects_page.dart'
    deferred as projects_lib;
import 'package:profile/features/shell/presentation/widgets/deferred_page.dart';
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

/// Builds the desktop `PageView` child for section [index], wrapping secondary
/// sections in [DeferredPage] for split chunk loading.
Widget buildDesktopPortfolioPage({
  required int index,
  required int activePage,
  required PageController controller,
  required VoidCallback onNext,
  required void Function(int page) onGoTo,
}) {
  switch (index) {
    case 0:
      return IntroPage(
        onScrollDown: onNext,
        onViewWork: () => onGoTo(1),
        onContact: () => onGoTo(5),
      );
    case 1:
      return DeferredPage(
        mountPriority: (index - activePage).abs(),
        loader: projects_lib.loadLibrary,
        builder: () => projects_lib.ProjectsPage(),
      );
    case 2:
      return DeferredPage(
        mountPriority: (index - activePage).abs(),
        loader: experience_lib.loadLibrary,
        builder: () => experience_lib.ExperiencePage(
          controller: controller,
          pageIndex: 2,
        ),
      );
    case 3:
      return DeferredPage(
        mountPriority: (index - activePage).abs(),
        loader: skills_lib.loadLibrary,
        builder: () => skills_lib.SkillsPage(),
      );
    case 4:
      return DeferredPage(
        mountPriority: (index - activePage).abs(),
        loader: engineering_lib.loadLibrary,
        builder: () => engineering_lib.EngineeringPage(),
      );
    case 5:
      return DeferredPage(
        mountPriority: (index - activePage).abs(),
        loader: contact_lib.loadLibrary,
        builder: () => contact_lib.ContactPage(),
      );
    default:
      return const SizedBox.shrink();
  }
}
