import 'package:flutter/material.dart';

import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/widgets/directional_icon.dart';
import 'package:profile/shared/widgets/specular_spotlight.dart';

/// NatRing biometric telemetry pipeline: BLE smart-ring packets flow through
/// typed TelemetryMapper processors into a single-writer 2s-batched SQLCipher
/// ingestion service (ADR-0001), unified under TelemetryBloc (ADR-0004) to
/// drive live 30-second ECG waveforms and vitals without frame drops.
class NatRingTelemetryDiagram extends StatelessWidget {
  const NatRingTelemetryDiagram({
    super.key,
    required this.isDesktop,
    required this.isDark,
    this.showTitle = true,
  });

  final bool isDesktop;
  final bool isDark;
  final bool showTitle;

  static const double _rowMinWidth = 640;

  static const _ring = (
    'NatRing BLE\n(Sensor Stream)',
    Icons.bluetooth_connected_rounded,
  );
  static const _mapper = (
    'TelemetryMapper\n(Metric Parsers)',
    Icons.tune_rounded,
  );
  static const _ingest = (
    '2s Batch Writer\n(SQLCipher ADR-1)',
    Icons.storage_rounded,
  );
  static const _bloc = (
    'TelemetryBloc\n(Unified ADR-4)',
    Icons.hub_rounded,
  );
  static const _ui = (
    'Live 30s ECG\n(& FHIR Export)',
    Icons.monitor_heart_rounded,
  );

  @override
  Widget build(BuildContext context) {
    final line = isDark ? AppColors.tealLight : AppColors.tealDeep;

    return Semantics(
      container: true,
      label: 'NatRing telemetry architecture: BLE smart ring sensor stream to '
          'TelemetryMapper metric parsers to 2-second batched SQLCipher '
          'single-writer storage to unified TelemetryBloc to live 30-second '
          'ECG and FHIR export UI',
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: SpecularSpotlight(
          borderRadius: AppRadius.card,
          tint: line,
          child: Container(
            padding:
                EdgeInsets.all(isDesktop ? AppSpacing.md + 2 : AppSpacing.smd),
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
              border: Border.all(color: context.glassBorder),
              boxShadow: isDark
                  ? AppElevation.floating(true)
                  : AppElevation.subtle(false),
            ),
            child: ExcludeSemantics(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (showTitle) ...[
                    Row(
                      children: [
                        Container(
                          width: 3,
                          height: 13,
                          decoration: BoxDecoration(
                            color: context.accentText,
                            borderRadius: BorderRadius.circular(AppRadius.xxs),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'NatRing BLE & TelemetryBloc pipeline',
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: AppTypography.monoFont,
                              color: context.accentText,
                              fontSize: AppTypography.label,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.6,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                  ],
                  LayoutBuilder(
                    builder: (context, c) => c.maxWidth >= _rowMinWidth
                        ? _row(context, line)
                        : _column(context, line),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _row(BuildContext context, Color line) {
    Widget arrow() => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: DirIcon(Icons.arrow_forward_rounded, size: 16, color: line),
        );
    return Row(
      children: [
        Expanded(child: _node(context, _ring, line)),
        arrow(),
        Expanded(child: _node(context, _mapper, line)),
        arrow(),
        Expanded(child: _node(context, _ingest, line)),
        arrow(),
        Expanded(child: _node(context, _bloc, line)),
        arrow(),
        Expanded(child: _node(context, _ui, line)),
      ],
    );
  }

  Widget _column(BuildContext context, Color line) {
    Widget arrow() => Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Icon(Icons.arrow_downward_rounded, size: 16, color: line),
        );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _node(context, _ring, line, inline: true),
        arrow(),
        _node(context, _mapper, line, inline: true),
        arrow(),
        _node(context, _ingest, line, inline: true),
        arrow(),
        _node(context, _bloc, line, inline: true),
        arrow(),
        _node(context, _ui, line, inline: true),
      ],
    );
  }

  Widget _node(
    BuildContext context,
    (String, IconData) node,
    Color line, {
    bool inline = false,
  }) {
    final (label, icon) = node;
    final text = Text(
      label,
      textAlign: inline ? TextAlign.start : TextAlign.center,
      style: TextStyle(
        fontSize: AppTypography.label,
        fontWeight: FontWeight.w600,
        color: context.onSurface.withValues(alpha: 0.85),
        height: 1.3,
      ),
    );
    final iconWell = Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        color: line.withValues(alpha: isDark ? 0.14 : 0.10),
        shape: BoxShape.circle,
        border: Border.all(
          color: line.withValues(alpha: isDark ? 0.28 : 0.22),
        ),
      ),
      alignment: Alignment.center,
      child: Icon(icon, size: 15, color: line),
    );
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withValues(alpha: 0.035)
            : AppColors.paper.withValues(alpha: 0.75),
        borderRadius: BorderRadius.circular(AppRadius.smd),
        border: Border.all(color: context.glassBorder),
      ),
      child: inline
          ? Row(
              children: [
                iconWell,
                const SizedBox(width: AppSpacing.sm),
                Expanded(child: text),
              ],
            )
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                iconWell,
                const SizedBox(height: 6),
                text,
              ],
            ),
    );
  }
}
