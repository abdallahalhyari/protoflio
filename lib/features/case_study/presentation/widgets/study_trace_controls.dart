part of 'interactive_pipeline_trace.dart';

/// Interactive stepper controls for [InteractivePipelineTrace]: header counter,
/// icon stage selector buttons, cross-stage captions, and Previous/Next
/// transport controls.
class _PipelineTraceControls extends StatelessWidget {
  const _PipelineTraceControls({
    required this.id,
    required this.title,
    required this.steps,
    required this.index,
    required this.l10n,
    required this.onSelect,
  });

  final String id;
  final String title;
  final List<_Step> steps;
  final int index;
  final AppLocalizations l10n;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final total = steps.length;
    final replay = index == total - 1;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: AppTypography.body,
                  color: context.sequenceLine,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Text(
              '${(index + 1).toString().padLeft(2, '0')} / ${total.toString().padLeft(2, '0')}',
              textDirection: TextDirection.ltr,
              style: TextStyle(
                fontFamily: AppTypography.monoFont,
                fontSize: AppTypography.body,
                color: context.mutedText,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.smd),
        Row(
          children: [
            for (final (i, step) in steps.indexed) ...[
              if (i > 0) const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Semantics(
                  selected: i == index,
                  child: IconButton(
                    key: ValueKey('${id}_stage_$i'),
                    tooltip: step.$2,
                    onPressed: () => onSelect(i),
                    icon: Icon(step.$1, size: 21),
                    style: IconButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppRadius.control),
                      ),
                      minimumSize: const Size(44, 46),
                      foregroundColor:
                          i == index ? context.accentText : context.mutedText,
                      backgroundColor: i == index
                          ? context.accentText.withValues(alpha: .11)
                          : context.tonalSurface,
                      side: BorderSide(
                        color: i == index
                            ? context.accentText
                            : context.glassBorder,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        // Lay out all four short captions to keep the controls stationary.
        Semantics(
          liveRegion: true,
          child: IndexedStack(
            index: index,
            children: [
              for (final step in steps)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      step.$2,
                      style: TextStyle(
                        fontSize: AppTypography.title,
                        fontWeight: FontWeight.w600,
                        height: 1.25,
                        color: context.onSurface,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      step.$3,
                      style: TextStyle(
                        fontSize: AppTypography.listTitle,
                        height: 1.5,
                        color: context.mutedText,
                      ),
                    ),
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
              tooltip: l10n.studyPreviousStep,
              onPressed: index == 0 ? null : () => onSelect(index - 1),
              style: IconButton.styleFrom(minimumSize: const Size(46, 46)),
              icon: const DirIcon(Icons.arrow_back_rounded, size: 19),
            ),
            const SizedBox(width: AppSpacing.smd),
            Flexible(
              child: FilledButton.icon(
                key: Key('${id}_demo_step_btn'),
                label: Text(replay ? l10n.studyReplay : l10n.studyNextStep),
                icon: replay
                    ? const Icon(Icons.replay_rounded, size: 19)
                    : const DirIcon(Icons.arrow_forward_rounded, size: 19),
                iconAlignment: IconAlignment.end,
                style: FilledButton.styleFrom(
                  minimumSize: const Size(0, 46),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.sm,
                  ),
                ),
                onPressed: () => onSelect((index + 1) % total),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
