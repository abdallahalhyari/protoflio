import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:profile/core/config/profile_links.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/app_toast.dart';
import 'package:profile/shared/widgets/primary_button.dart';
import 'package:profile/shared/widgets/pulsing_dot.dart';
import 'package:profile/shared/widgets/retrying_asset_image.dart';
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
    final inset = widget.isDesktop ? AppSpacing.lg : AppSpacing.md;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.control),
    );
    return Semantics(
      container: true,
      explicitChildNodes: true,
      child: SpecularSpotlight(
        tint: context.sequenceLine,
        child: Container(
          key: const Key('featured_demo_jordan_erp'),
          decoration: BoxDecoration(
            color: context.cardGlass,
            gradient: context.isDarkMode
                ? const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [AppColors.darkCardHover, AppColors.darkCard],
                    stops: [0.0, 0.45],
                  )
                : null,
            borderRadius: BorderRadius.circular(AppRadius.container),
            boxShadow: context.isDarkMode
                ? AppElevation.floating(true)
                : AppElevation.subtle(false),
          ),
          foregroundDecoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.container),
            border: Border.all(color: context.glassBorder),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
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
                                fontSize: rtl ? AppTypography.heading : 36,
                                fontWeight:
                                    rtl ? FontWeight.w500 : FontWeight.w400,
                                letterSpacing: rtl ? 0 : -0.5,
                                height: rtl ? 1.22 : 1.08))),
                    const SizedBox(height: AppSpacing.sm),
                    Text(loc.demoJordanErpDesc,
                        style: TextStyle(
                            color: context.mutedText,
                            fontSize: AppTypography.lead,
                            height: 1.45)),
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
                          onPressed: () =>
                              _openUrl(ProfileLinks.jordanErpDemo, 'live_demo'),
                        ),
                        OutlinedButton.icon(
                          key: const Key('jordan_erp_repo_btn'),
                          onPressed: () => _openUrl(
                              ProfileLinks.jordanErpRepo, 'github_repo'),
                          icon: Icon(
                            Icons.code_rounded,
                            size: 18,
                            color: context.mutedText,
                          ),
                          label: Text(loc.demoSourceRepo),
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size(0, 48),
                            padding: const EdgeInsets.symmetric(horizontal: 18),
                            backgroundColor: context.tonalSurface,
                            foregroundColor: context.onSurface,
                            side: BorderSide(color: context.glassBorderStrong),
                            shape: shape,
                            textStyle: const TextStyle(
                              fontSize: AppTypography.body,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              _DashboardPreview(key: ValueKey(loc.localeName), inset: inset),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashboardPreview extends StatefulWidget {
  const _DashboardPreview({super.key, required this.inset});
  final double inset;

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
    final instant = _keyboard || AppMedia.reduceMotion(context);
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
      Padding(
        padding: EdgeInsets.symmetric(
            horizontal: widget.inset, vertical: AppSpacing.sm),
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.xs,
          children: [
            Text(loc.demoDashboard,
                style: TextStyle(
                    color: context.onSurface,
                    fontSize: AppTypography.body,
                    fontWeight: FontWeight.w600)),
            Container(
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
          ],
        ),
      ),
      // Both images have the same pixel bounds. One retargetable opacity
      // transition keeps rapid toggles in sync with the language control.
      ExcludeSemantics(
          child: Padding(
        padding: EdgeInsets.fromLTRB(
            widget.inset, AppSpacing.xs, widget.inset, widget.inset),
        child: RepaintBoundary(
            child: ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.control),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.darkNight,
              borderRadius: BorderRadius.circular(AppRadius.control),
            ),
            foregroundDecoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.control),
              border: Border.all(color: context.glassBorderStrong),
            ),
            child: AspectRatio(
              aspectRatio: 1280 / 498,
              child: Stack(fit: StackFit.expand, children: [
                const RetryingAssetImage('assets/images/projects/mizan_en.webp',
                    fit: BoxFit.contain),
                AnimatedOpacity(
                  key: const Key('preview_ar_layer'),
                  opacity: arabic ? 1 : 0,
                  duration: instant ? Duration.zero : AppMotion.chipHover,
                  curve: AppMotion.easeOutSnappy,
                  child: const RetryingAssetImage(
                      'assets/images/projects/mizan_ar.webp',
                      fit: BoxFit.contain),
                ),
              ]),
            ),
          ),
        )),
      )),
    ]);
  }
}
