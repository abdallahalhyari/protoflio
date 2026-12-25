import 'package:flutter/material.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/services/url_sync_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_corporate_header.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/editorial_chip.dart';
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
    required this.techStack,
    required this.company,
    required this.websiteUrl,
    required this.linkedinUrl,
    required this.isDesktop,
    this.compactHeroOnShortDesktop = false,
  });

  final String chapter;
  final String rolePeriod;
  final String title;
  final String slug;
  final String heroImagePath;
  final String intro;
  final List<String> techStack;
  final String company;
  final String websiteUrl;
  final String linkedinUrl;
  final bool isDesktop;
  final bool compactHeroOnShortDesktop;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = context.isDarkMode;
    final heroHeight = isDesktop
        ? (compactHeroOnShortDesktop && MediaQuery.sizeOf(context).height < 780
            ? 130.0
            : 180.0)
        : 130.0;

    final titleWidget = Text(
      title,
      style: TextStyle(
        fontFamily: AppTypography.displayFont,
        fontSize: isDesktop ? AppTypography.hero : AppTypography.display,
        fontWeight: FontWeight.w900,
        height: 1.04,
        letterSpacing: Directionality.of(context) == TextDirection.rtl
            ? 0
            : (isDesktop ? -1.8 : -1.0),
        color: scheme.onSurface,
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            ExcludeSemantics(
              child: Text(
                chapter,
                style: TextStyle(
                  fontFamily: AppTypography.monoFont,
                  fontSize: AppTypography.label,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.2,
                  color: context.sequenceLine,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ),
            const SizedBox(width: 10),
            Container(width: 24, height: 1, color: context.guillocheRule),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                rolePeriod,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: AppTypography.label,
                  fontWeight: FontWeight.w700,
                  color: context.mutedText,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        isDark
            ? ShaderMask(
                blendMode: BlendMode.srcIn,
                shaderCallback: (bounds) => LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white,
                    Colors.white.withValues(alpha: 0.80),
                  ],
                  stops: const [0.35, 1.0],
                ).createShader(bounds),
                child: titleWidget,
              )
            : titleWidget,
        const SizedBox(height: AppSpacing.md),
        Container(
          height: heroHeight,
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.darkNight,
            borderRadius: BorderRadius.circular(AppRadius.card),
            boxShadow: AppElevation.floating(isDark),
          ),
          foregroundDecoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.card),
            border: Border.all(color: context.glassBorder),
          ),
          clipBehavior: Clip.antiAlias,
          child: Hero(
            tag: 'project_hero_$slug',
            child: RetryingAssetImage(
              heroImagePath,
              fit: BoxFit.cover,
              cacheWidth: 1200,
              excludeFromSemantics: true,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          intro,
          style: TextStyle(
            fontSize: AppTypography.lead,
            height: 1.55,
            color: scheme.onSurface.withValues(alpha: 0.85),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            for (final tech in techStack)
              EditorialChip(
                label: tech,
                tone: ChipTone.neutral,
                variant: ChipVariant.outline,
              ),
          ],
        ),
        CaseStudyCorporateHeader(
          company: company,
          websiteUrl: websiteUrl,
          linkedinUrl: linkedinUrl,
          slug: slug,
          title: title,
        ),
      ],
    );
  }
}

/// Shared bottom CTA bar across all four case studies.
class CaseStudyFooterCta extends StatelessWidget {
  const CaseStudyFooterCta({super.key, required this.slug});

  final String slug;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Center(
      child: Wrap(
        spacing: AppSpacing.md,
        runSpacing: AppSpacing.md,
        alignment: WrapAlignment.center,
        children: [
          PrimaryButton(
            label: l10n.studyBackToPortfolio,
            icon: Icons.arrow_back_rounded,
            isPill: true,
            onPressed: () {
              Analytics.event('case_study_cta',
                  params: {'study': slug, 'cta': 'back'});
              Navigator.of(context).maybePop();
            },
          ),
          OutlinedButton.icon(
            onPressed: () {
              Analytics.event('case_study_cta',
                  params: {'study': slug, 'cta': 'contact'});
              UrlSyncService.instance.updateHash('contact');
              Navigator.of(context).maybePop();
            },
            icon: const Icon(Icons.mail_outline_rounded, size: 18),
            label: Text(l10n.studyDiscussProject),
            style: OutlinedButton.styleFrom(
              foregroundColor: context.onSurface,
              backgroundColor: context.tonalSurface,
              minimumSize: const Size(0, 48),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.sm + 4,
              ),
              side: BorderSide(color: context.glassBorderStrong),
              shape: const StadiumBorder(),
              textStyle: const TextStyle(
                fontSize: AppTypography.body,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
