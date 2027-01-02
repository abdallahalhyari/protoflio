import 'package:flutter/material.dart';
import 'package:profile/l10n/app_localizations.dart';

import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_reveal.dart';

/// The whole case study in three lines — result, challenge, what was built
/// — right under the masthead, for readers who decide in seconds whether
/// to go deeper. Links straight to the full outcomes.
class CaseStudyAtAGlance extends StatelessWidget {
  const CaseStudyAtAGlance({
    super.key,
    required this.slug,
    required this.challenge,
    required this.built,
    required this.result,
    required this.outcomesKey,
    this.demoKey,
    this.demoLabel,
    required this.isDesktop,
  });

  final String slug;
  final String challenge;
  final String built;
  final String result;
  final GlobalKey outcomesKey;
  final GlobalKey? demoKey;
  final String? demoLabel;
  final bool isDesktop;

  void _jump(BuildContext context, GlobalKey target) {
    Analytics.event(
        target == demoKey
            ? 'case_study_glance_demo'
            : 'case_study_glance_outcomes',
        params: {'study': slug});
    final controller = Scrollable.maybeOf(context)?.widget.controller;
    if (controller == null) return;
    revealCaseStudySection(
      controller,
      target,
      reduceMotion: AppMedia.reduceMotion(context),
      // Keep the demo just below the pinned bar, clear of the previous section.
      alignment: target == demoKey ? 0.01 : 0.08,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final split = isDesktop && MediaQuery.textScalerOf(context).scale(16) <= 21;
    final actionStyle = TextButton.styleFrom(
      foregroundColor: context.accentText,
      backgroundColor: context.accentText.withValues(alpha: .09),
      minimumSize: const Size(44, 44),
      padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm, vertical: AppSpacing.sm),
      textStyle: const TextStyle(
        fontFamily: AppTypography.bodyFont,
        fontSize: AppTypography.body,
        fontWeight: FontWeight.w600,
      ),
    );
    final impact = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        _Step(label: l10n.studyResult, text: result, primary: true),
        const SizedBox(height: AppSpacing.sm),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.xs,
          children: [
            TextButton.icon(
              key: const Key('case_study_glance_outcomes'),
              onPressed: () => _jump(context, outcomesKey),
              icon: const Icon(Icons.arrow_downward_rounded, size: 17),
              label: Text(l10n.studySeeOutcomes),
              style: actionStyle,
            ),
            if (demoKey case final key?)
              Tooltip(
                  message: l10n.studyShowDemo,
                  child: TextButton.icon(
                    key: const Key('case_study_glance_demo'),
                    onPressed: () => _jump(context, key),
                    icon:
                        const Icon(Icons.play_circle_outline_rounded, size: 18),
                    label: Text(demoLabel ?? l10n.studyShowDemo),
                    style: actionStyle.copyWith(
                      backgroundColor: WidgetStatePropertyAll(
                        context.sequenceLine.withValues(alpha: .10),
                      ),
                      foregroundColor:
                          WidgetStatePropertyAll(context.sequenceLine),
                      side: WidgetStatePropertyAll(
                        BorderSide(
                          color: context.sequenceLine.withValues(alpha: .28),
                        ),
                      ),
                    ),
                  )),
          ],
        ),
      ],
    );
    final contextAndApproach = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        _Step(label: l10n.studyChallenge, text: challenge),
        const SizedBox(height: AppSpacing.md),
        _Step(label: l10n.studyBuilt, text: built),
      ],
    );
    return Semantics(
      container: true,
      label: l10n.studyGlance,
      child: Container(
        key: const Key('case_study_at_a_glance'),
        padding: EdgeInsets.all(split ? AppSpacing.lg : AppSpacing.md),
        decoration: BoxDecoration(
          color: context.cardGlass,
          borderRadius: BorderRadius.circular(AppRadius.container),
          border: Border.all(color: context.glassBorder),
        ),
        child: split
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 46, child: impact),
                  const SizedBox(width: AppSpacing.lg),
                  Expanded(
                    flex: 54,
                    child: Container(
                      padding: const EdgeInsetsDirectional.only(
                          start: AppSpacing.lg),
                      decoration: BoxDecoration(
                        border: BorderDirectional(
                            start: BorderSide(color: context.divider)),
                      ),
                      child: contextAndApproach,
                    ),
                  ),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  impact,
                  Divider(height: AppSpacing.xl, color: context.divider),
                  contextAndApproach,
                ],
              ),
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({
    required this.label,
    required this.text,
    this.primary = false,
  });

  final String label;
  final String text;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Semantics(
          header: true,
          headingLevel: 3,
          child: Text(
            label,
            style: TextStyle(
              fontSize: AppTypography.body,
              fontWeight: FontWeight.w600,
              color: primary ? context.accentText : context.sequenceLine,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          text,
          style: TextStyle(
            fontSize: primary ? AppTypography.title : AppTypography.listTitle,
            fontWeight: primary ? FontWeight.w500 : FontWeight.w400,
            height: primary ? 1.38 : 1.50,
            color: primary ? context.onSurface : context.mutedText,
          ),
        ),
      ],
    );
  }
}
