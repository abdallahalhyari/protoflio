import 'package:flutter/material.dart';

import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';

/// A chapter's heading: a rule across the column, the title under it.
/// Chapters are unnumbered; they're topics, not steps.
class ChapterHeading extends StatelessWidget {
  const ChapterHeading(this.title, {super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      // The rule spans the column even inside a start-aligned Column.
      width: double.infinity,
      padding: const EdgeInsets.only(top: AppSpacing.md),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: context.divider)),
      ),
      child: Semantics(
        header: true,
        child: Text(
          title,
          style: TextStyle(
            fontSize: AppTypography.title,
            fontWeight: FontWeight.w700,
            height: 1.3,
            color: context.onSurface,
          ),
        ),
      ),
    );
  }
}

/// Body prose, wider line-height for long reads.
class Prose extends StatelessWidget {
  const Prose(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return EnglishContent(
      child: Text(
        text,
        style: TextStyle(
          fontSize: AppTypography.body + 1,
          height: 1.65,
          color: scheme.onSurface.withValues(alpha: 0.85),
        ),
      ),
    );
  }
}

/// Vertical bullet list with machined tonal markers.
class BulletList extends StatelessWidget {
  const BulletList({super.key, required this.items});
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return EnglishContent(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: items
            .map((t) => Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.smd),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 20,
                        height: 20,
                        margin: const EdgeInsets.only(top: 2, right: 10),
                        decoration: BoxDecoration(
                          color: context.tonalSurface,
                          borderRadius: BorderRadius.circular(AppRadius.xs),
                        ),
                        alignment: Alignment.center,
                        child: Icon(
                          Icons.chevron_right_rounded,
                          size: 14,
                          color: context.sequenceLine,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          t,
                          style: TextStyle(
                            fontSize: AppTypography.body,
                            height: 1.55,
                            color: scheme.onSurface.withValues(alpha: 0.85),
                          ),
                        ),
                      ),
                    ],
                  ),
                ))
            .toList(),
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
