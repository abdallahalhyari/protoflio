import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/projects/domain/entities/project.dart';
import 'package:profile/shared/widgets/retrying_asset_image.dart';

class CardHeroImage extends StatelessWidget {
  const CardHeroImage({
    super.key,
    required this.project,
    required this.scheme,
    required this.isDesktop,
    required this.isDark,
    required this.caseStudySlug,
    this.index,
    this.active = false,
  });

  final Project project;
  final ColorScheme scheme;
  final bool isDesktop;
  final bool isDark;
  final String? caseStudySlug;
  final int? index;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final heroTag =
        'project_hero_${caseStudySlug ?? project.name.toLowerCase().replaceAll(' ', '_')}';
    final reduce = AppMedia.reduceMotion(context);

    return SizedBox(
      height: isDesktop
          ? 204
          : (MediaQuery.sizeOf(context).width * .41).clamp(136.0, 234.0),
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ClipRect(
              child: AnimatedScale(
            scale: !reduce && active ? 1.025 : 1,
            duration: reduce ? Duration.zero : AppMotion.sm,
            curve: AppMotion.easeOutSnappy,
            child: Hero(
              tag: heroTag,
              child: RetryingAssetImage(
                project.heroImagePath!,
                fit: BoxFit.cover,
                cacheWidth: 800,
                filterQuality: FilterQuality.high,
                gaplessPlayback: true,
                // The card names the project in text below; the hero art
                // is decorative branding, so keep it off the a11y tree.
                excludeFromSemantics: true,
              ),
            ),
          )),
          if (index case final number?)
            PositionedDirectional(
              start: AppSpacing.md,
              top: AppSpacing.md,
              child: ExcludeSemantics(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColors.darkNight.withValues(alpha: .78),
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm, vertical: AppSpacing.xs),
                    child: Text((number + 1).toString().padLeft(2, '0'),
                        style: const TextStyle(
                          color: AppColors.goldSoft,
                          fontSize: AppTypography.caption,
                          fontFamily: AppTypography.monoFont,
                        )),
                  ),
                ),
              ),
            ),
          if (isDark)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: 32,
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        context.cardGlass.withValues(alpha: 0.72),
                        context.cardGlass,
                      ],
                      stops: const [0.0, 0.65, 1.0],
                    ),
                  ),
                ),
              ),
            )
          else
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: 1,
              child: ColoredBox(color: context.divider),
            ),
        ],
      ),
    );
  }
}
