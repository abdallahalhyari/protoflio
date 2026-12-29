import 'package:flutter/material.dart';

import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_layout.dart';

/// Short chapters have a margin heading on larger screens. Diagrams and
/// interactive examples keep the full reading width.
class StudySection extends StatelessWidget {
  const StudySection({super.key, required this.title, required this.child});
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final split = CaseStudyLayout.splitSections(context);
    final heading = ChapterHeading(title);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _ChapterRule(),
        if (split)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 25, child: heading),
              const SizedBox(width: AppSpacing.lg),
              Expanded(flex: 75, child: child),
            ],
          )
        else ...[
          heading,
          const SizedBox(height: AppSpacing.md),
          child,
        ],
      ],
    );
  }
}

class _ChapterRule extends StatelessWidget {
  const _ChapterRule();

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.lg),
        child: ColoredBox(
          color: context.divider,
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: Container(height: 2, width: 36, color: context.accentText),
          ),
        ),
      );
}

class ChapterHeading extends StatelessWidget {
  const ChapterHeading(this.title, {super.key, this.withRule = false});
  final String title;
  final bool withRule;

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final heading = Semantics(
      header: true,
      child: Text(
        title,
        style: TextStyle(
          fontFamily: AppTypography.headingFamily(rtl: rtl),
          fontSize: rtl ? AppTypography.title + 2 : AppTypography.projectTitle,
          fontWeight: rtl ? FontWeight.w600 : FontWeight.w400,
          letterSpacing: 0,
          height: rtl ? 1.25 : 1.12,
          color: context.onSurface,
        ),
      ),
    );
    if (!withRule) return heading;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [const _ChapterRule(), heading],
    );
  }
}

/// Body prose, wider line-height for long reads.
class Prose extends StatelessWidget {
  const Prose(this.text,
      {super.key, this.emphasis = false, this.localized = false});
  final bool emphasis;
  final bool localized;

  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final paragraph = Align(
      alignment: AlignmentDirectional.centerStart,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 760),
        child: Text(
          text,
          style: TextStyle(
            fontSize: emphasis ? AppTypography.title : AppTypography.lead,
            height: emphasis ? 1.5 : 1.65,
            color: scheme.onSurface.withValues(alpha: 0.9),
          ),
        ),
      ),
    );
    return localized ? paragraph : EnglishContent(child: paragraph);
  }
}

/// Vertical bullet list with bare editorial markers.
class BulletList extends StatelessWidget {
  const BulletList({super.key, required this.items});
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return EnglishContent(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final (i, t) in items.indexed) ...[
            if (i > 0) const SizedBox(height: AppSpacing.smd),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 12,
                  height: 1.5,
                  margin: const EdgeInsets.only(top: 10, right: 12),
                  color: context.accentText.withValues(alpha: 0.78),
                ),
                Expanded(
                  child: Text(
                    t,
                    style: TextStyle(
                      fontSize: AppTypography.lead,
                      height: 1.58,
                      color: scheme.onSurface.withValues(alpha: 0.9),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// One quiet line telling Czech and Arabic readers that the technical
/// chapters that follow are in English (only the reading frame and the
/// summaries are translated). Renders nothing when [text] is empty, which
/// is the English locale's value.
class CaseStudyLanguageNote extends StatelessWidget {
  const CaseStudyLanguageNote(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    if (text.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.md),
      child: Row(
        children: [
          Icon(Icons.translate_rounded, size: 16, color: context.mutedText),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: AppTypography.body,
                fontStyle: FontStyle.italic,
                color: context.mutedText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The case studies' technical body is English, while the page follows the
/// reader's direction (Arabic lays the frame and summaries out right to
/// left). English blocks stay left to right so their sentences, punctuation
/// and alignment read correctly.
class EnglishContent extends StatelessWidget {
  const EnglishContent({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) =>
      Directionality(textDirection: TextDirection.ltr, child: child);
}
