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
      headingLevel: 2,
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
  const Prose(this.text, {super.key, this.emphasis = false});
  final bool emphasis;

  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Align(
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
  }
}

/// Vertical bullet list with bare editorial markers.
class BulletList extends StatelessWidget {
  const BulletList({super.key, required this.items});
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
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
                margin: const EdgeInsetsDirectional.only(top: 10, end: 12),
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
    );
  }
}

/// Marks left-to-right node diagrams so arrow and identifier flows remain
/// spatially ordered inside RTL layouts.
class EnglishContent extends StatelessWidget {
  const EnglishContent({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) =>
      Directionality(textDirection: TextDirection.ltr, child: child);
}
