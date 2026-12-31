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

part 'layer_stack_frame.dart';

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

  Interval _entranceInterval(int index, int count) {
    if (count <= 1) {
      return const Interval(0.0, 1.0, curve: AppMotion.easeOutSnappy);
    }
    final t = index / (count - 1);
    final start = (0.30 * (1 - (1 - t) * (1 - t))).clamp(0.0, 0.35);
    final end = (start + 0.62).clamp(start + 0.1, 1.0);
    return Interval(start, end, curve: AppMotion.easeOutSnappy);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final line = context.sequenceLine;
    final steps = widget.topic.diagramSteps;
    final reduce = AppMedia.reduceMotion(context);

    final body = _LayerStackContent(
      traceAnimation: _traceController,
      steps: steps,
      line: line,
      expandedIndices: _expandedIndices,
      hoveredIndex: _hoveredIndex,
      reverseTrace: _reverseTrace,
      reduceMotion: reduce,
      animateEntrance: widget.animateEntrance,
      layerCurves: _layerCurves,
      onModeChanged: _setReverseTrace,
      onTriggerTrace: _triggerTrace,
      onToggleExpandAll: _toggleExpandAll,
      onHoverChanged: (i, hovered) {
        final next = hovered ? i : (_hoveredIndex == i ? null : _hoveredIndex);
        if (next != _hoveredIndex) {
          setState(() => _hoveredIndex = next);
        }
      },
      onExpandedChanged: (i, open) {
        _cancelTrace();
        setState(() {
          if (open) {
            _expandedIndices.add(i);
          } else {
            _expandedIndices.remove(i);
          }
        });
      },
    );

    // The layers are written in English, so they read left to right in
    // every language, as the case studies' English chapters do.
    return Semantics(
      container: true,
      label: 'Layers of ${architectureTopicLabel(l10n, widget.topic.title)}, '
          '${l10n.engTiers(steps.length)}',
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: widget.embedded
            ? body
            : _LayerBlueprintFrame(line: line, child: body),
      ),
    );
  }
}
