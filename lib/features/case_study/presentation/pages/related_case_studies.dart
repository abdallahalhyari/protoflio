import 'package:flutter/material.dart';
import 'package:profile/l10n/app_localizations.dart';

import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_router.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_widgets.dart';
import 'package:profile/shared/widgets/directional_icon.dart';
import 'package:profile/shared/widgets/retrying_asset_image.dart';

Map<String, String> _titles(AppLocalizations l10n) => {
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
    final titles = _titles(l);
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

/// Continue reading without stacking several studies in browser history.
class RelatedCaseStudies extends StatelessWidget {
  const RelatedCaseStudies({
    super.key,
    required this.currentSlug,
    required this.isDesktop,
  });

  final String currentSlug;
  final bool isDesktop;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final cards = [
      for (final entry in _titles(l10n).entries)
        if (entry.key != currentSlug)
          _RelatedCard(slug: entry.key, title: entry.value),
    ];
    final paired =
        isDesktop && MediaQuery.textScalerOf(context).scale(16) <= 21;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ChapterHeading(l10n.studyMore, withRule: true),
        const SizedBox(height: AppSpacing.md),
        for (int i = 0; i < cards.length; i += paired ? 2 : 1) ...[
          if (i > 0) const SizedBox(height: AppSpacing.smd),
          if (paired)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: cards[i]),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                      child: i + 1 < cards.length
                          ? cards[i + 1]
                          : const SizedBox.shrink()),
                ],
              ),
            )
          else
            cards[i],
        ],
      ],
    );
  }
}

class _RelatedCard extends StatefulWidget {
  const _RelatedCard({required this.slug, required this.title});

  final String slug;
  final String title;

  @override
  State<_RelatedCard> createState() => _RelatedCardState();
}

class _RelatedCardState extends State<_RelatedCard> {
  bool _hovered = false;
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final active = _hovered || _focused;
    final reduce = AppMedia.reduceMotion(context);
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final duration = reduce ? Duration.zero : AppMotion.snap;
    final small = MediaQuery.sizeOf(context).width < 360 ||
        MediaQuery.textScalerOf(context).scale(16) > 21;
    final company = CaseStudyRouter.slugToCompany[widget.slug]!;
    final label = switch (widget.slug) {
      'fais' => 'FuAIS',
      'raqibjo' => AppLocalizations.of(context)!.raqibUniversity,
      _ => company,
    };
    return Semantics(
      button: true,
      child: Material(
        color: context.cardGlass,
        borderRadius: BorderRadius.circular(AppRadius.card),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          key: ValueKey('related_${widget.slug}'),
          onTap: () => CaseStudyRouter.replace(context, widget.slug),
          onHover: (hovered) => setState(() => _hovered = hovered),
          onFocusChange: (focused) => setState(() => _focused = focused),
          hoverColor: context.tonalSurfaceHover,
          child: AnimatedContainer(
            duration: duration,
            curve: AppMotion.easeOutSnappy,
            foregroundDecoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.card),
              border: Border.all(
                  color: active ? context.accentText : context.glassBorder,
                  width: active ? 1.5 : 1),
            ),
            padding: const EdgeInsets.all(AppSpacing.smd),
            child: Row(
              children: [
                if (!small) ...[
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                    child: SizedBox(
                      width: 84,
                      height: 78,
                      child: AnimatedScale(
                        scale: active && !reduce ? 1.045 : 1,
                        duration: duration,
                        curve: AppMotion.easeOutSnappy,
                        child: RetryingAssetImage(
                          'assets/images/projects/${widget.slug}.webp',
                          cacheWidth: 240,
                          fit: BoxFit.cover,
                          excludeFromSemantics: true,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.smd),
                ],
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(label,
                          style: TextStyle(
                            color: context.sequenceLine,
                            fontSize: AppTypography.caption,
                            fontWeight: FontWeight.w600,
                          )),
                      const SizedBox(height: AppSpacing.xs),
                      Text(widget.title,
                          style: TextStyle(
                            fontFamily: AppTypography.headingFamily(rtl: rtl),
                            fontSize: rtl ? 17 : 24,
                            height: 1.15,
                            color:
                                active ? context.accentText : context.onSurface,
                          )),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                DirIcon(Icons.arrow_forward_rounded,
                    color: context.accentText, size: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
