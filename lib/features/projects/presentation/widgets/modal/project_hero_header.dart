import 'package:flutter/material.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/projects/domain/entities/project.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/retrying_asset_image.dart';

class ProjectHeroHeader extends StatelessWidget {
  const ProjectHeroHeader({
    super.key,
    required this.project,
    required this.isDesktop,
  });

  final Project project;
  final bool isDesktop;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          height: 3,
          decoration: BoxDecoration(
            color: scheme.primary,
          ),
        ),
        if (project.heroImagePath != null)
          SizedBox(
            width: double.infinity,
            height: isDesktop ? 300 : 200,
            child: ColoredBox(
              color: AppColors.darkNight,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  RetryingAssetImage(
                    project.heroImagePath!,
                    fit: BoxFit.cover,
                    // Decode to the banner's render width, not the webp's full
                    // resolution — the modal hero is at most 800px wide.
                    cacheWidth: 800,
                    filterQuality: FilterQuality.high,
                    gaplessPlayback: true,
                    excludeFromSemantics: true,
                  ),
                  PositionedDirectional(
                    top: AppSpacing.smd,
                    end: AppSpacing.smd,
                    child: IconButton(
                      icon: const Icon(Icons.close_rounded),
                      tooltip: AppLocalizations.of(context)?.closeTooltip,
                      onPressed: () => Navigator.of(context).pop(),
                      style: IconButton.styleFrom(
                        backgroundColor: AppColors.darkNight,
                        foregroundColor: Colors.white,
                        side: BorderSide(
                          color: Colors.white.withValues(alpha: 0.18),
                        ),
                        minimumSize: const Size(44, 44),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
