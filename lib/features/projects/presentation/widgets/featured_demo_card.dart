import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show HardwareKeyboard;
import 'package:profile/core/config/profile_links.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/projects/presentation/widgets/showcase_window_frame.dart';
import 'package:profile/features/projects/presentation/widgets/work_tech_spec_strip.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/utils/external_url.dart';
import 'package:profile/shared/widgets/primary_button.dart';
import 'package:profile/shared/widgets/pulsing_dot.dart';
import 'package:profile/shared/widgets/retrying_asset_image.dart';
import 'package:profile/shared/widgets/viewport_ticker_gate.dart';
import 'package:profile/shared/widgets/secondary_button.dart';

/// A product preview, separate from the client case studies.
class FeaturedDemoCard extends StatelessWidget {
  const FeaturedDemoCard({super.key, required this.isDesktop});
  final bool isDesktop;

  static const _mizanStack = [
    'Flutter Web',
    'Dart',
    'Bilingual RTL / LTR',
    'JoFotara Mock',
  ];

  Future<void> _openUrl(
    BuildContext context,
    String url,
    String kind,
  ) =>
      openExternalUrl(
        context,
        url,
        analyticsEvent: 'featured_demo_click',
        analyticsParams: {
          'project': 'jordan_erp_demo',
          'target': kind,
        },
      );

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final inset = isDesktop ? AppSpacing.lg : AppSpacing.md;
    return ShowcaseFeatureShell(
      cardKey: const Key('featured_demo_jordan_erp'),
      isDesktop: isDesktop,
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
                    ViewportTickerGate(
                      child: PulsingDot(color: context.statusPositive),
                    ),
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
                  headingLevel: 3,
                  child: Text(
                    loc.demoJordanErpTitle,
                    style: TextStyle(
                      fontFamily: AppTypography.headingFamily(rtl: rtl),
                      color: context.onSurface,
                      fontSize: rtl
                          ? AppTypography.heading
                          : AppTypography.projectTitle + 4,
                      fontWeight: rtl ? FontWeight.w500 : FontWeight.w400,
                      letterSpacing: 0,
                      height: rtl ? 1.24 : 1.12,
                    ),
                  ),
                ),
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
                          context, ProfileLinks.jordanErpDemo, 'live_demo'),
                    ),
                    SecondaryButton(
                      key: const Key('jordan_erp_repo_btn'),
                      label: loc.demoSourceRepo,
                      icon: Icons.code_rounded,
                      onPressed: () => _openUrl(
                          context, ProfileLinks.jordanErpRepo, 'github_repo'),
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
                context, ProfileLinks.jordanErpDemo, 'live_preview_frame'),
          ),
        ],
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
              tapTargetSize: MaterialTapTargetSize.padded,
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
        stackLargeMobileChrome:
            MediaQuery.sizeOf(context).width < AppBreakpoints.tablet &&
                MediaQuery.textScalerOf(context).scale(16) > 22,
        onTap: widget.onOpenDemo,
        artwork: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          child: Stack(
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
                child: arabic || _arabic != null
                    ? const RetryingAssetImage(
                        'assets/images/projects/mizan_ar.webp',
                        fit: BoxFit.contain,
                        cacheWidth: 960,
                        gaplessPlayback: true,
                        filterQuality: FilterQuality.high,
                        excludeFromSemantics: true,
                      )
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      ),
    ]);
  }
}
