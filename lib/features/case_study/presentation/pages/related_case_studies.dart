import 'package:flutter/material.dart';
import 'package:profile/l10n/app_localizations.dart';

import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_router.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_switcher.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_widgets.dart';
import 'package:profile/shared/widgets/directional_icon.dart';
import 'package:profile/shared/widgets/detail_disclosure.dart';
import 'package:profile/shared/widgets/retrying_asset_image.dart';

export 'package:profile/features/case_study/presentation/pages/case_study_switcher.dart';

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
    final titles = caseStudyTitles(l10n);
    // Lead with another clinical system or consumer mobile app.
    final (next, result) = switch (currentSlug) {
      'nathealth' => ('eskadenia', l10n.studyEskResult),
      'solutions' => ('fais', l10n.studyFaisResult),
      'fais' || 'raqibjo' => ('solutions', l10n.studySolResult),
      _ => ('nathealth', l10n.studyNatResult),
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ChapterHeading(l10n.studyNext, withRule: true),
        const SizedBox(height: AppSpacing.md),
        _RelatedCard(
            slug: next,
            title: titles[next]!,
            result: result,
            isDesktop: isDesktop),
        const SizedBox(height: AppSpacing.sm),
        DetailDisclosure(
          label: l10n.studyMore,
          children: [
            Material(
              color: context.cardGlass,
              borderRadius: BorderRadius.circular(AppRadius.control),
              clipBehavior: Clip.antiAlias,
              child: Column(children: [
                for (final entry in titles.entries)
                  if (entry.key != currentSlug && entry.key != next)
                    ListTile(
                      key: ValueKey('related_${entry.key}'),
                      title: Text(entry.value),
                      trailing: DirIcon(Icons.arrow_forward_rounded,
                          size: 18, color: context.accentText),
                      onTap: () => CaseStudyRouter.replace(context, entry.key),
                    ),
              ]),
            ),
          ],
        ),
      ],
    );
  }
}

class _RelatedCard extends StatefulWidget {
  const _RelatedCard({
    required this.slug,
    required this.title,
    required this.result,
    required this.isDesktop,
  });

  final String slug;
  final String title;
  final String result;
  final bool isDesktop;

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
                      width: widget.isDesktop ? 144 : 72,
                      height: widget.isDesktop ? 104 : 76,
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
                      const SizedBox(height: AppSpacing.xs),
                      Text(widget.result,
                          style: TextStyle(
                            fontSize: AppTypography.body,
                            height: 1.45,
                            color: context.mutedText,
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
