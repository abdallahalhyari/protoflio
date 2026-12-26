import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/widgets/detail_disclosure.dart';
import 'package:profile/features/projects/domain/entities/project.dart';
import 'package:profile/features/projects/presentation/utils/project_copy.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/utils/bidi.dart';
import 'package:profile/shared/widgets/labeled_line.dart';

import 'package:profile/features/projects/presentation/widgets/card/body/project_card_cta.dart';
import 'package:profile/features/projects/presentation/widgets/card/body/project_card_tech_chip.dart';
import 'package:profile/features/projects/presentation/widgets/card/body/project_card_figure_line.dart';
import 'package:profile/features/projects/presentation/widgets/card/hero/project_card_quick_links.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_router.dart';

class CardBodyContent extends StatelessWidget {
  const CardBodyContent({
    super.key,
    required this.project,
    required this.scheme,
    required this.isDesktop,
    required this.isHovered,
    required this.isDark,
    required this.pinFoot,
    this.showNatRing = false,
    required this.onOpenStudy,
  });

  final Project project;
  final ColorScheme scheme;
  final bool isDesktop;
  final bool isHovered;
  final bool isDark;
  final bool showNatRing;

  /// Push the "Read case study" row to the bottom of a card that has been
  /// stretched to a grid row's height.
  final bool pinFoot;
  final VoidCallback onOpenStudy;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final isNatHealth = project.company == 'NatHealth';
    final name = isNatHealth && showNatRing
        ? loc.projectNameNatRing
        : localizedProjectName(loc, project);
    final outcome = isNatHealth && showNatRing
        ? loc.projectOutcomeNatRing
        : localizedProjectOutcome(loc, project);
    final figure = localizedProjectFigure(loc, project);
    final caseStudySlug = CaseStudyRouter.slugForCompany(project.company);

    final rtl = Directionality.of(context) == TextDirection.rtl;
    final titleBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(project.company,
            style: TextStyle(
                color: context.mutedText, fontSize: AppTypography.body)),
        const SizedBox(height: AppSpacing.xs),
        AnimatedDefaultTextStyle(
          duration:
              AppMedia.reduceMotion(context) ? Duration.zero : AppMotion.snap,
          style: TextStyle(
            fontFamily: AppTypography.headingFamily(rtl: rtl),
            color: isHovered
                ? (isDark
                    ? scheme.primary
                    : AppColors.toAccessibleLightText(scheme.primary))
                : (context.onSurface),
            fontSize: isDesktop ? (rtl ? 24 : 30) : (rtl ? 22 : 28),
            fontWeight: rtl ? FontWeight.w500 : FontWeight.w400,
            letterSpacing: 0,
            height: rtl ? 1.22 : 1.14,
          ),
          child: Text(name),
        ),
        if (outcome != null) ...[
          const SizedBox(height: 10),
          CardFigureLine(
            value: figure?.value,
            label: figure?.label ?? outcome,
            scheme: scheme,
            isDark: isDark,
            stacked:
                !isDesktop || MediaQuery.textScalerOf(context).scale(14) > 18,
          ),
        ],
        if (outcome == null) ...[
          const SizedBox(height: AppSpacing.sm),
          Text(ltrContent(context, localizedProjectTagline(loc, project)),
              style: TextStyle(color: context.mutedText, height: 1.5)),
        ],
        if (!isDesktop)
          DetailDisclosure(
            label: loc.workImplementation,
            children: [ProjectImplementation(project: project)],
          ),
      ],
    );

    final Widget content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: pinFoot ? MainAxisSize.max : MainAxisSize.min,
      children: [
        titleBlock,
        if (pinFoot) const Spacer(),
        const SizedBox(height: AppSpacing.sm),
        Flex(
          direction: !isDesktop &&
                  (MediaQuery.sizeOf(context).width < 380 ||
                      MediaQuery.textScalerOf(context).scale(14) > 16)
              ? Axis.vertical
              : Axis.horizontal,
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Flexible(
              child: ReadCaseStudyCta(
                projectName: name,
                scheme: scheme,
                isHovered: isHovered,
                isDesktop: isDesktop,
                isDark: isDark,
                solid: true,
                onTap: onOpenStudy,
              ),
            ),
            if (project.url != null ||
                project.linkedinUrl != null ||
                caseStudySlug != null) ...[
              const SizedBox(width: AppSpacing.sm, height: AppSpacing.sm),
              CompanyQuickLinks(
                project: project,
                scheme: scheme,
                caseStudySlug: caseStudySlug,
              ),
            ],
          ],
        ),
      ],
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.sm,
        AppSpacing.md,
        AppSpacing.md,
      ),
      child: content,
    );
  }
}

class ProjectImplementation extends StatelessWidget {
  const ProjectImplementation({
    super.key,
    required this.project,
    this.inline = false,
    this.collapseTechnicalDetails = false,
  });

  final Project project;
  final bool inline;
  final bool collapseTechnicalDetails;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final copy = localizedProjectCase(loc, project);
    final details = <Widget>[
      if (copy != null)
        LabeledLine(
          label: loc.projectLblSystem,
          text: copy.system,
          inline: inline,
        ),
      if (project.stack.isNotEmpty) ...[
        const SizedBox(height: AppSpacing.xs),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final tag in project.stack) CardTechTagChip(tag: tag),
          ],
        ),
      ],
    ];
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (copy != null) ...[
          LabeledLine(
            label: loc.projectLblProblem,
            text: copy.problem,
            inline: inline,
          ),
          LabeledLine(
            label: loc.projectLblRole,
            text: copy.role,
            inline: inline,
          ),
        ],
        if (collapseTechnicalDetails && details.isNotEmpty)
          DetailDisclosure(
            label: loc.engineeringDetails,
            children: details,
          )
        else
          ...details,
      ],
    );
  }
}
