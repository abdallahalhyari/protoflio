import 'package:flutter/material.dart';

import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/widgets/detail_disclosure.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_prose.dart';

/// One facet of a `TechnicalChapter`: the layer it sits in, what was done
/// there and how.
class TechStep {
  const TechStep({
    required this.layer,
    required this.title,
    required this.body,
  });
  final String layer;
  final String title;
  final String body;
}

/// Preserve an open topic when the lazy article scrolls it off screen.
class TechnicalChapter extends StatefulWidget {
  const TechnicalChapter({
    super.key,
    required this.title,
    required this.steps,
  });

  final String title;
  final List<TechStep> steps;

  @override
  State<TechnicalChapter> createState() => _TechnicalChapterState();
}

class _TechnicalChapterState extends State<TechnicalChapter>
    with AutomaticKeepAliveClientMixin {
  bool _expanded = false;

  @override
  bool get wantKeepAlive => _expanded;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return EnglishContent(
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: context.cardGlass,
          border: Border.all(color: context.glassBorder),
          borderRadius: BorderRadius.circular(AppRadius.card),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md, vertical: AppSpacing.sm),
          child: DetailDisclosure(
            primary: true,
            label: widget.title,
            subtitle: widget.steps.map((step) => step.layer).join('  ·  '),
            onExpandedChanged: (expanded) {
              _expanded = expanded;
              updateKeepAlive();
            },
            children: [
              for (final step in widget.steps) TechStepEntry(step: step),
            ],
          ),
        ),
      ),
    );
  }
}

class TechStepEntry extends StatelessWidget {
  const TechStepEntry({
    super.key,
    required this.step,
  });

  final TechStep step;

  /// Room for the layer as a column of its own.
  static const double _sideLabelMinWidth = 540;
  static const double _labelColumn = 132;

  @override
  Widget build(BuildContext context) {
    final layer = Text(
      step.layer,
      style: TextStyle(
        fontSize: AppTypography.caption,
        fontWeight: FontWeight.w600,
        height: 1.5,
        color: context.sequenceLine,
      ),
    );
    final detail = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          step.title,
          style: TextStyle(
            fontSize: AppTypography.lead,
            fontWeight: FontWeight.w700,
            height: 1.35,
            color: context.onSurface,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          step.body,
          style: TextStyle(
            fontSize: AppTypography.listTitle,
            height: 1.58,
            color: context.onSurface.withValues(alpha: 0.88),
          ),
        ),
      ],
    );

    return Container(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: context.divider)),
      ),
      child: LayoutBuilder(
        builder: (context, c) => c.maxWidth >= _sideLabelMinWidth &&
                MediaQuery.textScalerOf(context).scale(16) <= 20
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: _labelColumn, child: layer),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(child: detail),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  layer,
                  const SizedBox(height: AppSpacing.xs + 2),
                  detail,
                ],
              ),
      ),
    );
  }
}
