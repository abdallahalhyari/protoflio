import 'package:flutter/material.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_reading_companion.dart';

class CompanionDockDivider extends StatelessWidget {
  const CompanionDockDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 18,
      color: context.glassBorderStrong,
    );
  }
}

ButtonStyle _dockStyle(BuildContext context,
    {bool selected = false, bool compact = false}) {
  final accent = context.accentText;
  return TextButton.styleFrom(
    animationDuration:
        AppMedia.reduceMotion(context) ? Duration.zero : AppMotion.snap,
    minimumSize: const Size(44, 44),
    padding: EdgeInsets.symmetric(horizontal: compact ? 5 : 10, vertical: 6),
    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.control - 2),
    ),
    textStyle: const TextStyle(
        fontSize: AppTypography.caption, fontWeight: FontWeight.w600),
    foregroundColor: selected ? accent : context.onSurface,
    backgroundColor:
        selected ? accent.withValues(alpha: .14) : Colors.transparent,
  ).copyWith(
    side: WidgetStateProperty.resolveWith((states) => BorderSide(
          color: states.contains(WidgetState.focused)
              ? accent
              : selected
                  ? accent.withValues(alpha: .42)
                  : Colors.transparent,
        )),
  );
}

class CompanionChapterPill extends StatelessWidget {
  const CompanionChapterPill({
    super.key,
    required this.chapter,
    required this.isActive,
    required this.isCompact,
    required this.onTap,
  });

  final CaseStudyChapter chapter;
  final bool isActive;
  final bool isCompact;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Semantics(
      selected: isActive,
      child: Tooltip(
        message: loc.studyJumpTo(chapter.label),
        excludeFromSemantics: true,
        waitDuration: AppMotion.tooltipWait,
        child: TextButton(
          key: Key('case_study_chapter_${chapter.id}'),
          style: _dockStyle(context, selected: isActive, compact: isCompact),
          onPressed: onTap,
          child: Text(isCompact ? chapter.shortLabel : chapter.label,
              semanticsLabel: loc.studyChapter(chapter.label)),
        ),
      ),
    );
  }
}

class CompanionBackToTopPill extends StatelessWidget {
  const CompanionBackToTopPill({
    super.key,
    required this.onTap,
    required this.isCompact,
  });

  final VoidCallback onTap;
  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Tooltip(
      message: loc.studyBackToTop,
      waitDuration: AppMotion.tooltipWait,
      child: TextButton(
        key: const Key('case_study_back_to_top'),
        onPressed: onTap,
        style: _dockStyle(context),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.arrow_upward_rounded, size: 18),
            if (!isCompact) ...[
              const SizedBox(width: AppSpacing.xs),
              Text(loc.studyTop),
            ],
          ],
        ),
      ),
    );
  }
}
