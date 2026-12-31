part of 'layer_stack.dart';

class _LayerStackContent extends StatelessWidget {
  const _LayerStackContent({
    required this.traceAnimation,
    required this.steps,
    required this.line,
    required this.expandedIndices,
    required this.hoveredIndex,
    required this.reverseTrace,
    required this.reduceMotion,
    required this.animateEntrance,
    required this.layerCurves,
    required this.onModeChanged,
    required this.onTriggerTrace,
    required this.onToggleExpandAll,
    required this.onHoverChanged,
    required this.onExpandedChanged,
  });

  final AnimationController traceAnimation;
  final List<DiagramStep> steps;
  final Color line;
  final Set<int> expandedIndices;
  final int? hoveredIndex;
  final bool reverseTrace;
  final bool reduceMotion;
  final bool animateEntrance;
  final List<CurvedAnimation> layerCurves;
  final ValueChanged<bool> onModeChanged;
  final VoidCallback onTriggerTrace;
  final VoidCallback onToggleExpandAll;
  final void Function(int index, bool hovered) onHoverChanged;
  final void Function(int index, bool open) onExpandedChanged;

  int? get _focusedDepth {
    int? maxDepth = hoveredIndex;
    for (final idx in expandedIndices) {
      if (maxDepth == null || idx > maxDepth) maxDepth = idx;
    }
    return maxDepth;
  }

  int? get _reverseFocusedDepth {
    int? minDepth = hoveredIndex;
    for (final idx in expandedIndices) {
      if (minDepth == null || idx < minDepth) minDepth = idx;
    }
    return minDepth;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final allExpanded =
        steps.isNotEmpty && expandedIndices.length == steps.length;

    return AnimatedBuilder(
      animation: traceAnimation,
      builder: (context, _) {
        final isTracing = traceAnimation.isAnimating;
        final traceProgress = traceAnimation.value;
        final stepCount = steps.length;
        final scaled = traceProgress * stepCount;
        final stepSlot = scaled.floor().clamp(0, stepCount - 1);
        final activeTraceIndex = isTracing
            ? (reverseTrace ? (stepCount - 1) - stepSlot : stepSlot)
            : null;
        final forwardDepth = _focusedDepth;
        final reverseDepth = _reverseFocusedDepth;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LayerStackHeaderBar(
              tiersLabel: l10n.engTiers(steps.length),
              stepCount: steps.length,
              line: line,
              isTracing: isTracing,
              reverse: reverseTrace,
              allExpanded: allExpanded,
              requestLabel: l10n.engTraceRequest,
              recoveryLabel: l10n.engTraceRecovery,
              expandLabel:
                  allExpanded ? l10n.engCollapseAll : l10n.engExpandAll,
              onModeChanged: onModeChanged,
              onTriggerTrace: onTriggerTrace,
              onToggleExpandAll: onToggleExpandAll,
            ),
            const SizedBox(height: AppSpacing.md),
            for (var i = 0; i < steps.length; i++) ...[
              if (i > 0)
                LayerFlowConnector(
                  color: line,
                  reverse: reverseTrace,
                  lit: reverseTrace
                      ? ((reverseDepth != null && i > reverseDepth) ||
                          (activeTraceIndex != null && i >= activeTraceIndex))
                      : ((forwardDepth != null && i <= forwardDepth) ||
                          (activeTraceIndex != null && i <= activeTraceIndex)),
                  pulseProgress: isTracing &&
                          (reverseTrace
                              ? activeTraceIndex == i
                              : activeTraceIndex == i - 1)
                      ? (scaled - stepSlot).clamp(0.0, 1.0)
                      : null,
                ),
              _StaggeredLayerItem(
                animation: layerCurves[i],
                skipAnimation: reduceMotion || !animateEntrance,
                child: LayerNodeCard(
                  index: i + 1,
                  step: steps[i],
                  line: line,
                  isExpanded: expandedIndices.contains(i),
                  isTraced: activeTraceIndex == i,
                  onHoverChanged: (hovered) => onHoverChanged(i, hovered),
                  onExpandedChanged: (open) => onExpandedChanged(i, open),
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}

/// Framing card with dot-matrix blueprint canvas for non-embedded [LayerStack].
class _LayerBlueprintFrame extends StatelessWidget {
  const _LayerBlueprintFrame({
    required this.line,
    required this.child,
  });

  final Color line;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    return SpecularSpotlight(
      tint: line,
      child: Container(
        decoration: BoxDecoration(
          color: context.cardGlass,
          borderRadius: BorderRadius.circular(AppRadius.container),
          border: Border.all(color: context.glassBorder),
        ),
        clipBehavior: Clip.antiAlias,
        child: CustomPaint(
          painter: BlueprintDotGridPainter(
            dotColor: (isDark ? AppColors.tealLight : AppColors.ink400)
                .withValues(alpha: isDark ? 0.09 : 0.14),
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: child,
          ),
        ),
      ),
    );
  }
}

/// GPU-composited entrance wrapper for each layer card (opacity + subtle lift +
/// 0.985 -> 1.0 scale). Never blocks pointer interaction while playing.
class _StaggeredLayerItem extends StatelessWidget {
  const _StaggeredLayerItem({
    required this.animation,
    required this.skipAnimation,
    required this.child,
  });

  final Animation<double> animation;
  final bool skipAnimation;
  final Widget child;

  static final Animatable<Offset> _slideTween = Tween<Offset>(
    begin: const Offset(0, 0.045),
    end: Offset.zero,
  );
  static final Animatable<double> _scaleTween = Tween<double>(
    begin: 0.985,
    end: 1.0,
  );

  @override
  Widget build(BuildContext context) {
    if (skipAnimation) return child;

    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: _slideTween.animate(animation),
        child: ScaleTransition(
          scale: _scaleTween.animate(animation),
          child: child,
        ),
      ),
    );
  }
}
