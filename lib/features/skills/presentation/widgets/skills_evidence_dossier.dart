import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_proof_links.dart';
import 'package:profile/features/skills/domain/entities/skill.dart';
import 'package:profile/features/skills/presentation/utils/skill_category_labels.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/utils/bidi.dart';
import 'package:profile/shared/widgets/editorial_chip.dart';
import 'package:profile/shared/widgets/specular_spotlight.dart';
import 'package:profile/shared/widgets/tactile_step_button.dart';

/// Evidence dossier plate displaying the currently selected skill's proof
/// summary, case-study links, description, and technology tags.
class SkillsEvidenceDossier extends StatelessWidget {
  const SkillsEvidenceDossier({
    super.key,
    required this.skill,
    required this.index,
    required this.total,
    required this.isDesktop,
    this.instantSwitch = false,
    this.onPrevious,
    this.onNext,
  });

  final Skill skill;
  final int index;
  final int total;
  final bool isDesktop;
  final bool instantSwitch;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = context.isDarkMode;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final reduce = AppMedia.reduceMotion(context);
    final counter = ltrAlways(
      context,
      '${(index + 1).toString().padLeft(2, '0')} / '
      '${total.toString().padLeft(2, '0')}',
    );

    return SpecularSpotlight(
      child: Container(
        key: const Key('skill_evidence_dossier'),
        padding: EdgeInsets.all(isDesktop ? AppSpacing.lg : AppSpacing.md),
        decoration: BoxDecoration(
          color: context.cardGlass,
          gradient: isDark
              ? const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [AppColors.darkCardHover, AppColors.darkCard],
                  stops: [0.0, 0.5],
                )
              : null,
          borderRadius: BorderRadius.circular(AppRadius.container),
          border: Border.all(color: context.glassBorder),
          boxShadow:
              isDark ? AppElevation.floating(true) : AppElevation.subtle(false),
        ),
        child: AnimatedSwitcher(
          duration: instantSwitch
              ? Duration.zero
              : (reduce ? AppMotion.reducedFade : AppMotion.snap),
          switchInCurve: AppMotion.easeOutSnappy,
          switchOutCurve: AppMotion.easeOutSnappy,
          child: Column(
            key: ValueKey(skill.name),
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: double.infinity,
                child: Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: context.accentText
                                .withValues(alpha: isDark ? 0.14 : 0.10),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: context.accentText
                                  .withValues(alpha: isDark ? 0.40 : 0.30),
                            ),
                          ),
                          alignment: Alignment.center,
                          child: Icon(
                            skill.icon,
                            size: 20,
                            color: context.accentText,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.smd),
                        Flexible(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: context.sequenceLine
                                  .withValues(alpha: isDark ? 0.12 : 0.08),
                              borderRadius:
                                  BorderRadius.circular(AppRadius.control - 2),
                              border: Border.all(
                                color: context.sequenceLine
                                    .withValues(alpha: isDark ? 0.28 : 0.20),
                              ),
                            ),
                            child: Text(
                              skillCategoryLabel(l10n, skill.category),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontFamily: AppTypography.monoFont,
                                fontSize: AppTypography.label,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.4,
                                color: context.sequenceLine,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Wrap(
                      spacing: AppSpacing.xs + 2,
                      runSpacing: AppSpacing.xs,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsetsDirectional.only(end: 2),
                          child: Text(
                            counter,
                            style: TextStyle(
                              fontFamily: AppTypography.monoFont,
                              fontSize: AppTypography.label,
                              fontWeight: FontWeight.w600,
                              color: context.mutedText,
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                            ),
                          ),
                        ),
                        if (onPrevious != null && onNext != null) ...[
                          TactileStepButton(
                            tooltip: l10n.previousSection,
                            icon: Icons.arrow_back_rounded,
                            onPressed: onPrevious,
                          ),
                          TactileStepButton(
                            tooltip: l10n.nextSection,
                            icon: Icons.arrow_forward_rounded,
                            onPressed: onNext,
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Semantics(
                header: true,
                child: Text(
                  skill.name,
                  textDirection: textDirectionFor(context, skill.name),
                  textAlign: rtlAlignedStart(context, skill.name),
                  style: TextStyle(
                    fontFamily: AppTypography.headingFamily(rtl: rtl),
                    fontSize: rtl
                        ? AppTypography.heading
                        : (isDesktop
                            ? AppTypography.heading + 4
                            : AppTypography.title + 6),
                    fontWeight: rtl ? FontWeight.w600 : FontWeight.w400,
                    letterSpacing: 0,
                    height: 1.15,
                    color: context.onSurface,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.smd),
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.darkSurface.withValues(alpha: 0.72)
                      : AppColors.paper.withValues(alpha: 0.85),
                  borderRadius: BorderRadius.circular(AppRadius.control),
                  border: Border.all(color: context.divider),
                ),
                child: IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        width: 2.5,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(AppRadius.xxs),
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              context.sequenceLine,
                              context.sequenceLine.withValues(alpha: 0.25),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm + 2),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              l10n.skillProvenInLabel,
                              style: TextStyle(
                                fontFamily: AppTypography.monoFont,
                                fontSize: AppTypography.label,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.6,
                                color: context.sequenceLine,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              skill.provenIn,
                              textDirection:
                                  textDirectionFor(context, skill.provenIn),
                              textAlign:
                                  rtlAlignedStart(context, skill.provenIn),
                              style: TextStyle(
                                color: context.onSurface,
                                fontSize: AppTypography.body,
                                fontWeight: FontWeight.w600,
                                height: 1.48,
                              ),
                            ),
                            if (resolveCaseStudyProofs(skill.provenIn)
                                .isNotEmpty) ...[
                              const SizedBox(height: AppSpacing.sm),
                              CaseStudyProofLinks(
                                source: skill.provenIn,
                                origin: 'skills_dossier',
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                skill.description,
                textDirection: textDirectionFor(context, skill.description),
                textAlign: rtlAlignedStart(context, skill.description),
                style: TextStyle(
                  fontSize: AppTypography.lead,
                  height: 1.62,
                  color: context.onSurface.withValues(
                    alpha: isDark ? 0.90 : 0.86,
                  ),
                ),
              ),
              if (skill.tags.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.md),
                Divider(height: 1, color: context.divider),
                const SizedBox(height: AppSpacing.md),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final tag in skill.tags)
                      EditorialChip(
                        label: tag,
                        tone: ChipTone.neutral,
                        variant: ChipVariant.outline,
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
