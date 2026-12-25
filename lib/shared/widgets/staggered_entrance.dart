import 'dart:async';

import 'package:flutter/material.dart';
import 'package:profile/core/theme/tokens.dart';

/// Reusable cascading entrance animation: GPU-composited slide-up + fade-in
/// driven by a visibility trigger. Wraps any widget and accepts a [delayMs]
/// offset for subtle staggered sequencing.
///
/// Respects [AppMedia.reduceMotion] — immediately paints at full
/// opacity with no translation when the user prefers reduced motion.
class StaggeredEntrance extends StatefulWidget {
  final Widget child;
  final bool isVisible;
  final int delayMs;
  final double slideOffset;

  const StaggeredEntrance({
    super.key,
    required this.child,
    required this.isVisible,
    this.delayMs = 0,
    this.slideOffset = 10.0,
  });

  @override
  State<StaggeredEntrance> createState() => _StaggeredEntranceState();
}

class _StaggeredEntranceState extends State<StaggeredEntrance>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _slide;
  bool _hasTriggered = false;
  Timer? _delayTimer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: AppMotion.entry,
    );
    final curved = CurvedAnimation(
      parent: _controller,
      curve: AppMotion.easeOutSnappy,
    );
    _opacity = curved;
    _slide = Tween<Offset>(
      begin: Offset(0, (widget.slideOffset / 250.0).clamp(0.02, 0.08)),
      end: Offset.zero,
    ).animate(curved);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (AppMedia.reduceMotion(context)) {
      _delayTimer?.cancel();
      _delayTimer = null;
      _hasTriggered = true;
      if (_controller.value != 1.0) _controller.value = 1.0;
      return;
    }
    if (widget.isVisible && !_hasTriggered) {
      _trigger();
    }
  }

  @override
  void didUpdateWidget(StaggeredEntrance oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isVisible && !_hasTriggered) {
      _trigger();
    }
  }

  void _trigger() {
    _hasTriggered = true;
    if (AppMedia.reduceMotion(context)) {
      _controller.value = 1.0;
      return;
    }
    // Cap stagger delay so long lists never feel sluggish.
    final cappedDelay = widget.delayMs.clamp(0, 180);
    if (cappedDelay > 0) {
      _delayTimer = Timer(Duration(milliseconds: cappedDelay), () {
        if (mounted && !AppMedia.reduceMotion(context)) {
          _controller.forward();
        }
      });
    } else {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (AppMedia.reduceMotion(context)) {
      return widget.child;
    }

    return RepaintBoundary(
      child: FadeTransition(
        opacity: _opacity,
        child: SlideTransition(
          position: _slide,
          child: widget.child,
        ),
      ),
    );
  }
}
