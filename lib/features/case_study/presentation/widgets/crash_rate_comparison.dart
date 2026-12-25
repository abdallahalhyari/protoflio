import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/l10n/app_localizations.dart';

/// Index the reported 35% reduction without implying raw crash counts.
class CrashRateComparison extends StatelessWidget {
  const CrashRateComparison({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    const baseline = 100;
    const reduction = 35;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
          color: context.cardGlass,
          borderRadius: BorderRadius.circular(AppRadius.card)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Semantics(
            header: true,
            child: Text(loc.crashHeading,
                style: TextStyle(
                    color: context.onSurface,
                    fontWeight: FontWeight.w700,
                    fontSize: AppTypography.title))),
        const SizedBox(height: AppSpacing.xs),
        Text(loc.crashBasis,
            style: TextStyle(
                color: context.mutedText, fontSize: AppTypography.body)),
        for (final (label, value, color) in [
          (loc.crashBefore, baseline, context.mutedText),
          (loc.crashAfter, baseline - reduction, context.sequenceLine),
        ]) ...[
          const SizedBox(height: AppSpacing.smd),
          MergeSemantics(
              child: Row(children: [
            Expanded(
                child: Text(label, style: TextStyle(color: context.onSurface))),
            Text('$value',
                style: TextStyle(
                    color: context.onSurface, fontWeight: FontWeight.w700)),
          ])),
          const SizedBox(height: AppSpacing.xs),
          ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.xs),
              child: ColoredBox(
                  color: context.glassBorder,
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
                    child: ColoredBox(
                        color: color, child: const SizedBox(height: 10)),
                  ))),
        ]
      ]),
    );
  }
}
