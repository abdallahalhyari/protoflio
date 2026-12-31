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
  });

  final ArchitectureTopic topic;

  /// When true, omits the outer card shell (kept for flexible reuse).
  final bool embedded;

  @override
  State<LayerStack> createState() => _LayerStackState();
}

class _LayerStackState extends State<LayerStack>
    with SingleTickerProviderStateMixin {
  final Set<int> _expandedIndices = <int>{};
  int? _hoveredIndex;
  bool _reverseTrace = false;

  late final AnimationController _traceController = AnimationController(
    vsync: this,
    duration: AppMotion.ambient,
  )..addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) {
        _traceController.reset();
        setState(() {});
      }
    });

  @override
  void didUpdateWidget(LayerStack oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.topic.id != widget.topic.id) {
      _expandedIndices.clear();
      _hoveredIndex = null;
      _reverseTrace = false;
      _traceController.reset();
    }
  }

  @override
  void dispose() {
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final line = context.sequenceLine;
    final steps = widget.topic.diagramSteps;

    final body = _LayerStackContent(
      traceAnimation: _traceController,
      steps: steps,
      line: line,
      expandedIndices: _expandedIndices,
      hoveredIndex: _hoveredIndex,
      reverseTrace: _reverseTrace,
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
        child: widget.embedded ? body : _LayerBlueprintFrame(child: body),
      ),
    );
  }
}
