import 'package:flutter/material.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_router.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_corporate_header.dart';
import 'package:profile/features/projects/presentation/widgets/work_tech_spec_strip.dart';
import 'package:profile/l10n/app_localizations.dart';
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
    this.compactHeroOnShortDesktop = false,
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
  final bool compactHeroOnShortDesktop;
  final BoxFit heroFit;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = context.isDarkMode;
    final heroHeight = isDesktop
        ? (compactHeroOnShortDesktop && MediaQuery.sizeOf(context).height < 780
            ? 130.0
            : 180.0)
        : 130.0;

    final rtl = Directionality.of(context) == TextDirection.rtl;
    final titleSize =
        isDesktop ? AppTypography.studyTitle : AppTypography.projectTitle;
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
                  fontSize: AppTypography.label,
                  fontWeight: FontWeight.w700,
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
            style: TextStyle(
              fontFamily: AppTypography.headingFamily(rtl: rtl),
              fontSize: titleSize * (rtl ? 1 : 1.16),
              fontWeight: rtl ? FontWeight.w500 : FontWeight.w400,
              height: rtl ? 1.22 : 1.08,
              letterSpacing: rtl ? 0 : -0.018 * titleSize,
              color: scheme.onSurface,
            ),
          ),
        ),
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
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (heroFit == BoxFit.contain) ...[
                Opacity(
                  opacity: 0.28,
                  child: RetryingAssetImage(
                    heroImagePath,
                    fit: BoxFit.cover,
                    cacheWidth: 1200,
                    filterQuality: FilterQuality.low,
                    gaplessPlayback: true,
                    excludeFromSemantics: true,
                  ),
                ),
                IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        radius: 1.15,
                        colors: [
                          AppColors.darkCard.withValues(alpha: 0.15),
                          AppColors.darkNight.withValues(alpha: 0.92),
                        ],
                      ),
                    ),
                  ),
                ),
                Center(
                  child: AspectRatio(
                    aspectRatio: 1440 / 560,
                    child: ShaderMask(
                      blendMode: BlendMode.dstIn,
                      shaderCallback: (rect) => const LinearGradient(
                        colors: [
                          Colors.transparent,
                          Colors.black,
                          Colors.black,
                          Colors.transparent,
                        ],
                        stops: [0.0, 0.16, 0.84, 1.0],
                      ).createShader(rect),
                      child: Hero(
                        tag: 'project_hero_$slug',
                        child: RetryingAssetImage(
                          heroImagePath,
                          fit: BoxFit.cover,
                          cacheWidth: 1200,
                          filterQuality: FilterQuality.high,
                          gaplessPlayback: true,
                          excludeFromSemantics: true,
                        ),
                      ),
                    ),
                  ),
                ),
              ] else
                Hero(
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
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: IgnorePointer(
                  child: Container(
                    height: 1,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.transparent,
                          (isDark ? AppColors.goldSoft : AppColors.goldDeep)
                              .withValues(alpha: isDark ? 0.55 : 0.25),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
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
        summary,
        const SizedBox(height: AppSpacing.lg),
        WorkTechSpecStrip(tags: techStack),
        if ((websiteUrl != null && websiteUrl!.isNotEmpty) ||
            (linkedinUrl != null && linkedinUrl!.isNotEmpty))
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
              CaseStudyRouter.popToSection(context, 'contact');
            },
            icon: Icon(
              Icons.mail_outline_rounded,
              size: 18,
              color: context.accentText,
            ),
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
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.control),
              ),
              textStyle: const TextStyle(
                fontSize: AppTypography.body,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
