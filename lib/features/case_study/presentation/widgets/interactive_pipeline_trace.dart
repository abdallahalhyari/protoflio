import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/directional_icon.dart';

part 'study_illustration.dart';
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
    final replay = _index == total - 1;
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
    final controls = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Expanded(
                child: Text(title,
                    style: TextStyle(
                      fontSize: AppTypography.body,
                      color: context.sequenceLine,
                      fontWeight: FontWeight.w600,
                    ))),
            const SizedBox(width: AppSpacing.sm),
            Text(
                '${(_index + 1).toString().padLeft(2, '0')} / ${total.toString().padLeft(2, '0')}',
                textDirection: TextDirection.ltr,
                style: TextStyle(
                    fontFamily: AppTypography.monoFont,
                    fontSize: AppTypography.body,
                    color: context.mutedText)),
          ],
        ),
        const SizedBox(height: AppSpacing.smd),
        Row(
          children: [
            for (final (i, step) in steps.indexed) ...[
              if (i > 0) const SizedBox(width: AppSpacing.sm),
              Expanded(
                  child: Semantics(
                selected: i == _index,
                child: IconButton(
                  key: ValueKey('${id}_stage_$i'),
                  tooltip: step.$2,
                  onPressed: () => _select(i, total),
                  icon: Icon(step.$1, size: 21),
                  style: IconButton.styleFrom(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppRadius.control)),
                    minimumSize: const Size(44, 46),
                    foregroundColor:
                        i == _index ? context.accentText : context.mutedText,
                    backgroundColor: i == _index
                        ? context.accentText.withValues(alpha: .11)
                        : context.tonalSurface,
                    side: BorderSide(
                        color: i == _index
                            ? context.accentText
                            : context.glassBorder),
                  ),
                ),
              )),
            ],
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        // Lay out all four short captions to keep the controls stationary.
        Semantics(
          liveRegion: true,
          child: IndexedStack(
            index: _index,
            children: [
              for (final step in steps)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(step.$2,
                        style: TextStyle(
                            fontSize: AppTypography.title,
                            fontWeight: FontWeight.w600,
                            height: 1.25,
                            color: context.onSurface)),
                    const SizedBox(height: AppSpacing.sm),
                    Text(step.$3,
                        style: TextStyle(
                            fontSize: AppTypography.listTitle,
                            height: 1.5,
                            color: context.mutedText)),
                  ],
                ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          children: [
            IconButton.outlined(
              key: ValueKey('${id}_previous'),
              tooltip: l.studyPreviousStep,
              onPressed: _index == 0 ? null : () => _select(_index - 1, total),
              style: IconButton.styleFrom(minimumSize: const Size(46, 46)),
              icon: const DirIcon(Icons.arrow_back_rounded, size: 19),
            ),
            const SizedBox(width: AppSpacing.smd),
            Flexible(
              child: FilledButton.icon(
                key: Key('${id}_demo_step_btn'),
                label: Text(replay ? l.studyReplay : l.studyNextStep),
                icon: replay
                    ? const Icon(Icons.replay_rounded, size: 19)
                    : const DirIcon(Icons.arrow_forward_rounded, size: 19),
                iconAlignment: IconAlignment.end,
                style: FilledButton.styleFrom(
                  minimumSize: const Size(0, 46),
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md, vertical: AppSpacing.sm),
                ),
                onPressed: () => _select((_index + 1) % total, total),
              ),
            ),
          ],
        ),
      ],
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
