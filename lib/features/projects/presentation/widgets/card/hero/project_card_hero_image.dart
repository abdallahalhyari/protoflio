import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/projects/domain/entities/project.dart';
import 'package:profile/features/projects/presentation/widgets/card/hero/nathealth_hero_switcher.dart';
import 'package:profile/shared/widgets/retrying_asset_image.dart';

class CardHeroImage extends StatelessWidget {
  const CardHeroImage({
    super.key,
    required this.project,
    required this.scheme,
    required this.isDesktop,
    required this.isDark,
    required this.caseStudySlug,
    this.showNatRing = false,
    this.onToggleNatRing,
  });

  final Project project;
  final ColorScheme scheme;
  final bool isDesktop;
  final bool isDark;
  final String? caseStudySlug;
  final bool showNatRing;
  final ValueChanged<bool>? onToggleNatRing;

  @override
  Widget build(BuildContext context) {
    final heroTag =
        'project_hero_${caseStudySlug ?? project.name.toLowerCase().replaceAll(' ', '_')}';
    final isNatHealth = project.company == 'NatHealth';
    final reduce = AppMedia.reduceMotion(context);

    return SizedBox(
      height: isDesktop ? 190 : 156,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Hero(
            tag: heroTag,
            child: Stack(
              fit: StackFit.expand,
              children: [
                RetryingAssetImage(
                  project.heroImagePath!,
                  fit: BoxFit.cover,
                  cacheWidth: 800,
                  filterQuality: FilterQuality.high,
                  gaplessPlayback: true,
                  // The card names the project in text below; the hero art
                  // is decorative branding, so keep it off the a11y tree.
                  excludeFromSemantics: true,
                ),
                if (isNatHealth && onToggleNatRing != null)
                  AnimatedOpacity(
                    key: const Key('mobile_nathealth_natring_hero_layer'),
                    opacity: showNatRing ? 1.0 : 0.0,
                    duration: reduce ? Duration.zero : AppMotion.chipHover,
                    curve: AppMotion.easeOutSnappy,
                    child: const RetryingAssetImage(
                      'assets/images/projects/natring.webp',
                      fit: BoxFit.cover,
                      cacheWidth: 800,
                      filterQuality: FilterQuality.high,
                      gaplessPlayback: true,
                      excludeFromSemantics: true,
                    ),
                  ),
              ],
            ),
          ),
          if (isDark)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: 52,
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
              height: (isNatHealth && onToggleNatRing != null) ? 44 : 1,
              child: (isNatHealth && onToggleNatRing != null)
                  ? IgnorePointer(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              AppColors.darkNight.withValues(alpha: 0.52),
                            ],
                          ),
                        ),
                      ),
                    )
                  : ColoredBox(color: context.divider),
            ),
          if (isNatHealth && onToggleNatRing != null)
            PositionedDirectional(
              start: AppSpacing.sm + 2,
              bottom: AppSpacing.sm,
              child: NatHealthHeroSwitcher(
                showNatRing: showNatRing,
                onChanged: onToggleNatRing!,
              ),
            ),
        ],
      ),
    );
  }
}
