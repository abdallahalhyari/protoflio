import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show HardwareKeyboard;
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

ButtonStyle _dockStyle(BuildContext context, {bool selected = false}) {
  final accent = context.accentText;
  return TextButton.styleFrom(
    animationDuration:
        AppMedia.reduceMotion(context) ? Duration.zero : AppMotion.snap,
    minimumSize: const Size(48, 48),
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    tapTargetSize: MaterialTapTargetSize.padded,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.control - 2),
    ),
    textStyle: const TextStyle(
        fontSize: AppTypography.caption, fontWeight: FontWeight.w600),
    foregroundColor: selected ? accent : context.onSurface,
    backgroundColor:
        selected ? accent.withValues(alpha: .14) : Colors.transparent,
  ).copyWith(
    overlayColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.hovered)) {
        return accent.withValues(alpha: 0.08);
      }
      if (states.contains(WidgetState.focused)) {
        return Colors.transparent;
      }
      return null;
    }),
    side: WidgetStateProperty.resolveWith((states) => BorderSide(
          color: states.contains(WidgetState.focused)
              ? accent
              : selected
                  ? accent.withValues(alpha: .42)
                  : Colors.transparent,
        )),
  );
}

class CompanionChapterMenu extends StatelessWidget {
  const CompanionChapterMenu({
    super.key,
    required this.chapters,
    required this.activeChapterId,
    required this.onChapterTap,
  });

  final List<CaseStudyChapter> chapters;
  final String? activeChapterId;
  final ValueChanged<CaseStudyChapter> onChapterTap;

  @override
  Widget build(BuildContext context) {
    if (chapters.isEmpty) return const SizedBox.shrink();
    final current = chapters.firstWhere(
        (chapter) => chapter.id == activeChapterId,
        orElse: () => chapters.first);
    final loc = AppLocalizations.of(context)!;
    return LayoutBuilder(builder: (context, bounds) {
      return PopupMenuButton<CaseStudyChapter>(
        constraints: BoxConstraints.tightFor(width: bounds.maxWidth),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.control),
          side: BorderSide(color: context.glassBorderStrong),
        ),
        key: const Key('case_study_chapter_menu'),
        tooltip: loc.studyChooseChapter,
        initialValue: current,
        requestFocus: true,
        popUpAnimationStyle:
            AppMedia.reduceMotion(context) ? AnimationStyle.noAnimation : null,
        color: context.modalSurface,
        onSelected: onChapterTap,
        itemBuilder: (context) => [
          for (final chapter in chapters)
            PopupMenuItem(
              key: Key('case_study_chapter_${chapter.id}'),
              value: chapter,
              child: Semantics(
                selected: chapter.id == current.id,
                child: Row(children: [
                  Expanded(child: Text(chapter.label)),
                  if (chapter.id == current.id) ...[
                    const SizedBox(width: AppSpacing.sm),
                    Icon(Icons.check_rounded,
                        color: context.accentText, size: 18),
                  ],
                ]),
              ),
            ),
        ],
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
            child: Row(children: [
              Icon(Icons.format_list_bulleted_rounded,
                  color: context.accentText, size: 20),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                  child: Text(current.shortLabel,
                      semanticsLabel: loc.studyChapter(current.label),
                      style: TextStyle(
                          color: context.onSurface,
                          fontWeight: FontWeight.w600))),
              Icon(Icons.expand_less_rounded,
                  color: context.mutedText, size: 20),
            ]),
          ),
        ),
      );
    });
  }
}

class CompanionChapterPill extends StatelessWidget {
  const CompanionChapterPill({
    super.key,
    required this.chapter,
    required this.isActive,
    required this.onTap,
  });

  final CaseStudyChapter chapter;
  final bool isActive;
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
          style: _dockStyle(context, selected: isActive),
          onPressed: () {
            if (HardwareKeyboard.instance.logicalKeysPressed.isEmpty) {
              FocusManager.instance.primaryFocus?.unfocus();
            }
            onTap();
          },
          child: Text(chapter.label,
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
      excludeFromSemantics: true,
      waitDuration: AppMotion.tooltipWait,
      child: TextButton(
        key: const Key('case_study_back_to_top'),
        onPressed: () {
          if (HardwareKeyboard.instance.logicalKeysPressed.isEmpty) {
            FocusManager.instance.primaryFocus?.unfocus();
          }
          onTap();
        },
        style: _dockStyle(context),
        child: Semantics(
          label: loc.studyBackToTop,
          child: ExcludeSemantics(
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
        ),
      ),
    );
  }
}
