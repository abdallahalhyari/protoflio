import 'package:flutter/material.dart';
import 'package:profile/features/projects/presentation/widgets/architecture_flow_diagram.dart';

/// The NatHealth system as a flow: NFC hardware, the native Kotlin APDU
/// channel, the Flutter UI, background WorkManager sync and encrypted cache
/// side by side, then the TPA backend.
class NfcArchitectureDiagram extends StatelessWidget {
  final bool isDesktop;
  final bool isDark;

  /// Off where a heading above already names the diagram (case studies).
  final bool showTitle;

  const NfcArchitectureDiagram({
    super.key,
    required this.isDesktop,
    required this.isDark,
    this.showTitle = true,
  });

  static const _stages = [
    FlowDiagramStage.single(
      FlowDiagramNode('NFC Hardware\n(ISO-7816)', Icons.nfc_rounded),
    ),
    FlowDiagramStage.single(
      FlowDiagramNode('Native Kotlin\nAPDU Channel', Icons.android_rounded),
    ),
    FlowDiagramStage.single(
      FlowDiagramNode('Flutter UI\n(Clean Arch)', Icons.layers_rounded),
    ),
    FlowDiagramStage.branch(
      FlowDiagramNode('WorkManager\n(Background Sync)', Icons.sync_rounded),
      FlowDiagramNode('SQLCipher DB\n(Encrypted Cache)', Icons.storage_rounded),
    ),
    FlowDiagramStage.single(
      FlowDiagramNode('TPA Backend\n(REST API)', Icons.cloud_done_rounded),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ArchitectureFlowDiagram(
      semanticsLabel: 'NatHealth architecture: NFC hardware to native Kotlin '
          'APDU channel to Flutter UI, then WorkManager background sync and '
          'encrypted SQLCipher cache, to the TPA backend',
      title: 'System architecture topology',
      stages: _stages,
      isDesktop: isDesktop,
      isDark: isDark,
      showTitle: showTitle,
    );
  }
}
