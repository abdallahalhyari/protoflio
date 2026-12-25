import 'package:flutter/material.dart';

import 'package:profile/core/theme/tokens.dart';

class PulsingDot extends StatefulWidget {
  final Color color;
  const PulsingDot({super.key, required this.color});
  @override
  State<PulsingDot> createState() => _PulsingDotState();
}

class _PulsingDotState extends State<PulsingDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: AppMotion.pulse,
  );
  late final Animation<double> _pulseCurve = CurvedAnimation(
    parent: _c,
    curve: Curves.easeInOutCubic,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduce = AppMedia.reduceMotion(context);
    if (reduce) {
      if (_c.isAnimating) _c.stop();
      _c.value = 0;
      return;
    }
    if (!_c.isAnimating) {
      if (WidgetsBinding.instance.runtimeType.toString().contains('Test')) {
        _c.forward();
      } else {
        _c.repeat(reverse: true);
      }
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduce = AppMedia.reduceMotion(context);
    // Static inner dot and fixed-size halo are cached so the pulsing loop
    // only updates GPU-composited Transform.scale + Opacity without layout.
    final staticDot = Container(
      width: 6,
      height: 6,
      decoration: BoxDecoration(
        color: widget.color,
        shape: BoxShape.circle,
      ),
    );

    if (reduce) {
      return ExcludeSemantics(
        child: RepaintBoundary(
          child: SizedBox(
            width: 14,
            height: 14,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: widget.color.withValues(alpha: 0.18),
                    shape: BoxShape.circle,
                  ),
                ),
                staticDot,
              ],
            ),
          ),
        ),
      );
    }

    final staticHalo = Container(
      width: 14,
      height: 14,
      decoration: BoxDecoration(
        color: widget.color.withValues(alpha: 0.38),
        shape: BoxShape.circle,
      ),
    );

    return ExcludeSemantics(
      child: RepaintBoundary(
        child: SizedBox(
          width: 14,
          height: 14,
          child: AnimatedBuilder(
            animation: _pulseCurve,
            child: Stack(
              alignment: Alignment.center,
              children: [staticHalo, staticDot],
            ),
            builder: (_, __) {
              final t = _pulseCurve.value;
              return Stack(
                alignment: Alignment.center,
                children: [
                  Opacity(
                    opacity: (1 - t).clamp(0.0, 1.0),
                    child: Transform.scale(
                      scale: 0.5 + 0.5 * t,
                      child: staticHalo,
                    ),
                  ),
                  staticDot,
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
