import 'package:flutter/material.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_router.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/retrying_asset_image.dart';

Map<String, String> caseStudyTitles(AppLocalizations l10n) => {
      'nathealth': l10n.projectNameNatHealth,
      'eskadenia': l10n.projectNameEskadenia,
      'solutions': l10n.projectNameSolutions,
      'fais': l10n.projectNameFais,
      'raqibjo': l10n.raqibTitle,
    };

/// Keep other projects reachable while reading, even in a compact toolbar.
class CaseStudySwitcher extends StatelessWidget {
  const CaseStudySwitcher({super.key, required this.currentSlug});
  final String currentSlug;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final titles = caseStudyTitles(l);
    final compact = MediaQuery.sizeOf(context).width < 720 ||
        MediaQuery.textScalerOf(context).scale(16) > 21;
    return PopupMenuButton<String>(
      key: const Key('study_switcher'),
      tooltip: l.studySwitch,
      position: PopupMenuPosition.under,
      color: Theme.of(context).colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.card),
        side: BorderSide(color: context.glassBorderStrong),
      ),
      popUpAnimationStyle:
          AppMedia.reduceMotion(context) ? AnimationStyle.noAnimation : null,
      onSelected: (slug) {
        Analytics.event('case_study_switch',
            params: {'study': currentSlug, 'to': slug});
        CaseStudyRouter.replace(context, slug);
      },
      itemBuilder: (context) => [
        for (final entry in titles.entries)
          PopupMenuItem(
            key: ValueKey('switch_${entry.key}'),
            value: entry.key,
            enabled: currentSlug != entry.key,
            padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.smd, vertical: AppSpacing.sm),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                  child: SizedBox(
                    width: 48,
                    height: 48,
                    child: RetryingAssetImage(
                        'assets/images/projects/${entry.key}.webp',
                        fit: BoxFit.cover,
                        cacheWidth: 144,
                        excludeFromSemantics: true),
                  ),
                ),
                const SizedBox(width: AppSpacing.smd),
                Expanded(
                    child: Text(entry.value,
                        style: TextStyle(
                          color: currentSlug == entry.key
                              ? context.accentText
                              : context.onSurface,
                          fontWeight: FontWeight.w600,
                          fontSize: AppTypography.body,
                        ))),
                if (currentSlug == entry.key)
                  Icon(Icons.check_rounded,
                      size: 18, color: context.accentText),
              ],
            ),
          ),
      ],
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 48, minWidth: 44),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.grid_view_rounded, size: 19),
            if (!compact) ...[
              const SizedBox(width: AppSpacing.sm),
              Text(l.studySwitch,
                  style: TextStyle(
                      fontSize: AppTypography.body,
                      color: context.onSurface,
                      fontWeight: FontWeight.w600)),
              const Icon(Icons.expand_more_rounded, size: 18),
            ],
          ],
        ),
      ),
    );
  }
}
