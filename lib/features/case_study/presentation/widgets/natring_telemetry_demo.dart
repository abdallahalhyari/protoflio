import 'package:flutter/material.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/widgets/primary_button.dart';
import 'package:profile/shared/widgets/specular_spotlight.dart';

enum _TelemetryStage { stream, mapper, batch, bloc }

/// Interactive walkthrough of NatRing's BLE telemetry ingestion pipeline
/// (ADR-0001 single-writer 2s SQLCipher batching + ADR-0004 unified TelemetryBloc).
class NatRingTelemetryDemo extends StatefulWidget {
  const NatRingTelemetryDemo({super.key});

  @override
  State<NatRingTelemetryDemo> createState() => _NatRingTelemetryDemoState();
}

class _NatRingTelemetryDemoState extends State<NatRingTelemetryDemo> {
  _TelemetryStage _stage = _TelemetryStage.stream;

  static const _stages = [
    (
      _TelemetryStage.stream,
      '01',
      'BLE Burst',
      Icons.bluetooth_connected_rounded,
      'NatRing streams raw HR, SpO2, HRV, and 30s ECG frames over BLE GATT notifications.',
      'Step 1: Parse packets',
    ),
    (
      _TelemetryStage.mapper,
      '02',
      'TelemetryMapper',
      Icons.tune_rounded,
      'Typed metric processors validate packet checksums and normalize BleEventDto frames off the UI thread.',
      'Step 2: Buffer 2s batch',
    ),
    (
      _TelemetryStage.batch,
      '03',
      '2s SQLCipher Batch',
      Icons.storage_rounded,
      'VitalsIngestionService flushes buffered vitals in one atomic AES-256 SQLCipher write (ADR-0001), eliminating dual-write locks.',
      'Step 3: Emit to TelemetryBloc',
    ),
    (
      _TelemetryStage.bloc,
      '04',
      'Live 30s ECG UI',
      Icons.monitor_heart_rounded,
      'Unified TelemetryBloc (ADR-0004) pushes scoped BlocSelector updates to live ECG waveforms and FHIR/PDF exports.',
      'Replay pipeline',
    ),
  ];

  void _select(_TelemetryStage target) {
    if (_stage == target) return;
    SoundService.instance.playClick();
    setState(() => _stage = target);
  }

  void _advance() {
    SoundService.instance.playClick();
    final nextIndex = (_stage.index + 1) % _stages.length;
    if (nextIndex == 1) {
      Analytics.event('case_study_demo_start',
          params: {'study': 'nathealth_natring'});
    } else if (nextIndex == _stages.length - 1) {
      Analytics.event('case_study_demo_complete',
          params: {'study': 'nathealth_natring'});
    }
    setState(() => _stage = _TelemetryStage.values[nextIndex]);
  }

  @override
  Widget build(BuildContext context) {
    final reduce = AppMedia.reduceMotion(context);
    final isDark = context.isDarkMode;
    final (_, indexLabel, title, icon, detail, nextAction) =
        _stages[_stage.index];
    final progress = (_stage.index + 1) / _stages.length;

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
          child: Icon(icon, size: 16, color: context.sequenceLine),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Text(
            'Interactive trace · $indexLabel / 04 · $title',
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
      key: const Key('natring_demo_step_btn'),
      size: PrimaryButtonSize.sm,
      onPressed: _advance,
      icon: _stage == _TelemetryStage.bloc
          ? Icons.replay_rounded
          : Icons.play_arrow_rounded,
      label: nextAction,
    );

    return SpecularSpotlight(
      borderRadius: AppRadius.card,
      tint: context.sequenceLine,
      child: Container(
        key: const Key('natring_telemetry_demo'),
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
                for (final (stage, num, label, _, _, _) in _stages)
                  InkWell(
                    onTap: () => _select(stage),
                    borderRadius: BorderRadius.circular(AppRadius.control),
                    child: AnimatedContainer(
                      duration: reduce ? Duration.zero : AppMotion.snap,
                      curve: AppMotion.easeOutSnappy,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: stage == _stage
                            ? context.accentText.withValues(
                                alpha: isDark ? 0.16 : 0.10,
                              )
                            : context.tonalSurface,
                        borderRadius: BorderRadius.circular(AppRadius.control),
                        border: Border.all(
                          color: stage == _stage
                              ? context.accentText.withValues(alpha: 0.45)
                              : context.divider,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            num,
                            style: TextStyle(
                              fontFamily: AppTypography.monoFont,
                              fontSize: AppTypography.label,
                              fontWeight: FontWeight.w700,
                              color: stage == _stage
                                  ? context.accentText
                                  : context.mutedText,
                            ),
                          ),
                          const SizedBox(width: 5),
                          Flexible(
                            child: Text(
                              label,
                              style: TextStyle(
                                fontSize: AppTypography.label,
                                fontWeight: stage == _stage
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                color: stage == _stage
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
                  key: ValueKey<_TelemetryStage>(_stage),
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
                          detail,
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
