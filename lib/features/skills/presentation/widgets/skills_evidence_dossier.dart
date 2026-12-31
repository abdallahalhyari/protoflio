import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_proof_links.dart';
import 'package:profile/features/projects/presentation/widgets/work_tech_spec_strip.dart';
import 'package:profile/features/skills/domain/entities/skill.dart';
import 'package:profile/features/skills/presentation/utils/skill_category_labels.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/utils/bidi.dart';
import 'package:profile/shared/widgets/detail_disclosure.dart';
import 'package:profile/shared/widgets/editorial_chip.dart';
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
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final reduce = AppMedia.reduceMotion(context);
    final title = skillDisplayName(l10n, skill.name);
    final brief = skillBrief(l10n, skill.name);
    final counter = ltrAlways(
      context,
      '${(index + 1).toString().padLeft(2, '0')} / '
      '${total.toString().padLeft(2, '0')}',
    );

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.container),
      child: Container(
        key: const Key('skill_evidence_dossier'),
        padding: EdgeInsets.all(isDesktop ? AppSpacing.lg : AppSpacing.md),
        decoration: context.elevatedStockDecoration(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.xs,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      skillCategoryLabel(l10n, skill.category),
                      style: TextStyle(
                        color: context.accentText,
                        fontSize: AppTypography.label,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(counter,
                        style: TextStyle(
                          color: context.sequenceLine,
                          fontFamily: AppTypography.monoFont,
                          fontSize: AppTypography.caption,
                          fontWeight: FontWeight.w600,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        )),
                  ],
                ),
                if (onPrevious != null && onNext != null)
                  Wrap(spacing: AppSpacing.sm, children: [
                    TactileStepButton(
                        tooltip: l10n.skillPrevious,
                        icon: Icons.arrow_back_rounded,
                        onPressed: onPrevious),
                    TactileStepButton(
                        tooltip: l10n.skillNext,
                        icon: Icons.arrow_forward_rounded,
                        onPressed: onNext),
                  ]),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            AnimatedSwitcher(
              duration:
                  instantSwitch || reduce ? Duration.zero : AppMotion.snap,
              layoutBuilder: (current, previous) => Stack(
                children: [
                  for (final old in previous)
                    ExcludeSemantics(
                        child: ExcludeFocus(child: IgnorePointer(child: old))),
                  if (current != null) current,
                ],
              ),
              child: Column(
                key: ValueKey(skill.name),
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Semantics(
                    header: true,
                    liveRegion: true,
                    child: Text(
                      title,
                      textDirection: textDirectionFor(context, title),
                      textAlign: rtlAlignedStart(context, title),
                      style: TextStyle(
                        fontFamily: AppTypography.headingFamily(rtl: rtl),
                        fontSize: rtl
                            ? AppTypography.heading
                            : isDesktop
                                ? AppTypography.display
                                : AppTypography.projectTitle,
                        color: context.onSurface,
                        height: 1.16,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.smd),
                  Text(brief ?? skill.description,
                      style: TextStyle(
                          color: context.onSurface,
                          fontSize: AppTypography.lead,
                          height: 1.55)),
                  if (skill.tags.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.smd),
                    WorkTechSpecStrip(tags: skill.tags, maxItems: 5),
                  ],
                  if (resolveCaseStudyProofs(skill.provenIn).isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.md),
                    CaseStudyProofLinks(
                        source: skill.provenIn, origin: 'skills_dossier'),
                  ],
                  if (brief != null || skill.tags.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.md),
                    Divider(height: 1, color: context.divider),
                    DetailDisclosure(
                      label: l10n.skillsTools,
                      initiallyExpanded:
                          DetailDisclosure.autoExpandWide(context),
                      leading: Icon(Icons.code_rounded,
                          size: 18, color: context.sequenceLine),
                      children: [
                        if (brief != null)
                          Text(skill.description,
                              textDirection: TextDirection.ltr,
                              style: TextStyle(
                                  fontSize: AppTypography.body,
                                  height: 1.55,
                                  color: context.onSurface)),
                        if (skill.tags.isNotEmpty) ...[
                          const SizedBox(height: AppSpacing.smd),
                          Wrap(spacing: 6, runSpacing: 6, children: [
                            for (final tag in skill.tags)
                              EditorialChip(
                                  label: tag,
                                  tone: ChipTone.neutral,
                                  variant: ChipVariant.outline),
                          ]),
                        ],
                        if (skill.provenIn.isNotEmpty &&
                            resolveCaseStudyProofs(skill.provenIn).isEmpty) ...[
                          const SizedBox(height: AppSpacing.smd),
                          Text(skill.provenIn,
                              textDirection: TextDirection.ltr,
                              style: TextStyle(color: context.mutedText)),
                        ],
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
