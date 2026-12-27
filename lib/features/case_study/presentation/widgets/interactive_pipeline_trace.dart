import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/widgets/primary_button.dart';
import 'package:profile/shared/widgets/specular_spotlight.dart';

/// Descriptor for a single interactive stage inside [InteractivePipelineTrace].
@immutable
class PipelineTraceStage {
  const PipelineTraceStage({
    required this.indexLabel,
    required this.title,
    required this.icon,
    required this.detail,
    required this.nextAction,
  });

  final String indexLabel;
  final String title;
  final IconData icon;
  final String detail;
  final String nextAction;
}

/// Optional pipeline-mode toggle button rendered at the top of
/// [InteractivePipelineTrace] (used when one study switches across two flows).
@immutable
class PipelineModeOption {
  const PipelineModeOption({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
}

/// Shared interactive step-through architecture walkthrough card used by
/// case studies to demonstrate hardware, security, or telemetry pipelines.
class InteractivePipelineTrace extends StatelessWidget {
  const InteractivePipelineTrace({
    super.key,
    required this.stages,
    required this.activeIndex,
    required this.stepButtonKey,
    required this.onSelectStage,
    required this.onAdvanceStage,
    required this.headerBuilder,
    required this.replayIcon,
    required this.liveRegionKeyValue,
    this.modeOptions = const [],
  });

  final List<PipelineTraceStage> stages;
  final int activeIndex;
  final Key stepButtonKey;
  final ValueChanged<int> onSelectStage;
  final VoidCallback onAdvanceStage;
  final String Function(PipelineTraceStage stage, int total) headerBuilder;
  final bool replayIcon;
  final Object liveRegionKeyValue;
  final List<PipelineModeOption> modeOptions;

  @override
  Widget build(BuildContext context) {
    final reduce = AppMedia.reduceMotion(context);
    final isDark = context.isDarkMode;
    final active = stages[activeIndex];
    final progress = (activeIndex + 1) / stages.length;

    final header = Row(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: context.sequenceLine.withValues(alpha: isDark ? 0.14 : 0.10),
            shape: BoxShape.circle,
            border: Border.all(
              color:
                  context.sequenceLine.withValues(alpha: isDark ? 0.32 : 0.24),
            ),
          ),
          alignment: Alignment.center,
          child: Icon(active.icon, size: 16, color: context.sequenceLine),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Text(
            headerBuilder(active, stages.length),
            style: TextStyle(
              fontFamily: AppTypography.monoFont,
              fontSize: AppTypography.caption,
              fontWeight: FontWeight.w700,
              color: context.onSurface,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
      ],
    );

    final actionButton = PrimaryButton(
      key: stepButtonKey,
      size: PrimaryButtonSize.sm,
      onPressed: onAdvanceStage,
      icon: replayIcon ? Icons.replay_rounded : Icons.play_arrow_rounded,
      label: active.nextAction,
    );

    return SpecularSpotlight(
      borderRadius: AppRadius.card,
      tint: context.sequenceLine,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md + 2),
        decoration: BoxDecoration(
          color: context.cardGlass,
          gradient: isDark
              ? const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [AppColors.darkCardHover, AppColors.darkCard],
                  stops: [0.0, 0.5],
                )
              : null,
          borderRadius: BorderRadius.circular(AppRadius.card),
          border: Border.all(color: context.glassBorderStrong),
          boxShadow:
              isDark ? AppElevation.floating(true) : AppElevation.subtle(false),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (modeOptions.isNotEmpty) ...[
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final option in modeOptions)
                    InkWell(
                      onTap: option.onTap,
                      borderRadius: BorderRadius.circular(AppRadius.control),
                      child: AnimatedContainer(
                        duration: reduce ? Duration.zero : AppMotion.micro,
                        curve: AppMotion.easeOutSnappy,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: option.selected
                              ? context.accentText.withValues(
                                  alpha: isDark ? 0.16 : 0.10,
                                )
                              : context.tonalSurface,
                          borderRadius:
                              BorderRadius.circular(AppRadius.control),
                          border: Border.all(
                            color: option.selected
                                ? context.accentText.withValues(alpha: 0.45)
                                : context.glassBorder,
                          ),
                        ),
                        child: Text(
                          option.label,
                          style: TextStyle(
                            fontFamily: AppTypography.monoFont,
                            fontSize: AppTypography.label,
                            fontWeight: option.selected
                                ? FontWeight.w700
                                : FontWeight.w500,
                            color: option.selected
                                ? context.onSurface
                                : context.mutedText,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm + 2),
            ],
            LayoutBuilder(
              builder: (context, constraints) {
                final inline = constraints.maxWidth >= 560 &&
                    MediaQuery.textScalerOf(context).scale(14) <= 18;
                if (inline) {
                  return Row(
                    children: [
                      Expanded(child: header),
                      const SizedBox(width: AppSpacing.sm),
                      actionButton,
                    ],
                  );
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    header,
                    const SizedBox(height: AppSpacing.sm),
                    actionButton,
                  ],
                );
              },
            ),
            const SizedBox(height: AppSpacing.sm + 2),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (var i = 0; i < stages.length; i++)
                  InkWell(
                    onTap: () => onSelectStage(i),
                    borderRadius: BorderRadius.circular(AppRadius.control),
                    child: AnimatedContainer(
                      duration: reduce ? Duration.zero : AppMotion.snap,
                      curve: AppMotion.easeOutSnappy,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: i == activeIndex
                            ? context.accentText.withValues(
                                alpha: isDark ? 0.16 : 0.10,
                              )
                            : context.tonalSurface,
                        borderRadius: BorderRadius.circular(AppRadius.control),
                        border: Border.all(
                          color: i == activeIndex
                              ? context.accentText.withValues(alpha: 0.45)
                              : context.divider,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            stages[i].indexLabel,
                            style: TextStyle(
                              fontFamily: AppTypography.monoFont,
                              fontSize: AppTypography.label,
                              fontWeight: FontWeight.w700,
                              color: i == activeIndex
                                  ? context.accentText
                                  : context.mutedText,
                            ),
                          ),
                          const SizedBox(width: 5),
                          Flexible(
                            child: Text(
                              stages[i].title,
                              style: TextStyle(
                                fontSize: AppTypography.label,
                                fontWeight: i == activeIndex
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                color: i == activeIndex
                                    ? context.onSurface
                                    : context.mutedText,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm + 2),
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.xs),
              child: ColoredBox(
                color: context.progressTrack,
                child: TweenAnimationBuilder<double>(
                  tween: Tween<double>(end: progress),
                  duration: reduce ? Duration.zero : AppMotion.snap,
                  curve: AppMotion.easeOutSnappy,
                  builder: (_, factor, bar) => FractionallySizedBox(
                    alignment: AlignmentDirectional.centerStart,
                    widthFactor: factor,
                    child: bar,
                  ),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: context.accentText,
                      gradient: isDark
                          ? const LinearGradient(
                              colors: [AppColors.gold, AppColors.goldSoft],
                            )
                          : null,
                    ),
                    child: const SizedBox(height: 2.5),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.smd),
            Semantics(
              liveRegion: true,
              child: AnimatedSwitcher(
                duration: reduce ? AppMotion.reducedFade : AppMotion.snap,
                switchInCurve: AppMotion.easeOutSnappy,
                switchOutCurve: AppMotion.easeOutSnappy,
                child: IntrinsicHeight(
                  key: ValueKey<Object>(liveRegionKeyValue),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        width: 2.5,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(AppRadius.xxs),
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              context.sequenceLine,
                              context.sequenceLine.withValues(alpha: 0.25),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(
                          active.detail,
                          style: TextStyle(
                            fontSize: AppTypography.body,
                            height: 1.5,
                            color: context.mutedText,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
