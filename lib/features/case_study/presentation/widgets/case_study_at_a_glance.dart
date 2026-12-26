import 'package:flutter/material.dart';
import 'package:profile/l10n/app_localizations.dart';

import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_reveal.dart';
import 'package:profile/shared/widgets/specular_spotlight.dart';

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
    required this.isDesktop,
  });

  final String slug;
  final String challenge;
  final String built;
  final String result;
  final GlobalKey outcomesKey;
  final bool isDesktop;

  void _seeOutcomes(BuildContext context) {
    Analytics.event('case_study_glance_outcomes', params: {'study': slug});
    final controller = Scrollable.maybeOf(context)?.widget.controller;
    if (controller == null) return;
    revealCaseStudySection(
      controller,
      outcomesKey,
      reduceMotion: AppMedia.reduceMotion(context),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final steps = [
      _Step(index: '01', label: l10n.studyResult, text: result),
      _Step(index: '02', label: l10n.studyChallenge, text: challenge),
      _Step(index: '03', label: l10n.studyBuilt, text: built),
    ];

    return Semantics(
      container: true,
      label: l10n.studyGlance,
      child: SpecularSpotlight(
        borderRadius: AppRadius.card,
        child: Container(
          key: const Key('case_study_at_a_glance'),
          padding: EdgeInsets.all(isDesktop ? AppSpacing.lg : AppSpacing.md),
          decoration: BoxDecoration(
            color: context.cardGlass,
            gradient: context.isDarkMode
                ? const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [AppColors.darkCardHover, AppColors.darkCard],
                    stops: [0.0, 0.5],
                  )
                : null,
            borderRadius: BorderRadius.circular(AppRadius.card),
            border: Border.all(color: context.glassBorder),
            boxShadow: context.isDarkMode
                ? AppElevation.floating(true)
                : AppElevation.subtle(false),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (isDesktop)
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (int i = 0; i < steps.length; i++) ...[
                        if (i > 0)
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.md),
                            child: Container(width: 1, color: context.divider),
                          ),
                        Expanded(child: steps[i]),
                      ],
                    ],
                  ),
                )
              else
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (int i = 0; i < steps.length; i++) ...[
                      if (i > 0) const SizedBox(height: AppSpacing.md),
                      steps[i],
                    ],
                  ],
                ),
              const SizedBox(height: AppSpacing.md),
              Divider(height: 1, color: context.divider),
              const SizedBox(height: AppSpacing.xs),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton.icon(
                  key: const Key('case_study_glance_outcomes'),
                  onPressed: () => _seeOutcomes(context),
                  icon: const Icon(Icons.arrow_downward_rounded, size: 16),
                  label: Text(l10n.studySeeOutcomes),
                  style: TextButton.styleFrom(
                    foregroundColor: context.adaptiveAccentText(scheme.primary),
                    minimumSize: const Size(44, 44),
                    textStyle: const TextStyle(
                      fontSize: AppTypography.body,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({
    required this.index,
    required this.label,
    required this.text,
  });

  final String index;
  final String label;
  final String text;

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              index,
              style: TextStyle(
                fontFamily: AppTypography.monoFont,
                fontSize: AppTypography.label,
                fontWeight: FontWeight.w700,
                color: context.accentText,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                label,
                style: TextStyle(
                  fontFamily: AppTypography.headingFamily(rtl: rtl),
                  fontSize: rtl ? AppTypography.lead + 1 : 22,
                  fontWeight: rtl ? FontWeight.w600 : FontWeight.w400,
                  letterSpacing: 0,
                  height: 1.18,
                  color: context.onSurface,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          text,
          style: TextStyle(
            fontSize: AppTypography.listTitle,
            height: 1.55,
            color: context.onSurface.withValues(alpha: 0.86),
          ),
        ),
      ],
    );
  }
}
