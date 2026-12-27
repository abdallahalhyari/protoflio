import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:profile/core/config/profile_links.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/projects/presentation/widgets/showcase_window_frame.dart';
import 'package:profile/features/projects/presentation/widgets/work_tech_spec_strip.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/app_toast.dart';
import 'package:profile/shared/widgets/primary_button.dart';
import 'package:profile/shared/widgets/pulsing_dot.dart';
import 'package:profile/shared/widgets/retrying_asset_image.dart';
import 'package:profile/shared/widgets/secondary_button.dart';
import 'package:profile/shared/widgets/specular_spotlight.dart';
import 'package:url_launcher/url_launcher.dart';

/// A product preview, separate from the client case studies.
class FeaturedDemoCard extends StatefulWidget {
  const FeaturedDemoCard({super.key, required this.isDesktop});
  final bool isDesktop;

  @override
  State<FeaturedDemoCard> createState() => _FeaturedDemoCardState();
}

class _FeaturedDemoCardState extends State<FeaturedDemoCard> {
  bool _cardHovered = false;
  bool _cardFocused = false;

  static const _mizanStack = [
    'Flutter Web',
    'Dart',
    'Bilingual RTL / LTR',
    'JoFotara Mock',
  ];

  Future<void> _openUrl(String url, String kind) async {
    SoundService.instance.playClick();
    Analytics.event('featured_demo_click', params: {
      'project': 'jordan_erp_demo',
      'target': kind,
    });
    final uri = Uri.parse(url);
    try {
      if (await launchUrl(uri, mode: LaunchMode.externalApplication)) return;
    } catch (_) {}
    if (!mounted) return;
    AppToast.showGlass(
      context,
      status: ToastStatus.warn,
      message: AppLocalizations.of(context)!.projectOpenError(url),
    );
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
                key: const Key('featured_demo_jordan_erp'),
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
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              PulsingDot(color: context.statusPositive),
                              const SizedBox(width: 8),
                              Flexible(
                                child: Text(
                                  '${loc.demoLiveEyebrow}  ·  ${loc.demoSimulatedNote}',
                                  style: TextStyle(
                                    color: context.sequenceLine,
                                    fontSize: AppTypography.body,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Semantics(
                              header: true,
                              child: Text(loc.demoJordanErpTitle,
                                  style: TextStyle(
                                      fontFamily:
                                          AppTypography.headingFamily(rtl: rtl),
                                      color: context.onSurface,
                                      fontSize:
                                          rtl ? AppTypography.heading : 36,
                                      fontWeight: rtl
                                          ? FontWeight.w500
                                          : FontWeight.w400,
                                      letterSpacing: 0,
                                      height: rtl ? 1.24 : 1.12))),
                          const SizedBox(height: AppSpacing.sm),
                          Text(
                            loc.demoJordanErpDesc,
                            style: TextStyle(
                              color: context.mutedText,
                              fontSize: AppTypography.lead,
                              height: 1.55,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.smd),
                          const WorkTechSpecStrip(tags: _mizanStack),
                          const SizedBox(height: AppSpacing.md),
                          Wrap(
                            spacing: AppSpacing.sm,
                            runSpacing: AppSpacing.sm,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              PrimaryButton(
                                key: const Key('jordan_erp_launch_btn'),
                                label: loc.demoLaunchLive,
                                trailingIcon: Icons.open_in_new_rounded,
                                onPressed: () => _openUrl(
                                    ProfileLinks.jordanErpDemo, 'live_demo'),
                              ),
                              SecondaryButton(
                                key: const Key('jordan_erp_repo_btn'),
                                label: loc.demoSourceRepo,
                                icon: Icons.code_rounded,
                                onPressed: () => _openUrl(
                                    ProfileLinks.jordanErpRepo, 'github_repo'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    _DashboardPreview(
                      key: ValueKey(loc.localeName),
                      inset: inset,
                      onOpenDemo: () => _openUrl(
                          ProfileLinks.jordanErpDemo, 'live_preview_frame'),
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

class _DashboardPreview extends StatefulWidget {
  const _DashboardPreview({
    super.key,
    required this.inset,
    required this.onOpenDemo,
  });

  final double inset;
  final VoidCallback onOpenDemo;

  @override
  State<_DashboardPreview> createState() => _DashboardPreviewState();
}

class _DashboardPreviewState extends State<_DashboardPreview> {
  bool? _arabic;
  bool _keyboard = false;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final arabic = _arabic ?? loc.localeName == 'ar';
    final reduce = AppMedia.reduceMotion(context);
    final instant = _keyboard || reduce;

    Widget option(bool ar) {
      final selected = ar == arabic;
      final label = ar ? loc.demoPreviewAr : loc.demoPreviewEn;
      return MergeSemantics(
        child: Semantics(
          selected: selected,
          label: label,
          child: TextButton(
            key: ValueKey(ar ? 'preview_ar' : 'preview_en'),
            style: TextButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.control - 2),
              ),
              minimumSize: const Size(0, 44),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              backgroundColor:
                  selected ? context.cardGlass : Colors.transparent,
              foregroundColor:
                  selected ? context.accentText : context.mutedText,
              side: BorderSide(
                color: selected
                    ? context.accentText.withValues(alpha: 0.42)
                    : Colors.transparent,
              ),
              animationDuration: instant ? Duration.zero : AppMotion.micro,
            ),
            onPressed: () {
              if (selected) return;
              setState(() {
                _keyboard =
                    HardwareKeyboard.instance.logicalKeysPressed.isNotEmpty;
                _arabic = ar;
              });
            },
            child: ExcludeSemantics(
              child: Text(
                ar ? 'العربية' : 'English',
                style: TextStyle(
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Divider(height: 1, color: context.divider),
      ShowcaseSubheaderRow(
        inset: widget.inset,
        title: loc.demoDashboard,
        trailing: Container(
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            color: context.tonalSurface,
            borderRadius: BorderRadius.circular(AppRadius.control),
            border: Border.all(color: context.glassBorder),
          ),
          child: Wrap(
            spacing: 3,
            children: [option(false), option(true)],
          ),
        ),
      ),
      ShowcaseWindowFrame(
        inset: widget.inset,
        semanticsLabel: '${loc.demoDashboard} — ${loc.demoLaunchLive}',
        hostLabel: 'mizan-erp.web.app',
        badgeLabel: loc.workLiveDemoBadge,
        badgeTone: context.adaptiveAccentText(context.statusPositive),
        hoverScale: 1.015,
        onTap: widget.onOpenDemo,
        artwork: Stack(
          fit: StackFit.expand,
          children: [
            const RetryingAssetImage(
              'assets/images/projects/mizan_en.webp',
              fit: BoxFit.contain,
              cacheWidth: 960,
              gaplessPlayback: true,
              filterQuality: FilterQuality.high,
              excludeFromSemantics: true,
            ),
            AnimatedOpacity(
              key: const Key('preview_ar_layer'),
              opacity: arabic ? 1 : 0,
              duration: instant ? Duration.zero : AppMotion.chipHover,
              curve: AppMotion.easeOutSnappy,
              child: const RetryingAssetImage(
                'assets/images/projects/mizan_ar.webp',
                fit: BoxFit.contain,
                cacheWidth: 960,
                gaplessPlayback: true,
                filterQuality: FilterQuality.high,
                excludeFromSemantics: true,
              ),
            ),
          ],
        ),
      ),
    ]);
  }
}
