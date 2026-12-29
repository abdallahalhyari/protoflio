import 'package:flutter/material.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_layout.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_router.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_corporate_header.dart';
import 'package:profile/features/case_study/presentation/widgets/company_background.dart';
import 'package:profile/features/projects/presentation/widgets/work_tech_spec_strip.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/utils/bidi.dart';
import 'package:profile/shared/widgets/primary_button.dart';
import 'package:profile/shared/widgets/retrying_asset_image.dart';

/// Shared masthead template used by every case study page so chapter index,
/// typography, hero artwork framing, spec chips, and company links follow one
/// canonical layout.
class CaseStudyMasthead extends StatelessWidget {
  const CaseStudyMasthead({
    super.key,
    required this.chapter,
    required this.rolePeriod,
    required this.title,
    required this.slug,
    required this.heroImagePath,
    required this.intro,
    required this.summary,
    required this.techStack,
    required this.company,
    this.websiteUrl,
    this.linkedinUrl,
    required this.isDesktop,
    this.heroFit = BoxFit.cover,
  });

  final String chapter;
  final String rolePeriod;
  final String title;
  final String slug;
  final String heroImagePath;
  final String intro;
  final Widget summary;
  final List<String> techStack;
  final String company;
  final String? websiteUrl;
  final String? linkedinUrl;
  final bool isDesktop;
  final BoxFit heroFit;

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final split = isDesktop && MediaQuery.textScalerOf(context).scale(16) <= 21;
    final titleSize =
        isDesktop ? AppTypography.studyTitle : AppTypography.projectTitle;
    final heading = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            ExcludeSemantics(
              child: Text(
                chapter,
                style: TextStyle(
                  fontFamily: AppTypography.monoFont,
                  fontSize: AppTypography.caption,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2,
                  color: context.accentText,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ),
            const SizedBox(width: 10),
            Container(
                width: 24,
                height: 1,
                color: context.accentText.withValues(alpha: .45)),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                rolePeriod,
                style: TextStyle(
                  fontSize: AppTypography.caption,
                  fontWeight: FontWeight.w600,
                  color: context.mutedText,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        Semantics(
          header: true,
          child: Text(
            title,
            textDirection: textDirectionFor(context, title),
            textAlign: rtlAlignedStart(context, title),
            style: TextStyle(
              fontFamily: AppTypography.headingFamily(rtl: rtl),
              fontSize: titleSize *
                  (rtl
                      ? 1
                      : split
                          ? 1.08
                          : 1.16),
              fontWeight: rtl ? FontWeight.w500 : FontWeight.w400,
              height: rtl ? 1.22 : 1.08,
              letterSpacing: rtl ? 0 : -0.018 * titleSize,
              color: context.onSurface,
            ),
          ),
        ),
      ],
    );
    final introduction = Text(
      intro,
      style: TextStyle(
        fontSize: AppTypography.lead,
        height: 1.55,
        color: context.mutedText,
      ),
    );
    final artwork = Container(
      key: const Key('study_artwork'),
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.container),
        color: AppColors.darkNight,
      ),
      foregroundDecoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.container),
        border: Border.all(color: context.glassBorder),
      ),
      clipBehavior: Clip.antiAlias,
      child: AspectRatio(
        aspectRatio:
            heroFit == BoxFit.contain ? 1440 / 560 : (split ? 16 / 10 : 2.12),
        child: Hero(
          tag: 'project_hero_$slug',
          child: RetryingAssetImage(
            heroImagePath,
            fit: heroFit,
            cacheWidth: 1200,
            filterQuality: FilterQuality.high,
            gaplessPlayback: true,
            excludeFromSemantics: true,
          ),
        ),
      ),
    );
    final hasLinks =
        (websiteUrl?.isNotEmpty ?? false) || (linkedinUrl?.isNotEmpty ?? false);
    final links = CaseStudyCorporateHeader(
      company: company,
      websiteUrl: websiteUrl,
      linkedinUrl: linkedinUrl,
      slug: slug,
      title: title,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (split)
          Row(
            children: [
              Expanded(
                flex: 52,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    heading,
                    const SizedBox(height: AppSpacing.md),
                    introduction,
                    if (hasLinks) links,
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.xl),
              Expanded(flex: 48, child: artwork),
            ],
          )
        else ...[
          heading,
          const SizedBox(height: AppSpacing.md),
          artwork,
          const SizedBox(height: AppSpacing.md),
          introduction,
        ],
        SizedBox(height: split ? AppSpacing.xl : AppSpacing.md),
        summary,
        if (techStack.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          Text(
            AppLocalizations.of(context)!.quickProfileStack,
            style: TextStyle(
              color: context.mutedText,
              fontSize: AppTypography.caption,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          WorkTechSpecStrip(tags: techStack),
        ],
        if (!split && hasLinks) links,
        if (hasLinks)
          CompanyBackground(
              slug: slug, company: company, linkedinUrl: linkedinUrl),
      ],
    );
  }
}

/// Contact and return actions after the closing takeaway.
class CaseStudyFooterCta extends StatelessWidget {
  const CaseStudyFooterCta({super.key, required this.slug});

  final String slug;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final split = CaseStudyLayout.splitSections(context);
    final actions = <Widget>[
      Semantics(
        container: true,
        child: PrimaryButton(
          label: l10n.studyDiscussProject,
          icon: Icons.mail_outline_rounded,
          onPressed: () {
            Analytics.event('case_study_cta',
                params: {'study': slug, 'cta': 'contact'});
            CaseStudyRouter.popToSection(context, 'contact');
          },
        ),
      ),
      OutlinedButton.icon(
        onPressed: () {
          Analytics.event('case_study_cta',
              params: {'study': slug, 'cta': 'back'});
          Navigator.of(context).maybePop();
        },
        icon: Icon(
          Icons.arrow_back_rounded,
          size: 18,
          color: context.accentText,
        ),
        label: Text(l10n.studyBackToPortfolio),
        style: OutlinedButton.styleFrom(
          foregroundColor: context.onSurface,
          backgroundColor: context.tonalSurface,
          minimumSize: const Size(0, 48),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.sm + 4,
          ),
          side: BorderSide(color: context.glassBorderStrong),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.control),
          ),
          textStyle: const TextStyle(
            fontSize: AppTypography.body,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    ];
    if (!split) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          actions.first,
          const SizedBox(height: AppSpacing.smd),
          actions.last,
        ],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Spacer(flex: 25),
        const SizedBox(width: AppSpacing.lg),
        Expanded(
          flex: 75,
          child: Wrap(
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.smd,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: actions,
          ),
        ),
      ],
    );
  }
}
