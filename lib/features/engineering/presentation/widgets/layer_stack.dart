import 'package:flutter/material.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/engineering/domain/entities/architecture_topic.dart';
import 'package:profile/features/engineering/presentation/utils/architecture_labels.dart';
import 'package:profile/features/engineering/presentation/widgets/layer_stack_controls.dart';
import 'package:profile/features/engineering/presentation/widgets/layer_stack_node_card.dart';
import 'package:profile/features/engineering/presentation/widgets/layer_stack_painters.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/specular_spotlight.dart';

/// Interactive architectural blueprint topology: renders the architecture's
/// layers as connected pipeline node cards over an engraved dot-matrix canvas.
/// Each layer expands independently on tap to inspect its implementation notes,
/// illuminating its upstream request path, and a user-triggered signal trace
/// steps through L1 -> LN on demand.
class LayerStack extends StatefulWidget {
  const LayerStack({
    super.key,
    required this.topic,
    this.embedded = false,
    this.animateEntrance = false,
  });

  final ArchitectureTopic topic;

  /// When true, omits the outer card shell (kept for flexible reuse).
  final bool embedded;

  /// When true (pointer-driven topic switch with motion enabled), layers
  /// cascade in with a short non-uniform stagger. Skipped for keyboard
  /// switches and reduced-motion preferences.
  final bool animateEntrance;

  @override
  State<LayerStack> createState() => _LayerStackState();
}

class _LayerStackState extends State<LayerStack> with TickerProviderStateMixin {
  final Set<int> _expandedIndices = <int>{};
  int? _hoveredIndex;
  bool _hasStartedEntrance = false;
  bool _reverseTrace = false;

  late final AnimationController _entranceController = AnimationController(
    vsync: this,
    duration: AppMotion.md,
  );
  List<CurvedAnimation> _layerCurves = const [];

  late final AnimationController _traceController = AnimationController(
    vsync: this,
    duration: AppMotion.ambient,
  )..addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) {
        _traceController.reset();
        setState(() {});
      }
    });

  void _rebuildLayerCurves(int count) {
    if (_layerCurves.length == count) return;
    for (final c in _layerCurves) {
      c.dispose();
    }
    _layerCurves = List<CurvedAnimation>.generate(
      count,
      (i) => CurvedAnimation(
        parent: _entranceController,
        curve: _entranceInterval(i, count),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _rebuildLayerCurves(widget.topic.diagramSteps.length);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduce = AppMedia.reduceMotion(context);
    if (reduce || !widget.animateEntrance) {
      _entranceController.value = 1.0;
      _hasStartedEntrance = true;
    } else if (!_hasStartedEntrance) {
      _hasStartedEntrance = true;
      _entranceController.forward(from: 0.0);
    }
  }

  @override
  void didUpdateWidget(LayerStack oldWidget) {
    super.didUpdateWidget(oldWidget);
    _rebuildLayerCurves(widget.topic.diagramSteps.length);
    if (oldWidget.topic.id != widget.topic.id) {
      _expandedIndices.clear();
      _hoveredIndex = null;
      _reverseTrace = false;
      _traceController.reset();
      if (widget.animateEntrance && !AppMedia.reduceMotion(context)) {
        _entranceController.forward(from: 0.0);
      } else {
        _entranceController.value = 1.0;
      }
    }
  }

  @override
  void dispose() {
    for (final c in _layerCurves) {
      c.dispose();
    }
    _entranceController.dispose();
    _traceController.dispose();
    super.dispose();
  }

  void _triggerTrace() {
    SoundService.instance.playSelection();
    if (AppMedia.reduceMotion(context)) {
      // Reduced motion: brief state acknowledgement without travel.
      _traceController.reset();
      setState(() {});
      return;
    }
    _traceController.forward(from: 0.0);
    setState(() {});
  }

  void _setReverseTrace(bool reverse) {
    if (_reverseTrace != reverse) {
      setState(() => _reverseTrace = reverse);
    }
    _triggerTrace();
  }

  void _toggleExpandAll() {
    _cancelTrace();
    SoundService.instance.playSelection();
    final count = widget.topic.diagramSteps.length;
    setState(() {
      if (_expandedIndices.length == count) {
        _expandedIndices.clear();
      } else {
        _expandedIndices
          ..clear()
          ..addAll(List<int>.generate(count, (i) => i));
      }
    });
  }

  void _cancelTrace() {
    if (_traceController.isAnimating) {
      _traceController.reset();
    }
  }

  /// Highest layer index currently highlighted by expansion or hover,
  /// used to illuminate the upstream request path leading to it.
  int? get _focusedDepth {
    int? maxDepth = _hoveredIndex;
    for (final idx in _expandedIndices) {
      if (maxDepth == null || idx > maxDepth) maxDepth = idx;
    }
    return maxDepth;
  }

  /// Lowest layer index currently highlighted by expansion or hover,
  /// used to illuminate the recovery / error-propagation path back to L1.
  int? get _reverseFocusedDepth {
    int? minDepth = _hoveredIndex;
    for (final idx in _expandedIndices) {
      if (minDepth == null || idx < minDepth) minDepth = idx;
    }
    return minDepth;
  }

  /// Non-uniform cascading intervals (0ms, ~39ms, ~74ms, ~105ms for 4 tiers).
  Interval _entranceInterval(int index, int count) {
    if (count <= 1) {
      return const Interval(0.0, 1.0, curve: AppMotion.easeOutSnappy);
    }
    final t = index / (count - 1);
    // Ease-out spacing between delays: gaps narrow slightly down the stack.
    final start = (0.30 * (1 - (1 - t) * (1 - t))).clamp(0.0, 0.35);
    final end = (start + 0.62).clamp(start + 0.1, 1.0);
    return Interval(start, end, curve: AppMotion.easeOutSnappy);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final line = context.sequenceLine;
    final steps = widget.topic.diagramSteps;
    final isDark = context.isDarkMode;
    final reduce = AppMedia.reduceMotion(context);
    final allExpanded =
        steps.isNotEmpty && _expandedIndices.length == steps.length;

    final body = AnimatedBuilder(
      animation: _traceController,
      builder: (context, _) {
        final isTracing = _traceController.isAnimating;
        final traceProgress = _traceController.value;
        final stepCount = steps.length;
        // Map 0..1 cleanly across stepCount nodes + connectors.
        final scaled = traceProgress * stepCount;
        final stepSlot = scaled.floor().clamp(0, stepCount - 1);
        final activeTraceIndex = isTracing
            ? (_reverseTrace ? (stepCount - 1) - stepSlot : stepSlot)
            : null;
        final forwardDepth = _focusedDepth;
        final reverseDepth = _reverseFocusedDepth;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.xs,
              crossAxisAlignment: WrapCrossAlignment.center,
              alignment: WrapAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ExcludeSemantics(
                      child: Container(
                        width: 2.5,
                        height: 16,
                        decoration: BoxDecoration(
                          color: context.accentText,
                          borderRadius: BorderRadius.circular(AppRadius.xxs),
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Text(
                      l10n.engTiers(steps.length),
                      style: TextStyle(
                        fontSize: AppTypography.caption,
                        fontWeight: FontWeight.w700,
                        color: context.accentText,
                      ),
                    ),
                  ],
                ),
                Wrap(
                  spacing: AppSpacing.xs,
                  runSpacing: AppSpacing.xs,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    LayerFlowModeToggle(
                      reverse: _reverseTrace,
                      line: line,
                      requestLabel: l10n.engTraceRequest,
                      recoveryLabel: l10n.engTraceRecovery,
                      onChanged: _setReverseTrace,
                    ),
                    LayerTraceFlowButton(
                      stepCount: steps.length,
                      line: line,
                      isTracing: isTracing,
                      reverse: _reverseTrace,
                      onPressed: _triggerTrace,
                    ),
                    LayerExpandAllButton(
                      allExpanded: allExpanded,
                      label:
                          allExpanded ? l10n.engCollapseAll : l10n.engExpandAll,
                      onPressed: _toggleExpandAll,
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            for (var i = 0; i < steps.length; i++) ...[
              if (i > 0)
                LayerFlowConnector(
                  color: line,
                  reverse: _reverseTrace,
                  lit: _reverseTrace
                      ? ((reverseDepth != null && i > reverseDepth) ||
                          (activeTraceIndex != null && i >= activeTraceIndex))
                      : ((forwardDepth != null && i <= forwardDepth) ||
                          (activeTraceIndex != null && i <= activeTraceIndex)),
                  pulseProgress: isTracing &&
                          (_reverseTrace
                              ? activeTraceIndex == i
                              : activeTraceIndex == i - 1)
                      ? (scaled - stepSlot).clamp(0.0, 1.0)
                      : null,
                ),
              _StaggeredLayerItem(
                animation: _layerCurves[i],
                skipAnimation: reduce || !widget.animateEntrance,
                child: LayerNodeCard(
                  index: i + 1,
                  step: steps[i],
                  line: line,
                  isExpanded: _expandedIndices.contains(i),
                  isTraced: activeTraceIndex == i,
                  onHoverChanged: (hovered) {
                    final next = hovered
                        ? i
                        : (_hoveredIndex == i ? null : _hoveredIndex);
                    if (next != _hoveredIndex) {
                      setState(() => _hoveredIndex = next);
                    }
                  },
                  onExpandedChanged: (open) {
                    _cancelTrace();
                    setState(() {
                      if (open) {
                        _expandedIndices.add(i);
                      } else {
                        _expandedIndices.remove(i);
                      }
                    });
                  },
                ),
              ),
            ],
          ],
        );
      },
    );

    final framed = SpecularSpotlight(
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
            child: body,
          ),
        ),
      ),
    );

    // The layers are written in English, so they read left to right in
    // every language, as the case studies' English chapters do.
    return Semantics(
      container: true,
      label: 'Layers of ${architectureTopicLabel(l10n, widget.topic.title)}, '
          '${l10n.engTiers(steps.length)}',
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: widget.embedded ? body : framed,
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
