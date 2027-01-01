part of 'case_study_scaffold.dart';

/// Encapsulates the GlobalKeys for standard case study chapters.
class CaseStudyChapterKeys {
  final GlobalKey problemKey = GlobalKey();
  final GlobalKey roleKey = GlobalKey();
  final GlobalKey archKey = GlobalKey();
  final GlobalKey demoKey = GlobalKey();
  final GlobalKey outcomesKey = GlobalKey();
  final GlobalKey lessonsKey = GlobalKey();

  List<CaseStudyChapter> buildStandardChapters(AppLocalizations l10n) => [
        CaseStudyChapter(
          id: 'problem',
          label: l10n.studyDockProblem,
          shortLabel: l10n.studyDockProblemShort,
          key: problemKey,
        ),
        CaseStudyChapter(
          id: 'role',
          label: l10n.studyDockRole,
          shortLabel: l10n.studyDockRole,
          key: roleKey,
        ),
        CaseStudyChapter(
          id: 'architecture',
          label: l10n.studyDockArch,
          shortLabel: l10n.studyDockArch,
          key: archKey,
        ),
        CaseStudyChapter(
          id: 'outcomes',
          label: l10n.studyDockOutcomes,
          shortLabel: l10n.studyDockOutcomesShort,
          key: outcomesKey,
        ),
        CaseStudyChapter(
          id: 'lessons',
          label: l10n.studyDockLessons,
          shortLabel: l10n.studyDockLessons,
          key: lessonsKey,
        ),
      ];
}

class _CaseStudySliverAppBar extends StatelessWidget {
  const _CaseStudySliverAppBar({
    required this.slug,
    required this.appBarTitle,
    required this.shareTitle,
    required this.isDesktop,
    required this.onBack,
    required this.onOpenPalette,
  });

  final String slug;
  final String appBarTitle;
  final String shareTitle;
  final bool isDesktop;
  final VoidCallback onBack;
  final VoidCallback onOpenPalette;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    return SliverAppBar(
      pinned: true,
      backgroundColor: context.glassSurface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      flexibleSpace: const ConditionalBlur(
        sigma: 16,
        child: SizedBox.expand(),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Divider(height: 1, thickness: 1, color: context.divider),
      ),
      leadingWidth: isDesktop ? 72 : 56,
      leading: Padding(
        padding: EdgeInsetsDirectional.only(start: isDesktop ? 16 : 4),
        child: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          tooltip: l10n.studyBackToPortfolio,
          onPressed: onBack,
        ),
      ),
      title: Text(
        appBarTitle,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: AppTypography.body,
          fontWeight: FontWeight.w700,
          color: scheme.onSurface.withValues(alpha: 0.85),
        ),
      ),
      actions: [
        CaseStudySwitcher(currentSlug: slug),
        if (MediaQuery.sizeOf(context).width >= 420) const AppBarThemeToggle(),
        IconButton(
          key: const Key('case_study_palette_btn'),
          icon: const Icon(Icons.search_rounded),
          tooltip: l10n.commandPaletteTitle,
          onPressed: onOpenPalette,
        ),
        CaseStudyToolbarShareButton(slug: slug, title: shareTitle),
        SizedBox(width: isDesktop ? 24 : AppSpacing.sm),
      ],
    );
  }
}
