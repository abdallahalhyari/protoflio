import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/directional_icon.dart';

part 'study_illustration.dart';
part 'study_illustration_scenes.dart';
part 'study_trace_controls.dart';
part 'study_trace_content.dart';

typedef _Step = (IconData, String, String);

enum StudyExample {
  nfc('nathealth_nfc'),
  ring('nathealth_natring'),
  safety('raqibjo'),
  record('eskadenia'),
  photo('solutions'),
  order('fais');

  const StudyExample(this.study);
  final String study;
}

/// One short, user-controlled example of the system in this article.
class InteractivePipelineTrace extends StatefulWidget {
  const InteractivePipelineTrace(this.example, {super.key});
  final StudyExample example;

  @override
  State<InteractivePipelineTrace> createState() =>
      _InteractivePipelineTraceState();
}

class _InteractivePipelineTraceState extends State<InteractivePipelineTrace>
    with AutomaticKeepAliveClientMixin {
  late StudyExample _example = widget.example;
  int _index = 0;
  bool _keyboard = false;
  @override
  bool get wantKeepAlive => _index != 0 || _example != widget.example;

  void _select(int next, int total) {
    if (next == _index) return;
    SoundService.instance.playClick();
    final params = {'study': _example.study};
    if (_index == 0) Analytics.event('case_study_demo_start', params: params);
    if (next == total - 1) {
      Analytics.event('case_study_demo_complete', params: params);
    }
    setState(() {
      _keyboard = HardwareKeyboard.instance.logicalKeysPressed.isNotEmpty;
      _index = next;
    });
    updateKeepAlive();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final l = AppLocalizations.of(context)!;
    final (title, steps) = _example._content(l);
    final total = steps.length;
    final duration = AppMedia.reduceMotion(context) || _keyboard
        ? Duration.zero
        : AppMotion.sm;
    final example = _example;
    final hasModes =
        example == StudyExample.nfc || example == StudyExample.ring;
    final id = hasModes ? 'natring' : example.study;
    final picture = ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.card),
      child: ColoredBox(
        color: AppColors.darkNight,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned.fill(
              child: RepaintBoundary(
                child: TweenAnimationBuilder<double>(
                  key: ValueKey(example),
                  tween: Tween(end: _index.toDouble()),
                  curve: AppMotion.easeOutSnappy,
                  duration: duration,
                  builder: (_, stage, __) => CustomPaint(
                    painter: _StudyIllustration(example, stage),
                  ),
                ),
              ),
            ),
            PositionedDirectional(
              top: 10,
              start: 12,
              end: 12,
              child: Text(l.demoSimulatedNote,
                  style: const TextStyle(
                      fontSize: AppTypography.label, color: AppColors.ivory)),
            ),
          ],
        ),
      ),
    );
    final controls = _PipelineTraceControls(
      id: id,
      title: title,
      steps: steps,
      index: _index,
      l10n: l,
      onSelect: (next) => _select(next, total),
    );
    final modePicker = _StudyModePicker(
      selectedExample: example,
      l10n: l,
      onSelect: (mode) {
        if (_example == mode) return;
        SoundService.instance.playSelection();
        setState(() {
          _example = mode;
          _index = 0;
        });
        updateKeepAlive();
      },
    );
    final split = MediaQuery.sizeOf(context).width >= 850 &&
        MediaQuery.textScalerOf(context).scale(16) <= 21;
    return DecoratedBox(
      key: Key(switch (example) {
        StudyExample.ring || StudyExample.nfc => 'natring_telemetry_demo',
        StudyExample.safety => 'raqibjo_safety_demo',
        _ => '${id}_demo',
      }),
      decoration: BoxDecoration(
        color: context.cardGlass,
        borderRadius: BorderRadius.circular(AppRadius.container),
        border: Border.all(color: context.glassBorderStrong),
      ),
      child: Padding(
        padding: EdgeInsets.all(split ? AppSpacing.lg : AppSpacing.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (hasModes) ...[
              modePicker,
              const SizedBox(height: AppSpacing.md)
            ],
            split
                ? Row(children: [
                    Expanded(child: SizedBox(height: 272, child: picture)),
                    const SizedBox(width: AppSpacing.lg),
                    Expanded(child: controls),
                  ])
                : Column(mainAxisSize: MainAxisSize.min, children: [
                    SizedBox(
                        height: MediaQuery.textScalerOf(context).scale(16) > 21
                            ? 196
                            : 164,
                        child: picture),
                    const SizedBox(height: AppSpacing.md),
                    controls,
                  ]),
          ],
        ),
      ),
    );
  }
}
