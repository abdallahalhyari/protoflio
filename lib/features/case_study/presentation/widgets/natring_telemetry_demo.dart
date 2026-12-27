import 'package:flutter/material.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/features/case_study/presentation/widgets/interactive_pipeline_trace.dart';

enum _PipelineMode { nfcGate, natRing }

/// Interactive walkthrough of NatHealth hardware pipelines:
/// - E-Health Gate: ISO-7816-4 NFC APDU -> Android Keystore / Secure Enclave JWT -> HTTPS claim dispatch
/// - NatRing: BLE telemetry -> TelemetryMapper -> 2s SQLCipher batch (ADR-0001) -> TelemetryBloc (ADR-0004)
class NatRingTelemetryDemo extends StatefulWidget {
  const NatRingTelemetryDemo({super.key, this.initialShowNatRing = true});

  final bool initialShowNatRing;

  @override
  State<NatRingTelemetryDemo> createState() => _NatRingTelemetryDemoState();
}

class _NatRingTelemetryDemoState extends State<NatRingTelemetryDemo> {
  late _PipelineMode _mode =
      widget.initialShowNatRing ? _PipelineMode.natRing : _PipelineMode.nfcGate;
  int _stageIndex = 0;

  static const _nfcStages = [
    PipelineTraceStage(
      indexLabel: '01',
      title: 'NFC Tap',
      icon: Icons.contactless_rounded,
      detail:
          'Native Android Kotlin and iOS Swift channels initiate ISO-7816-4 card discovery behind a unified NFCCardReader bridge.',
      nextAction: 'Step 1: Exchange APDUs',
    ),
    PipelineTraceStage(
      indexLabel: '02',
      title: 'APDU Sequence',
      icon: Icons.memory_rounded,
      detail:
          'Thread-safe SELECT AID, VERIFY PIN, and READ BINARY commands extract signed card records with timeout and pull-away recovery.',
      nextAction: 'Step 2: Sign with Keystore',
    ),
    PipelineTraceStage(
      indexLabel: '03',
      title: 'Hardware JWT',
      icon: Icons.vpn_key_rounded,
      detail:
          'Private keys in Android Keystore and iOS Secure Enclave cryptographically sign each read into a device-bound JWT.',
      nextAction: 'Step 3: Dispatch claim',
    ),
    PipelineTraceStage(
      indexLabel: '04',
      title: 'Claim Dispatch',
      icon: Icons.verified_user_rounded,
      detail:
          'Signed payloads dispatch over HTTPS into diagnosis, pharmacy, prescription, lab, radiology, and claims inquiry workflows.',
      nextAction: 'Replay pipeline',
    ),
  ];

  static const _ringStages = [
    PipelineTraceStage(
      indexLabel: '01',
      title: 'BLE Burst',
      icon: Icons.bluetooth_connected_rounded,
      detail:
          'NatRing streams raw HR, SpO2, HRV, and 30s ECG frames over BLE GATT notifications.',
      nextAction: 'Step 1: Parse packets',
    ),
    PipelineTraceStage(
      indexLabel: '02',
      title: 'TelemetryMapper',
      icon: Icons.tune_rounded,
      detail:
          'Typed metric processors validate packet checksums and normalize BleEventDto frames off the UI thread.',
      nextAction: 'Step 2: Buffer 2s batch',
    ),
    PipelineTraceStage(
      indexLabel: '03',
      title: '2s SQLCipher Batch',
      icon: Icons.storage_rounded,
      detail:
          'VitalsIngestionService flushes buffered vitals in one atomic AES-256 SQLCipher write (ADR-0001), eliminating dual-write locks.',
      nextAction: 'Step 3: Emit to TelemetryBloc',
    ),
    PipelineTraceStage(
      indexLabel: '04',
      title: 'Live 30s ECG UI',
      icon: Icons.monitor_heart_rounded,
      detail:
          'Unified TelemetryBloc (ADR-0004) pushes scoped BlocSelector updates to live ECG waveforms and FHIR/PDF exports.',
      nextAction: 'Replay pipeline',
    ),
  ];

  List<PipelineTraceStage> get _stages =>
      _mode == _PipelineMode.nfcGate ? _nfcStages : _ringStages;

  void _switchMode(_PipelineMode next) {
    if (_mode == next) return;
    SoundService.instance.playSelection();
    setState(() {
      _mode = next;
      _stageIndex = 0;
    });
  }

  void _selectStage(int index) {
    if (_stageIndex == index) return;
    SoundService.instance.playClick();
    setState(() => _stageIndex = index);
  }

  void _advance() {
    SoundService.instance.playClick();
    final nextIndex = (_stageIndex + 1) % _stages.length;
    if (nextIndex == 1) {
      Analytics.event('case_study_demo_start', params: {
        'study': _mode == _PipelineMode.nfcGate
            ? 'nathealth_nfc'
            : 'nathealth_natring',
      });
    } else if (nextIndex == _stages.length - 1) {
      Analytics.event('case_study_demo_complete', params: {
        'study': _mode == _PipelineMode.nfcGate
            ? 'nathealth_nfc'
            : 'nathealth_natring',
      });
    }
    setState(() => _stageIndex = nextIndex);
  }

  @override
  Widget build(BuildContext context) {
    final stages = _stages;
    return InteractivePipelineTrace(
      key: const Key('natring_telemetry_demo'),
      stages: stages,
      activeIndex: _stageIndex,
      stepButtonKey: const Key('natring_demo_step_btn'),
      onSelectStage: _selectStage,
      onAdvanceStage: _advance,
      replayIcon: _stageIndex == stages.length - 1,
      liveRegionKeyValue: '${_mode.name}_$_stageIndex',
      headerBuilder: (stage, total) =>
          'Interactive trace · ${stage.indexLabel} / 0$total · ${stage.title}',
      modeOptions: [
        PipelineModeOption(
          label: 'E-Health Gate · NFC APDU',
          selected: _mode == _PipelineMode.nfcGate,
          onTap: () => _switchMode(_PipelineMode.nfcGate),
        ),
        PipelineModeOption(
          label: 'NatRing · BLE Telemetry',
          selected: _mode == _PipelineMode.natRing,
          onTap: () => _switchMode(_PipelineMode.natRing),
        ),
      ],
    );
  }
}
