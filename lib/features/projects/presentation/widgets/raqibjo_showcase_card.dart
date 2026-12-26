import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_router.dart';
import 'package:profile/features/projects/presentation/widgets/work_tech_spec_strip.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/utils/bidi.dart';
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

class _RaqibJoPreview extends StatefulWidget {
  const _RaqibJoPreview({
    required this.isDesktop,
    required this.inset,
    required this.onOpenStudy,
  });

  final bool isDesktop;
  final double inset;
  final VoidCallback onOpenStudy;

  @override
  State<_RaqibJoPreview> createState() => _RaqibJoPreviewState();
}

class _RaqibJoPreviewState extends State<_RaqibJoPreview> {
  bool _hovered = false;
  bool _focused = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final reduce = AppMedia.reduceMotion(context);
    final active = _hovered || _focused;
    final isDark = context.isDarkMode;
    final badgeTone = context.adaptiveAccentText(context.sequenceLine);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Divider(height: 1, color: context.divider),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: widget.inset,
            vertical: AppSpacing.sm,
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 50),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: SizedBox(
                width: double.infinity,
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.xs,
                  children: [
                    Text(
                      loc.raqibPreviewHeader,
                      style: TextStyle(
                        color: context.onSurface,
                        fontSize: AppTypography.body,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      'GPS · Maps · FCM',
                      style: TextStyle(
                        fontFamily: AppTypography.monoFont,
                        color: context.mutedText,
                        fontSize: AppTypography.label,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            widget.inset,
            AppSpacing.xs,
            widget.inset,
            widget.inset,
          ),
          child: Semantics(
            button: true,
            label: '${loc.raqibTitle} — ${loc.uiReadCaseStudy}',
            excludeSemantics: true,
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
              child: Listener(
                behavior: HitTestBehavior.translucent,
                onPointerDown: (e) {
                  if (e.kind == PointerDeviceKind.mouse ||
                      e.kind == PointerDeviceKind.touch) {
                    setState(() => _pressed = true);
                  }
                },
                onPointerUp: (_) {
                  if (_pressed) setState(() => _pressed = false);
                },
                onPointerCancel: (_) {
                  if (_pressed) setState(() => _pressed = false);
                },
                child: AnimatedScale(
                  scale: !reduce && _pressed ? 0.99 : 1.0,
                  duration: reduce
                      ? Duration.zero
                      : (_pressed ? AppMotion.micro : AppMotion.xs),
                  curve: AppMotion.easeOutSnappy,
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: widget.onOpenStudy,
                      onFocusChange: (f) => setState(() => _focused = f),
                      borderRadius: BorderRadius.circular(AppRadius.control),
                      child: AnimatedContainer(
                        duration: reduce ? Duration.zero : AppMotion.snap,
                        curve: AppMotion.easeOutSnappy,
                        decoration: BoxDecoration(
                          color: AppColors.darkNight,
                          borderRadius: BorderRadius.circular(
                            AppRadius.control,
                          ),
                        ),
                        foregroundDecoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                            AppRadius.control,
                          ),
                          border: Border.all(
                            color: active
                                ? context.accentText.withValues(
                                    alpha: isDark ? 0.52 : 0.45,
                                  )
                                : context.glassBorderStrong,
                            width: active ? 1.5 : 1.0,
                          ),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.smd,
                                vertical: AppSpacing.xs + 2,
                              ),
                              decoration: BoxDecoration(
                                color: context.tonalSurface,
                                border: Border(
                                  bottom: BorderSide(color: context.divider),
                                ),
                              ),
                              child: Builder(
                                builder: (context) {
                                  final stackChrome = !widget.isDesktop &&
                                      MediaQuery.textScalerOf(context)
                                              .scale(14) >
                                          20;
                                  final hostGroup = Row(
                                    mainAxisSize: stackChrome
                                        ? MainAxisSize.max
                                        : MainAxisSize.min,
                                    children: [
                                      for (var d = 0; d < 3; d++) ...[
                                        if (d > 0) const SizedBox(width: 5),
                                        Container(
                                          width: 7,
                                          height: 7,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: context.mutedText.withValues(
                                              alpha: 0.35,
                                            ),
                                          ),
                                        ),
                                      ],
                                      const SizedBox(width: AppSpacing.sm),
                                      Flexible(
                                        child: Text(
                                          ltrAlways(
                                            context,
                                            'raqibjo · android',
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontFamily: AppTypography.monoFont,
                                            fontSize: AppTypography.label,
                                            color: context.mutedText,
                                          ),
                                        ),
                                      ),
                                    ],
                                  );
                                  final badge = Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 7,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: badgeTone.withValues(
                                        alpha: isDark ? 0.14 : 0.10,
                                      ),
                                      borderRadius: BorderRadius.circular(
                                        AppRadius.xs,
                                      ),
                                      border: Border.all(
                                        color: badgeTone.withValues(
                                          alpha: 0.35,
                                        ),
                                      ),
                                    ),
                                    child: Text(
                                      loc.raqibFrameBadge,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontFamily: AppTypography.monoFont,
                                        fontSize: AppTypography.label,
                                        fontWeight: FontWeight.w700,
                                        color: badgeTone,
                                      ),
                                    ),
                                  );
                                  if (stackChrome) {
                                    return Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        hostGroup,
                                        const SizedBox(height: AppSpacing.xs),
                                        badge,
                                      ],
                                    );
                                  }
                                  return Row(
                                    children: [
                                      Expanded(child: hostGroup),
                                      const SizedBox(width: AppSpacing.sm),
                                      badge,
                                    ],
                                  );
                                },
                              ),
                            ),
                            RepaintBoundary(
                              child: AspectRatio(
                                aspectRatio: 1280 / 498,
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    const ColoredBox(
                                      color: AppColors.darkNight,
                                    ),
                                    AnimatedScale(
                                      scale: !reduce && _hovered ? 1.02 : 1.0,
                                      duration: reduce
                                          ? Duration.zero
                                          : AppMotion.chipHover,
                                      curve: AppMotion.easeOutSnappy,
                                      child: Hero(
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
                                    PositionedDirectional(
                                      end: AppSpacing.smd,
                                      bottom: AppSpacing.smd,
                                      child: IgnorePointer(
                                        child: AnimatedOpacity(
                                          opacity: active ? 1.0 : 0.0,
                                          duration: reduce
                                              ? Duration.zero
                                              : AppMotion.snap,
                                          curve: AppMotion.easeOutSnappy,
                                          child: Container(
                                            width: 36,
                                            height: 36,
                                            decoration: BoxDecoration(
                                              color: AppColors.darkNight
                                                  .withValues(alpha: 0.86),
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                color: AppColors.goldSoft
                                                    .withValues(alpha: 0.45),
                                              ),
                                              boxShadow:
                                                  AppElevation.floating(true),
                                            ),
                                            alignment: Alignment.center,
                                            child: const Icon(
                                              Icons.north_east_rounded,
                                              size: 16,
                                              color: AppColors.goldSoft,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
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
          ),
        ),
      ],
    );
  }
}
