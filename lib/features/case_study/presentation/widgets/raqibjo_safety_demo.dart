import 'package:flutter/material.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/features/case_study/presentation/widgets/interactive_pipeline_trace.dart';

/// Interactive walkthrough of RaqibJo's real-time family safety loop:
/// foreground GPS service, map safety-radius check, FCM SOS fan-out, and
/// family chat / PeerJS WebRTC check-ins.
class RaqibJoSafetyDemo extends StatefulWidget {
  const RaqibJoSafetyDemo({super.key});

  @override
  State<RaqibJoSafetyDemo> createState() => _RaqibJoSafetyDemoState();
}

class _RaqibJoSafetyDemoState extends State<RaqibJoSafetyDemo> {
  int _stageIndex = 0;

  static const _stages = [
    PipelineTraceStage(
      indexLabel: '01',
      title: 'Foreground GPS',
      icon: Icons.my_location_rounded,
      detail:
          'LocationServices runs an Android foreground notification channel, collecting FusedLocationProvider coordinates and syncing child latitude and longitude under the linked parent node.',
      nextAction: 'Step 1: Check safety perimeter',
    ),
    PipelineTraceStage(
      indexLabel: '02',
      title: 'Safety Radius',
      icon: Icons.radar_rounded,
      detail:
          'MapsActivity plots family markers and a configurable Circle overlay, computing great-circle distance between parent and child coordinates whenever locations update.',
      nextAction: 'Step 2: Trigger SOS alert',
    ),
    PipelineTraceStage(
      indexLabel: '03',
      title: 'SOS & Breach FCM',
      icon: Icons.notifications_active_rounded,
      detail:
          'Either leaving the configured radius or pressing SOS in Help_Press resolves linked parent device tokens from Firebase Realtime Database and pushes a high-priority alert.',
      nextAction: 'Step 3: Open chat & call',
    ),
    PipelineTraceStage(
      indexLabel: '04',
      title: 'Chat & WebRTC',
      icon: Icons.video_call_rounded,
      detail:
          'Guardians respond immediately in ChatRoom (Realtime Database + Firebase Storage photos) or start an audio/video session via the embedded PeerJS WebRTC bridge.',
      nextAction: 'Replay safety loop',
    ),
  ];

  void _selectStage(int index) {
    if (_stageIndex == index) return;
    SoundService.instance.playClick();
    setState(() => _stageIndex = index);
  }

  void _advance() {
    SoundService.instance.playClick();
    final nextIndex = (_stageIndex + 1) % _stages.length;
    if (nextIndex == 1) {
      Analytics.event('case_study_demo_start', params: {'study': 'raqibjo'});
    } else if (nextIndex == _stages.length - 1) {
      Analytics.event('case_study_demo_complete', params: {'study': 'raqibjo'});
    }
    setState(() => _stageIndex = nextIndex);
  }

  @override
  Widget build(BuildContext context) {
    return InteractivePipelineTrace(
      key: const Key('raqibjo_safety_demo'),
      stages: _stages,
      activeIndex: _stageIndex,
      stepButtonKey: const Key('raqibjo_demo_step_btn'),
      onSelectStage: _selectStage,
      onAdvanceStage: _advance,
      replayIcon: _stageIndex == _stages.length - 1,
      liveRegionKeyValue: _stageIndex,
      headerBuilder: (stage, _) =>
          'Interactive safety flow · ${stage.indexLabel} · ${stage.title}',
    );
  }
}
