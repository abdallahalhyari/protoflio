import 'package:flutter/material.dart';

import 'package:profile/core/theme/tokens.dart';

/// One beat of the cover's entrance, played from a shared [animation].
///
/// Drive each interval from the cover's controller without attaching
/// additional status listeners as the viewport or theme changes.
class HeroStep extends StatelessWidget {
  final Animation<double> animation;
  final double begin;
  final double end;
  final bool mask;
  final double rise;
  final Widget child;

  const HeroStep({
    super.key,
    required this.animation,
    required this.begin,
    required this.end,
    required this.child,
    this.mask = false,
    this.rise = 0.20,
  });

  @override
  Widget build(BuildContext context) {
    if (AppMedia.reduceMotion(context)) return child;
    final curved = animation.drive(CurveTween(
      curve: Interval(begin, end, curve: AppMotion.easeOutSnappy),
    ));
    final slide = SlideTransition(
      position: Tween<Offset>(
        begin: Offset(0, mask ? 1.0 : rise),
        end: Offset.zero,
      ).animate(curved),
      child: child,
    );
    if (mask) return ClipRect(child: slide);
    return FadeTransition(opacity: curved, child: slide);
  }
}

/// Smooth composite-only portrait entrance: subtle scale (0.96 -> 1.0) and
/// opacity settle without per-frame custom clipping.
class PortraitReveal extends StatelessWidget {
  const PortraitReveal({
    super.key,
    required this.animation,
    required this.child,
  });

  final Animation<double> animation;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (AppMedia.reduceMotion(context)) return child;
    final curved = animation.drive(CurveTween(
      curve: const Interval(0.08, 0.86, curve: AppMotion.easeOutSnappy),
    ));
    return RepaintBoundary(
      child: FadeTransition(
        opacity: curved,
        child: ScaleTransition(
          scale: Tween<double>(begin: 0.96, end: 1.0).animate(curved),
          alignment: Alignment.topCenter,
          child: child,
        ),
      ),
    );
  }
}
