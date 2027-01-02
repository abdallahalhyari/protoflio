import 'package:flutter/material.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/services/url_sync_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_proof_links.dart';
import 'package:profile/features/engineering/presentation/engineering_navigation.dart';
import 'package:profile/features/projects/presentation/widgets/work_tech_spec_strip.dart';
import 'package:profile/features/shell/presentation/controllers/home_controller.dart';
import 'package:profile/features/skills/domain/entities/skill.dart';
import 'package:profile/features/skills/presentation/utils/skill_category_labels.dart';
import 'package:profile/features/skills/presentation/utils/skill_evidence_catalog.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/utils/bidi.dart';
import 'package:profile/shared/widgets/detail_disclosure.dart';
import 'package:profile/shared/widgets/editorial_chip.dart';
import 'package:profile/shared/widgets/proof_action_pill.dart';
import 'package:profile/shared/widgets/tactile_step_button.dart';

part 'skills_evidence_dossier_parts.dart';

/// Evidence dossier plate displaying the currently selected skill's depth tier,
/// impact summary, production proof links, interactive engineering blueprint
/// jump, and localized deep-dive notes.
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
    final reduce = AppMedia.reduceMotion(context);
    final counter = '${(index + 1).toString().padLeft(2, '0')} / '
        '${total.toString().padLeft(2, '0')}';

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
            _DossierHeaderRow(
              skill: skill,
              counter: counter,
              onPrevious: onPrevious,
              onNext: onNext,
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
              child: _DossierBody(
                key: ValueKey(skill.name),
                skill: skill,
                isDesktop: isDesktop,
                l10n: l10n,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DossierBody extends StatelessWidget {
  const _DossierBody({
    super.key,
    required this.skill,
    required this.isDesktop,
    required this.l10n,
  });

  final Skill skill;
  final bool isDesktop;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final title = skillDisplayName(l10n, skill.name);
    final brief = skillBrief(l10n, skill.name);
    final detail = skillLocalizedDetail(l10n, skill);
    final summary = brief ?? detail;
    final proofs = resolveCaseStudyProofs(skill.provenIn);
    final blueprint = skillBlueprintFor(skill.name);
    final contract = skillContractSnippet(skill.name);
    final homeController = HomeController.maybeOf(context);
    final canOpenBlueprint = blueprint != null && homeController != null;

    final overviewColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Semantics(
          header: true,
          headingLevel: 3,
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
        Text(
          summary,
          textDirection: textDirectionFor(context, summary),
          textAlign: rtlAlignedStart(context, summary),
          style: TextStyle(
            color: context.onSurface,
            fontSize: AppTypography.lead,
            height: 1.55,
          ),
        ),
        if (skill.tags.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.smd),
          WorkTechSpecStrip(tags: skill.tags, maxItems: 5),
        ],
        if (proofs.isNotEmpty ||
            canOpenBlueprint ||
            skill.provenIn.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.md),
          Text(
            l10n.skillsProvenInLabel,
            style: TextStyle(
              color: context.mutedText,
              fontSize: AppTypography.label,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.xs + 2),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.xs + 2,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              if (proofs.isNotEmpty)
                CaseStudyProofLinks(
                  source: skill.provenIn,
                  origin: 'skills_dossier',
                )
              else if (skill.provenIn.isNotEmpty)
                EditorialChip(
                  label: skillLocalizedScope(l10n, skill.provenIn),
                  icon: Icons.verified_rounded,
                  tone: ChipTone.neutral,
                  variant: ChipVariant.outline,
                  dense: true,
                ),
              if (canOpenBlueprint)
                ProofActionPill(
                  key: ValueKey('skill_blueprint_${blueprint.topicIndex}'),
                  icon: Icons.architecture_rounded,
                  label: l10n.skillsViewBlueprint,
                  semanticsLabel: l10n.skillsViewBlueprintSemantics(
                      blueprint.localizedTitle(l10n)),
                  tooltip: blueprint.localizedTitle(l10n),
                  tone: ProofActionTone.neutral,
                  onPressed: () =>
                      _openBlueprint(homeController, blueprint.topicIndex),
                ),
            ],
          ),
        ],
      ],
    );

    final hasDeepDive =
        (brief != null && detail.isNotEmpty) || contract != null;
    final evidenceColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (hasDeepDive) ...[
          Divider(height: 1, color: context.divider),
          DetailDisclosure(
            label: l10n.skillsTools,
            initiallyExpanded: DetailDisclosure.autoExpandWide(context),
            leading:
                Icon(Icons.code_rounded, size: 18, color: context.sequenceLine),
            children: [
              if (brief != null && detail.isNotEmpty)
                Text(
                  detail,
                  textDirection: textDirectionFor(context, detail),
                  textAlign: rtlAlignedStart(context, detail),
                  style: TextStyle(
                    fontSize: AppTypography.body,
                    height: 1.55,
                    color: context.onSurface,
                  ),
                ),
              if (contract != null) ...[
                if (brief != null && detail.isNotEmpty)
                  const SizedBox(height: AppSpacing.smd),
                _SkillContractCallout(
                  label: l10n.skillsContractLabel,
                  pattern: contract,
                ),
              ],
            ],
          ),
        ],
      ],
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final wideSplit = isDesktop &&
            hasDeepDive &&
            constraints.maxWidth >= 820 &&
            MediaQuery.textScalerOf(context).scale(16) <= 22;
        if (!wideSplit) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              overviewColumn,
              if (hasDeepDive) ...[
                const SizedBox(height: AppSpacing.md),
                evidenceColumn,
              ],
            ],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 6, child: overviewColumn),
            const SizedBox(width: AppSpacing.xl),
            Expanded(flex: 5, child: evidenceColumn),
          ],
        );
      },
    );
  }

  void _openBlueprint(HomeController controller, int topicIndex) {
    SoundService.instance.playClick();
    final hash = EngineeringDeepLink.hashForIndex(topicIndex);
    Analytics.event('skills_blueprint_open', params: {
      'topic_index': topicIndex,
      'hash': hash,
    });
    if (controller.pageIndex.value != 4) {
      UrlSyncService.instance.pushHash(hash);
    } else {
      UrlSyncService.instance.updateHash(hash);
    }
    engineeringTopicRequest.value = topicIndex;
    controller.goTo(4, syncUrl: false);
  }
}
