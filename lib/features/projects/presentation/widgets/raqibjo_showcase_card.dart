import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_router.dart';
import 'package:profile/features/projects/presentation/widgets/showcase_window_frame.dart';
import 'package:profile/features/projects/presentation/widgets/work_tech_spec_strip.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/primary_button.dart';
import 'package:profile/shared/widgets/retrying_asset_image.dart';
import 'package:profile/shared/widgets/specular_spotlight.dart';

/// Academic graduation capstone card paired cleanly beside [FeaturedDemoCard].
class RaqibJoShowcaseCard extends StatefulWidget {
  const RaqibJoShowcaseCard({super.key, required this.isDesktop});

  final bool isDesktop;

  @override
  State<RaqibJoShowcaseCard> createState() => _RaqibJoShowcaseCardState();
}

class _RaqibJoShowcaseCardState extends State<RaqibJoShowcaseCard> {
  bool _cardHovered = false;
  bool _cardFocused = false;

  static const _stack = [
    'Android (Java)',
    'Google Maps',
    'Firebase & FCM',
    'PeerJS WebRTC',
  ];

  void _openCaseStudy(BuildContext context, String source) {
    SoundService.instance.playClick();
    Analytics.event('featured_capstone_click', params: {
      'project': 'raqibjo',
      'target': source,
    });
    CaseStudyRouter.push(context, 'raqibjo');
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final isDark = context.isDarkMode;
    final reduce = AppMedia.reduceMotion(context);
    final active = _cardHovered || _cardFocused;
    final inset = widget.isDesktop ? AppSpacing.lg : AppSpacing.md;
    return Semantics(
      container: true,
      explicitChildNodes: true,
      child: Focus(
        canRequestFocus: false,
        onFocusChange: (f) => setState(() => _cardFocused = f),
        child: MouseRegion(
          onEnter: (e) {
            if (e.kind == PointerDeviceKind.mouse) {
              setState(() => _cardHovered = true);
            }
          },
          onExit: (_) {
            if (_cardHovered) setState(() => _cardHovered = false);
          },
          child: AnimatedSlide(
            offset: !reduce && _cardHovered && widget.isDesktop
                ? const Offset(0, -0.005)
                : Offset.zero,
            duration: reduce
                ? Duration.zero
                : (_cardHovered ? AppMotion.snap : AppMotion.xs),
            curve: AppMotion.easeOutSnappy,
            child: SpecularSpotlight(
              tint: context.sequenceLine,
              child: AnimatedContainer(
                key: const Key('featured_capstone_raqibjo'),
                duration: reduce ? Duration.zero : AppMotion.snap,
                curve: AppMotion.easeOutSnappy,
                decoration: BoxDecoration(
                  color: context.cardGlass,
                  gradient: isDark
                      ? const LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [AppColors.darkCardHover, AppColors.darkCard],
                          stops: [0.0, 0.45],
                        )
                      : null,
                  borderRadius: BorderRadius.circular(AppRadius.container),
                  boxShadow: active
                      ? AppElevation.lifted(isDark)
                      : (isDark
                          ? AppElevation.floating(true)
                          : AppElevation.subtle(false)),
                ),
                foregroundDecoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppRadius.container),
                  border: Border.all(
                    color: active
                        ? context.accentText
                            .withValues(alpha: isDark ? 0.52 : 0.42)
                        : context.glassBorder,
                    width: active ? 1.5 : 1.0,
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(inset),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${loc.raqibEyebrow}  ·  ${loc.raqibUniversity}',
                            style: TextStyle(
                              color: context.sequenceLine,
                              fontSize: AppTypography.body,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Semantics(
                            header: true,
                            child: Text(
                              loc.raqibTitle,
                              style: TextStyle(
                                fontFamily:
                                    AppTypography.headingFamily(rtl: rtl),
                                color: context.onSurface,
                                fontSize: rtl ? AppTypography.heading : 36,
                                fontWeight:
                                    rtl ? FontWeight.w500 : FontWeight.w400,
                                letterSpacing: 0,
                                height: rtl ? 1.24 : 1.12,
                              ),
                            ),
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          Text(
                            loc.raqibDesc,
                            style: TextStyle(
                              color: context.mutedText,
                              fontSize: AppTypography.lead,
                              height: 1.55,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.sm + 2),
                          const WorkTechSpecStrip(tags: _stack),
                          const SizedBox(height: AppSpacing.md),
                          PrimaryButton(
                            key: const Key('raqibjo_read_study_btn'),
                            label: loc.uiReadCaseStudy,
                            trailingIcon: Icons.arrow_forward_rounded,
                            onPressed: () =>
                                _openCaseStudy(context, 'primary_cta'),
                          ),
                        ],
                      ),
                    ),
                    _RaqibJoPreview(
                      isDesktop: widget.isDesktop,
                      inset: inset,
                      onOpenStudy: () =>
                          _openCaseStudy(context, 'artwork_frame'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RaqibJoPreview extends StatelessWidget {
  const _RaqibJoPreview({
    required this.isDesktop,
    required this.inset,
    required this.onOpenStudy,
  });

  final bool isDesktop;
  final double inset;
  final VoidCallback onOpenStudy;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final stackChrome =
        !isDesktop && MediaQuery.textScalerOf(context).scale(14) > 20;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Divider(height: 1, color: context.divider),
        ShowcaseSubheaderRow(
          inset: inset,
          title: loc.raqibPreviewHeader,
          trailing: Text(
            'GPS · Maps · FCM',
            style: TextStyle(
              fontFamily: AppTypography.monoFont,
              color: context.mutedText,
              fontSize: AppTypography.label,
            ),
          ),
        ),
        ShowcaseWindowFrame(
          inset: inset,
          semanticsLabel: '${loc.raqibTitle} — ${loc.uiReadCaseStudy}',
          hostLabel: 'raqibjo · android',
          badgeLabel: loc.raqibFrameBadge,
          badgeTone: context.adaptiveAccentText(context.sequenceLine),
          onTap: onOpenStudy,
          stackLargeMobileChrome: stackChrome,
          artwork: const Hero(
            tag: 'project_hero_raqibjo',
            child: RetryingAssetImage(
              'assets/images/projects/raqibjo.webp',
              fit: BoxFit.cover,
              cacheWidth: 1080,
              gaplessPlayback: true,
              filterQuality: FilterQuality.high,
              excludeFromSemantics: true,
            ),
          ),
        ),
      ],
    );
  }
}
