import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/engineering/domain/entities/architecture_topic.dart';
import 'package:profile/features/engineering/presentation/utils/architecture_labels.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/utils/bidi.dart';
import 'package:profile/shared/widgets/detail_disclosure.dart';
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
                    _FlowModeToggle(
                      reverse: _reverseTrace,
                      line: line,
                      requestLabel: l10n.engTraceRequest,
                      recoveryLabel: l10n.engTraceRecovery,
                      onChanged: _setReverseTrace,
                    ),
                    _TraceFlowButton(
                      stepCount: steps.length,
                      line: line,
                      isTracing: isTracing,
                      reverse: _reverseTrace,
                      onPressed: _triggerTrace,
                    ),
                    _ExpandAllButton(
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
                _FlowConnector(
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
                child: _LayerNodeCard(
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
          painter: _BlueprintDotGridPainter(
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

/// Compact segmented selector toggling between Request flow (`L1 -> LN`) and
/// Recovery propagation (`LN -> L1`).
class _FlowModeToggle extends StatelessWidget {
  const _FlowModeToggle({
    required this.reverse,
    required this.line,
    required this.requestLabel,
    required this.recoveryLabel,
    required this.onChanged,
  });

  final bool reverse;
  final Color line;
  final String requestLabel;
  final String recoveryLabel;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.tonalSurface,
        borderRadius: BorderRadius.circular(AppRadius.smd),
        border: Border.all(color: context.glassBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.all(2),
        child: Wrap(
          spacing: 2,
          runSpacing: 2,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            _ModePill(
              label: requestLabel,
              icon: Icons.south_rounded,
              selected: !reverse,
              line: line,
              onTap: () => onChanged(false),
            ),
            _ModePill(
              label: recoveryLabel,
              icon: Icons.north_rounded,
              selected: reverse,
              line: line,
              onTap: () => onChanged(true),
            ),
          ],
        ),
      ),
    );
  }
}

class _ModePill extends StatelessWidget {
  const _ModePill({
    required this.label,
    required this.icon,
    required this.selected,
    required this.line,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final Color line;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final fg = selected ? line : context.mutedText;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: Material(
        color: selected
            ? line.withValues(alpha: isDark ? 0.18 : 0.12)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 36),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: AppSpacing.xs,
              ),
              child: ExcludeSemantics(
                child: Wrap(
                  spacing: 4,
                  runSpacing: 2,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Icon(icon, size: 12, color: fg),
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: AppTypography.label,
                        fontWeight:
                            selected ? FontWeight.w700 : FontWeight.w600,
                        color: fg,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ExpandAllButton extends StatelessWidget {
  const _ExpandAllButton({
    required this.allExpanded,
    required this.label,
    required this.onPressed,
  });

  final bool allExpanded;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: Material(
        color: context.tonalSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.smd),
          side: BorderSide(color: context.glassBorder),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 40),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm + 2,
                vertical: AppSpacing.xs + 2,
              ),
              child: ExcludeSemantics(
                child: Wrap(
                  spacing: 4,
                  runSpacing: 2,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Icon(
                      allExpanded
                          ? Icons.unfold_less_rounded
                          : Icons.unfold_more_rounded,
                      size: 14,
                      color: context.accentText,
                    ),
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: AppTypography.label,
                        fontWeight: FontWeight.w600,
                        color: context.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Interactive single-pass signal trace trigger (`L1 -> L4` or `L4 -> L1`) in
/// the LayerStack header. Keyboard-focusable, tactile press compression, zero
/// infinite tickers.
class _TraceFlowButton extends StatefulWidget {
  const _TraceFlowButton({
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
  State<_TraceFlowButton> createState() => _TraceFlowButtonState();
}

class _TraceFlowButtonState extends State<_TraceFlowButton> {
  bool _hovered = false;
  bool _focused = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final reduce = AppMedia.reduceMotion(context);
    final scheme = Theme.of(context).colorScheme;
    final active = widget.isTracing || _hovered;
    final startLabel = widget.reverse ? 'L${widget.stepCount}' : 'L1';
    final endLabel = widget.reverse ? 'L1' : 'L${widget.stepCount}';
    final semanticsLabel = widget.reverse
        ? 'Trace recovery L${widget.stepCount} to L1'
        : 'Trace layers L1 to L${widget.stepCount}';

    return Semantics(
      button: true,
      label: semanticsLabel,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (e) {
          if (e.kind == PointerDeviceKind.mouse) {
            setState(() => _hovered = true);
          }
        },
        onExit: (_) {
          if (_hovered) setState(() => _hovered = false);
        },
        child: AnimatedScale(
          scale: !reduce && _pressed ? 0.97 : 1.0,
          duration: reduce
              ? Duration.zero
              : (_pressed ? AppMotion.micro : AppMotion.xs),
          curve: AppMotion.easeOutSnappy,
          child: Material(
            color: widget.line.withValues(
              alpha: active ? (isDark ? 0.18 : 0.13) : (isDark ? 0.10 : 0.07),
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.smd),
              side: BorderSide(
                color: _focused
                    ? scheme.primary
                    : widget.line.withValues(
                        alpha: active
                            ? (isDark ? 0.55 : 0.42)
                            : (isDark ? 0.28 : 0.22),
                      ),
                width: _focused ? 1.5 : 1.0,
              ),
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: widget.onPressed,
              onFocusChange: (f) => setState(() => _focused = f),
              onTapDown: (_) => setState(() => _pressed = true),
              onTapUp: (_) => setState(() => _pressed = false),
              onTapCancel: () => setState(() => _pressed = false),
              hoverColor: Colors.transparent,
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 40),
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
                          widget.isTracing
                              ? (widget.reverse
                                  ? Icons.north_rounded
                                  : Icons.south_rounded)
                              : Icons.play_arrow_rounded,
                          size: 13,
                          color: widget.line,
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Text(
                          startLabel,
                          style: TextStyle(
                            fontFamily: AppTypography.monoFont,
                            fontSize: AppTypography.label,
                            fontWeight: FontWeight.w700,
                            color: widget.line,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 3),
                          child: Icon(
                            Icons.arrow_forward_rounded,
                            size: 11,
                            color: widget.line,
                            textDirection: TextDirection.ltr,
                          ),
                        ),
                        Text(
                          endLabel,
                          style: TextStyle(
                            fontFamily: AppTypography.monoFont,
                            fontSize: AppTypography.label,
                            fontWeight: FontWeight.w700,
                            color: widget.line,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Vector pipeline connector drawn cleanly below the leading icon well.
/// Illuminates when its downstream layer is expanded, hovered, or traced,
/// and animates a crisp signal bead down (or up in recovery mode) the stem
/// during a user trace.
class _FlowConnector extends StatelessWidget {
  const _FlowConnector({
    required this.color,
    required this.lit,
    this.reverse = false,
    this.pulseProgress,
  });

  final Color color;
  final bool lit;
  final bool reverse;
  final double? pulseProgress;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: SizedBox(
        height: 20,
        child: CustomPaint(
          painter: _FlowConnectorPainter(
            color: color,
            lit: lit,
            reverse: reverse,
            pulseProgress: pulseProgress,
          ),
        ),
      ),
    );
  }
}

class _FlowConnectorPainter extends CustomPainter {
  const _FlowConnectorPainter({
    required this.color,
    required this.lit,
    required this.reverse,
    required this.pulseProgress,
  });

  final Color color;
  final bool lit;
  final bool reverse;
  final double? pulseProgress;

  @override
  void paint(Canvas canvas, Size size) {
    // Aligns directly below the 36px icon well (16px card padding + 18px half).
    const x = AppSpacing.md + 18.0;
    final stemPaint = Paint()
      ..color = color.withValues(alpha: lit ? 0.85 : 0.34)
      ..strokeWidth = lit ? 2.0 : 1.5
      ..strokeCap = StrokeCap.round;

    if (reverse) {
      canvas.drawLine(Offset(x, 5), Offset(x, size.height - 1), stemPaint);
      // Crisp upward chevron at the top terminal.
      final chevronPath = Path()
        ..moveTo(x - 3.5, 7.5)
        ..lineTo(x, 3.5)
        ..lineTo(x + 3.5, 7.5);
      final chevronPaint = Paint()
        ..color = color.withValues(alpha: lit ? 0.95 : 0.55)
        ..style = PaintingStyle.stroke
        ..strokeWidth = lit ? 1.8 : 1.5
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;
      canvas.drawPath(chevronPath, chevronPaint);
    } else {
      canvas.drawLine(Offset(x, 1), Offset(x, size.height - 5), stemPaint);
      // Crisp downward chevron at the stem terminal.
      final chevronPath = Path()
        ..moveTo(x - 3.5, size.height - 7.5)
        ..lineTo(x, size.height - 3.5)
        ..lineTo(x + 3.5, size.height - 7.5);
      final chevronPaint = Paint()
        ..color = color.withValues(alpha: lit ? 0.95 : 0.55)
        ..style = PaintingStyle.stroke
        ..strokeWidth = lit ? 1.8 : 1.5
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;
      canvas.drawPath(chevronPath, chevronPaint);
    }

    // Traveling signal bead during an active trace.
    if (pulseProgress case final p?) {
      final travel = reverse ? 1.0 - p : p;
      final y = 2.0 + (size.height - 6.0) * travel;
      final beadPaint = Paint()..color = color;
      canvas.drawCircle(Offset(x, y), 3.0, beadPaint);
    }
  }

  @override
  bool shouldRepaint(_FlowConnectorPainter oldDelegate) =>
      oldDelegate.color != color ||
      oldDelegate.lit != lit ||
      oldDelegate.reverse != reverse ||
      oldDelegate.pulseProgress != pulseProgress;
}

class _LayerNodeCard extends StatefulWidget {
  const _LayerNodeCard({
    required this.index,
    required this.step,
    required this.line,
    required this.isExpanded,
    required this.isTraced,
    required this.onHoverChanged,
    required this.onExpandedChanged,
  });

  final int index;
  final DiagramStep step;
  final Color line;
  final bool isExpanded;
  final bool isTraced;
  final ValueChanged<bool> onHoverChanged;
  final ValueChanged<bool> onExpandedChanged;

  @override
  State<_LayerNodeCard> createState() => _LayerNodeCardState();
}

class _LayerNodeCardState extends State<_LayerNodeCard> {
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final reduce = AppMedia.reduceMotion(context);
    final isGoldNode = widget.step.color == AppColors.gold;
    final nodeTint = isGoldNode ? context.accentText : widget.line;
    final active = _hovered || widget.isExpanded || widget.isTraced;

    return MouseRegion(
      onEnter: (e) {
        if (e.kind == PointerDeviceKind.mouse) {
          setState(() => _hovered = true);
          widget.onHoverChanged(true);
        }
      },
      onExit: (_) {
        if (_hovered) {
          setState(() => _hovered = false);
          widget.onHoverChanged(false);
        }
      },
      child: AnimatedScale(
        scale: !reduce && _pressed ? 0.985 : 1.0,
        duration: reduce
            ? Duration.zero
            : (_pressed ? AppMotion.micro : AppMotion.xs),
        curve: AppMotion.easeOutSnappy,
        child: AnimatedContainer(
          duration: reduce ? Duration.zero : AppMotion.chipHover,
          curve: AppMotion.easeOutSnappy,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.xs,
          ),
          decoration: BoxDecoration(
            color: widget.isTraced
                ? nodeTint.withValues(alpha: isDark ? 0.14 : 0.09)
                : (active
                    ? context.tonalSurfaceHover
                    : (isDark
                        ? AppColors.darkSurface.withValues(alpha: 0.72)
                        : AppColors.paper.withValues(alpha: 0.78))),
            borderRadius: BorderRadius.circular(AppRadius.card),
            border: Border.all(
              color: widget.isTraced
                  ? nodeTint.withValues(alpha: isDark ? 0.72 : 0.58)
                  : (active
                      ? nodeTint.withValues(alpha: isDark ? 0.44 : 0.36)
                      : context.glassBorder),
              width: widget.isTraced ? 1.5 : 1.0,
            ),
          ),
          child: DetailDisclosure(
            primary: true,
            scaleOnPress: false,
            expanded: widget.isExpanded,
            label: widget.step.title,
            subtitle: 'L${widget.index} · ${widget.step.layer}',
            onPressChanged: (p) => setState(() => _pressed = p),
            onExpandedChanged: widget.onExpandedChanged,
            leading: ExcludeSemantics(
              child: AnimatedContainer(
                duration: reduce ? Duration.zero : AppMotion.chipHover,
                curve: AppMotion.easeOutSnappy,
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: nodeTint.withValues(
                    alpha: active
                        ? (isDark ? 0.22 : 0.15)
                        : (isDark ? 0.12 : 0.08),
                  ),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: nodeTint.withValues(
                      alpha: active
                          ? (isDark ? 0.54 : 0.44)
                          : (isDark ? 0.28 : 0.22),
                    ),
                  ),
                ),
                alignment: Alignment.center,
                child: Icon(widget.step.icon, size: 17, color: nodeTint),
              ),
            ),
            children: [
              const SizedBox(height: AppSpacing.xs),
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      width: 2.5,
                      decoration: BoxDecoration(
                        color: nodeTint,
                        borderRadius: BorderRadius.circular(AppRadius.xxs),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.smd),
                    Expanded(
                      child: Text(
                        widget.step.details,
                        textDirection:
                            textDirectionFor(context, widget.step.details),
                        textAlign:
                            rtlAlignedStart(context, widget.step.details),
                        style: TextStyle(
                          fontSize: AppTypography.listTitle,
                          height: 1.62,
                          color: context.onSurface.withValues(alpha: 0.92),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Subtle engraved dot-matrix blueprint background for the architecture canvas.
class _BlueprintDotGridPainter extends CustomPainter {
  const _BlueprintDotGridPainter({required this.dotColor});

  final Color dotColor;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final paint = Paint()..color = dotColor;
    const step = 22.0;
    for (double y = step / 2; y < size.height; y += step) {
      for (double x = step / 2; x < size.width; x += step) {
        canvas.drawCircle(Offset(x, y), 0.9, paint);
      }
    }
  }

  @override
  bool shouldRepaint(_BlueprintDotGridPainter oldDelegate) =>
      oldDelegate.dotColor != dotColor;
}
