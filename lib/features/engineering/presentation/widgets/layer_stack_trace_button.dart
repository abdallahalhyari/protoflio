part of 'layer_stack_controls.dart';

/// Interactive single-pass signal trace trigger (`L1 -> L4` or `L4 -> L1`) in
/// the [LayerStack] header. Keyboard-focusable with tactile press compression
/// and zero infinite tickers.
class _LayerTraceFlowButton extends StatelessWidget {
  const _LayerTraceFlowButton({
    required this.stepCount,
    required this.line,
    required this.isTracing,
    required this.reverse,
    required this.onPressed,
  });

  final int stepCount;
  final Color line;
  final bool isTracing;
  final bool reverse;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final startLabel = reverse ? 'L$stepCount' : 'L1';
    final endLabel = reverse ? 'L1' : 'L$stepCount';
    final semanticsLabel = reverse
        ? l10n.engTraceRecoverySemantics(stepCount)
        : l10n.engTraceLayersSemantics(stepCount);

    return Semantics(
      button: true,
      label: semanticsLabel,
      child: TactileInkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(AppRadius.smd),
        builder: (context, hovered, focused) {
          final active = isTracing || hovered;
          return Container(
            constraints: const BoxConstraints(minHeight: 44),
            decoration: BoxDecoration(
              color: line.withValues(
                alpha: active ? (isDark ? 0.18 : 0.13) : (isDark ? 0.10 : 0.07),
              ),
              borderRadius: BorderRadius.circular(AppRadius.smd),
              border: Border.all(
                color: focused
                    ? scheme.primary
                    : line.withValues(
                        alpha: active
                            ? (isDark ? 0.55 : 0.42)
                            : (isDark ? 0.28 : 0.22),
                      ),
                width: focused ? 1.5 : 1.0,
              ),
            ),
            child: ExcludeSemantics(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm + 2,
                  vertical: AppSpacing.xs + 2,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  textDirection: TextDirection.ltr,
                  children: [
                    Icon(
                      isTracing
                          ? (reverse
                              ? Icons.north_rounded
                              : Icons.south_rounded)
                          : Icons.play_arrow_rounded,
                      size: 13,
                      color: line,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Text(
                      startLabel,
                      style: TextStyle(
                        fontFamily: AppTypography.monoFont,
                        fontSize: AppTypography.label,
                        fontWeight: FontWeight.w700,
                        color: line,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 3),
                      child: Icon(
                        Icons.arrow_forward_rounded,
                        size: 11,
                        color: line,
                        textDirection: TextDirection.ltr,
                      ),
                    ),
                    Text(
                      endLabel,
                      style: TextStyle(
                        fontFamily: AppTypography.monoFont,
                        fontSize: AppTypography.label,
                        fontWeight: FontWeight.w700,
                        color: line,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
