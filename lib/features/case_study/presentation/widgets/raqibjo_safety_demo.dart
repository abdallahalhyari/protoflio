import 'package:flutter/widgets.dart';
import 'package:profile/features/case_study/presentation/widgets/interactive_pipeline_trace.dart';

class RaqibJoSafetyDemo extends StatelessWidget {
  const RaqibJoSafetyDemo({super.key});

  @override
  Widget build(BuildContext context) =>
      const InteractivePipelineTrace(StudyExample.safety);
}
