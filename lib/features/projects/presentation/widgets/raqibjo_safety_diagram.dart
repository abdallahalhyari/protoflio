import 'package:flutter/material.dart';
import 'package:profile/features/projects/presentation/widgets/architecture_flow_diagram.dart';

/// Architecture flow for the RaqibJo Android graduation project: foreground GPS
/// collection into Firebase Realtime Database, safety-radius distance evaluation
/// on Google Maps, one-tap SOS FCM fan-out, and family chat / PeerJS WebRTC calls.
class RaqibJoSafetyDiagram extends StatelessWidget {
  final bool isDesktop;
  final bool isDark;
  final bool showTitle;

  const RaqibJoSafetyDiagram({
    super.key,
    required this.isDesktop,
    required this.isDark,
    this.showTitle = true,
  });

  static const _stages = [
    FlowDiagramStage.single(
      FlowDiagramNode(
          'FusedLocation\n(Foreground Service)', Icons.my_location_rounded),
    ),
    FlowDiagramStage.single(
      FlowDiagramNode('Firebase RTDB\n(Live Coordinates)', Icons.sync_rounded),
    ),
    FlowDiagramStage.single(
      FlowDiagramNode('Maps Perimeter\n(Safety Radius)', Icons.radar_rounded),
    ),
    FlowDiagramStage.branch(
      FlowDiagramNode('FCM Broadcast\n(SOS & Boundary)',
          Icons.notifications_active_rounded),
      FlowDiagramNode(
          'PeerJS WebRTC\n(Chat & Video Call)', Icons.video_call_rounded),
      forkIncomingArrow: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ArchitectureFlowDiagram(
      semanticsLabel: 'RaqibJo architecture: foreground FusedLocation service '
          'to Firebase Realtime Database, to Google Maps safety perimeter, '
          'branching into FCM SOS boundary alerts and PeerJS WebRTC family '
          'calls',
      title: 'RaqibJo real-time safety & telemetry flow',
      stages: _stages,
      isDesktop: isDesktop,
      isDark: isDark,
      showTitle: showTitle,
    );
  }
}
