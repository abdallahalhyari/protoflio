import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/specular_spotlight.dart';

/// Index the reported 35% reduction without implying raw crash counts.
class CrashRateComparison extends StatelessWidget {
  const CrashRateComparison({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final isDark = context.isDarkMode;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    const baseline = 100;
    const reduction = 35;

    return SpecularSpotlight(
      borderRadius: AppRadius.card,
      tint: context.sequenceLine,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: context.cardGlass,
          gradient: isDark
              ? const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [AppColors.darkCardHover, AppColors.darkCard],
                  stops: [0.0, 0.55],
                )
              : null,
          borderRadius: BorderRadius.circular(AppRadius.card),
          border: Border.all(color: context.glassBorder),
          boxShadow:
              isDark ? AppElevation.floating(true) : AppElevation.subtle(false),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Container(
                  width: 2.5,
                  height: 20,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        context.accentText,
                        context.accentText.withValues(alpha: 0.25),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(AppRadius.xxs),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Semantics(
                    header: true,
                    child: Text(
                      loc.crashHeading,
                      style: TextStyle(
                        fontFamily: AppTypography.headingFamily(rtl: rtl),
                        color: context.onSurface,
                        fontWeight: rtl ? FontWeight.w600 : FontWeight.w400,
                        letterSpacing: rtl ? 0 : -0.35,
                        fontSize:
                            rtl ? AppTypography.title : AppTypography.title + 4,
                        height: 1.15,
                      ),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: context.sequenceLine
                        .withValues(alpha: isDark ? 0.14 : 0.10),
                    borderRadius: BorderRadius.circular(AppRadius.control - 2),
                    border: Border.all(
                      color: context.sequenceLine
                          .withValues(alpha: isDark ? 0.34 : 0.26),
                    ),
                  ),
                  child: Text(
                    '-$reduction%',
                    textDirection: TextDirection.ltr,
                    style: TextStyle(
                      fontFamily: AppTypography.monoFont,
                      fontSize: AppTypography.label,
                      fontWeight: FontWeight.w700,
                      color: context.sequenceLine,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              loc.crashBasis,
              style: TextStyle(
                color: context.mutedText,
                fontSize: AppTypography.body,
                height: 1.45,
              ),
            ),
            for (final (label, value, color, highlight) in [
              (loc.crashBefore, baseline, context.mutedText, false),
              (
                loc.crashAfter,
                baseline - reduction,
                context.sequenceLine,
                true
              ),
            ]) ...[
              const SizedBox(height: AppSpacing.md),
              MergeSemantics(
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        label,
                        style: TextStyle(
                          color:
                              highlight ? context.onSurface : context.mutedText,
                          fontSize: AppTypography.body,
                          fontWeight:
                              highlight ? FontWeight.w600 : FontWeight.w500,
                        ),
                      ),
                    ),
                    Text(
                      '$value',
                      style: TextStyle(
                        fontFamily: AppTypography.monoFont,
                        color: highlight
                            ? context.sequenceLine
                            : context.onSurface,
                        fontWeight: FontWeight.w700,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xs + 2),
              ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.xs),
                child: ColoredBox(
                  color: context.progressTrack,
                  child: TweenAnimationBuilder<double>(
                    tween: Tween<double>(
                      begin:
                          AppMedia.reduceMotion(context) ? value / baseline : 0,
                      end: value / baseline,
                    ),
                    duration: AppMedia.reduceMotion(context)
                        ? Duration.zero
                        : AppMotion.entry,
                    curve: AppMotion.easeOutSnappy,
                    builder: (_, factor, bar) => FractionallySizedBox(
                      alignment: AlignmentDirectional.centerStart,
                      widthFactor: factor,
                      child: bar,
                    ),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: color,
                        gradient: highlight
                            ? LinearGradient(
                                colors: [
                                  color.withValues(alpha: 0.78),
                                  color,
                                ],
                              )
                            : null,
                      ),
                      child: const SizedBox(height: 6),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
