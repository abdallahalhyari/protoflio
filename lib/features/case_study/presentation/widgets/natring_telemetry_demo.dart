import 'package:flutter/widgets.dart';
import 'package:profile/features/case_study/presentation/widgets/interactive_pipeline_trace.dart';

class NatRingTelemetryDemo extends StatelessWidget {
  const NatRingTelemetryDemo({super.key, this.initialShowNatRing = true});
  final bool initialShowNatRing;

  @override
  Widget build(BuildContext context) => InteractivePipelineTrace(
      initialShowNatRing ? StudyExample.ring : StudyExample.nfc);
}
