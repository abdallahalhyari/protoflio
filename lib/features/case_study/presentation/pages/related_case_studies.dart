import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:profile/l10n/app_localizations.dart';

import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_router.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_widgets.dart';
import 'package:profile/shared/widgets/directional_icon.dart';
import 'package:profile/shared/widgets/specular_spotlight.dart';

/// Bottom-of-page navigation: shows the three sibling case studies with
/// tap-to-navigate cards. Encourages recruiters to keep reading after
/// finishing one case study instead of bouncing back to the section grid.
class RelatedCaseStudies extends StatelessWidget {
  const RelatedCaseStudies({
    super.key,
    required this.currentSlug,
    required this.isDesktop,
  });

  final String currentSlug;
  final bool isDesktop;

  /// The stack each study is about. Titles are the Work cards' own,
  /// translated, so a project goes by one name everywhere.
  static const Map<String, String> _subtitles = {
    'nathealth': 'ISO-7816 APDU, NatRing BLE, JWT Keystore',
    'eskadenia': 'Modular MVVM refactor, HIS & LMS clients',
    'solutions': 'Shared design system, Camera pipeline, AWS S3',
    'fais': 'Checkout funnel, Idempotent APIs, Media',
    'raqibjo': 'Child tracking, Geofence safety, SOS & WebRTC',
  };

  static String _title(AppLocalizations l10n, String slug) => switch (slug) {
        'nathealth' => l10n.projectNameNatHealth,
        'eskadenia' => l10n.projectNameEskadenia,
        'solutions' => l10n.projectNameSolutions,
        'raqibjo' => l10n.raqibTitle,
        _ => l10n.projectNameFais,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    ({String title, String subtitle}) data(String slug) =>
        (title: _title(l10n, slug), subtitle: _subtitles[slug]!);
    final siblings = _subtitles.keys.where((s) => s != currentSlug).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ChapterHeading(l10n.studyMore),
        const SizedBox(height: AppSpacing.md),
        if (isDesktop && siblings.length > 3)
          Column(
            children: [
              for (int i = 0; i < siblings.length; i += 2) ...[
                if (i > 0) const SizedBox(height: AppSpacing.md),
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: _RelatedCard(
                          slug: siblings[i],
                          data: data(siblings[i]),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: i + 1 < siblings.length
                            ? _RelatedCard(
                                slug: siblings[i + 1],
                                data: data(siblings[i + 1]),
                              )
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          )
        else if (isDesktop)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (int i = 0; i < siblings.length; i++) ...[
                  Expanded(
                      child: _RelatedCard(
                          slug: siblings[i], data: data(siblings[i]))),
                  if (i < siblings.length - 1)
                    const SizedBox(width: AppSpacing.md),
                ],
              ],
            ),
          )
        else
          Column(
            children: [
              for (final s in siblings) ...[
                _RelatedCard(slug: s, data: data(s)),
                if (s != siblings.last) const SizedBox(height: AppSpacing.md),
              ],
            ],
          ),
      ],
    );
  }
}

class _RelatedCard extends StatefulWidget {
  const _RelatedCard({required this.slug, required this.data});

  final String slug;
  final ({String title, String subtitle}) data;

  @override
  State<_RelatedCard> createState() => _RelatedCardState();
}

class _RelatedCardState extends State<_RelatedCard> {
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = context.isDarkMode;
    final reduceMotion = AppMedia.reduceMotion(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    // A button named by its title and subtitle, reachable by keyboard (it
    // was a bare GestureDetector); focus lights it up like hover.
    return Semantics(
      button: true,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (e) {
          if (e.kind == PointerDeviceKind.mouse) {
            setState(() => _hovered = true);
          }
        },
        onExit: (_) {
          if (_hovered) setState(() => _hovered = false);
        },
        child: AnimatedScale(
          scale: _pressed && !reduceMotion ? 0.985 : 1.0,
          duration: reduceMotion
              ? Duration.zero
              : (_pressed ? AppMotion.micro : AppMotion.xs),
          curve: AppMotion.easeOutSnappy,
          child: SpecularSpotlight(
            borderRadius: AppRadius.card,
            child: Material(
              type: MaterialType.transparency,
              child: InkWell(
                onTapDown: (_) => setState(() => _pressed = true),
                onTapUp: (_) => setState(() => _pressed = false),
                onTapCancel: () => setState(() => _pressed = false),
                onTap: () => CaseStudyRouter.replace(context, widget.slug),
                onFocusChange: (focused) => setState(() => _hovered = focused),
                borderRadius: BorderRadius.circular(AppRadius.card),
                child: AnimatedContainer(
                  duration: reduceMotion ? Duration.zero : AppMotion.snap,
                  curve: AppMotion.easeOutSnappy,
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color:
                        _hovered ? context.cardGlassHover : context.cardGlass,
                    gradient: isDark && !_hovered
                        ? const LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              AppColors.darkCardHover,
                              AppColors.darkCard,
                            ],
                            stops: [0.0, 0.55],
                          )
                        : null,
                    borderRadius: BorderRadius.circular(AppRadius.card),
                    border: Border.all(
                      color: _hovered
                          ? scheme.primary.withValues(alpha: 0.55)
                          : context.glassBorder,
                    ),
                    boxShadow: _hovered
                        ? AppElevation.lifted(isDark)
                        : (isDark
                            ? AppElevation.floating(true)
                            : AppElevation.subtle(false)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.data.title,
                              style: TextStyle(
                                fontFamily:
                                    AppTypography.headingFamily(rtl: isRtl),
                                fontSize: isRtl ? AppTypography.lead + 1 : 22,
                                fontWeight:
                                    isRtl ? FontWeight.w600 : FontWeight.w400,
                                letterSpacing: 0,
                                height: 1.18,
                                color: scheme.onSurface,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              widget.data.subtitle,
                              style: TextStyle(
                                fontSize: AppTypography.caption,
                                height: 1.4,
                                color: context.mutedText,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      AnimatedContainer(
                        duration: reduceMotion ? Duration.zero : AppMotion.snap,
                        curve: AppMotion.easeOutSnappy,
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: _hovered
                              ? context.accentText
                                  .withValues(alpha: isDark ? 0.14 : 0.10)
                              : context.tonalSurface,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: _hovered
                                ? context.accentText
                                    .withValues(alpha: isDark ? 0.42 : 0.32)
                                : context.divider,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: AnimatedSlide(
                          offset: _hovered && !reduceMotion
                              ? Offset(isRtl ? -0.14 : 0.14, 0)
                              : Offset.zero,
                          duration:
                              reduceMotion ? Duration.zero : AppMotion.snap,
                          curve: AppMotion.easeOutSnappy,
                          child: DirIcon(
                            Icons.arrow_forward_rounded,
                            color: _hovered
                                ? context.accentText
                                : context.sequenceLine,
                            size: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
