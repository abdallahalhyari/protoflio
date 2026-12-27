import 'package:flutter/material.dart';
import 'package:profile/features/projects/presentation/widgets/architecture_flow_diagram.dart';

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

  static const _stages = [
    FlowDiagramStage.single(
      FlowDiagramNode(
          'NatRing BLE\n(Sensor Stream)', Icons.bluetooth_connected_rounded),
    ),
    FlowDiagramStage.single(
      FlowDiagramNode('TelemetryMapper\n(Metric Parsers)', Icons.tune_rounded),
    ),
    FlowDiagramStage.single(
      FlowDiagramNode(
          '2s Batch Writer\n(SQLCipher ADR-1)', Icons.storage_rounded),
    ),
    FlowDiagramStage.single(
      FlowDiagramNode('TelemetryBloc\n(Unified ADR-4)', Icons.hub_rounded),
    ),
    FlowDiagramStage.single(
      FlowDiagramNode(
          'Live 30s ECG\n(& FHIR Export)', Icons.monitor_heart_rounded),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ArchitectureFlowDiagram(
      semanticsLabel: 'NatRing telemetry architecture: BLE smart ring sensor '
          'stream to TelemetryMapper metric parsers to 2-second batched '
          'SQLCipher single-writer storage to unified TelemetryBloc to live '
          '30-second ECG and FHIR export UI',
      title: 'NatRing BLE & TelemetryBloc pipeline',
      stages: _stages,
      isDesktop: isDesktop,
      isDark: isDark,
      showTitle: showTitle,
    );
  }
}
