import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:profile/core/theme/tokens.dart';

/// Subtle pointer-tracked specular light sheen across machined cards, inspired
/// by anodized metal / glass surfaces. Strictly desktop mouse-only, disabled
/// under [AppMedia.reduceMotion], and isolated to a single [CustomPaint]
/// repaint so hover motion never rebuilds the child subtree.
class SpecularSpotlight extends StatefulWidget {
  const SpecularSpotlight({
    super.key,
    required this.child,
    this.borderRadius = AppRadius.container,
    this.tint,
    this.radius = 280,
    this.intensity,
  });

  final Widget child;
  final double borderRadius;
  final Color? tint;
  final double radius;
  final double? intensity;

  @override
  State<SpecularSpotlight> createState() => _SpecularSpotlightState();
}

class _SpecularSpotlightState extends State<SpecularSpotlight> {
  final ValueNotifier<Offset?> _pointer = ValueNotifier<Offset?>(null);

  @override
  void dispose() {
    _pointer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduce = AppMedia.reduceMotion(context);
    if (reduce) return widget.child;

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final tint = widget.tint ?? (isDark ? AppColors.goldSoft : AppColors.gold);
    final alpha = widget.intensity ?? (isDark ? 0.085 : 0.11);

    return MouseRegion(
      opaque: false,
      onHover: (event) {
        if (event.kind == PointerDeviceKind.mouse) {
          _pointer.value = event.localPosition;
        }
      },
      onExit: (_) => _pointer.value = null,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(widget.borderRadius),
        child: CustomPaint(
          foregroundPainter: _SpecularPainter(
            pointer: _pointer,
            tint: tint,
            radius: widget.radius,
            alpha: alpha,
          ),
          child: widget.child,
        ),
      ),
    );
  }
}

class _SpecularPainter extends CustomPainter {
  _SpecularPainter({
    required this.pointer,
    required this.tint,
    required this.radius,
    required this.alpha,
  }) : super(repaint: pointer);

  final ValueNotifier<Offset?> pointer;
  final Color tint;
  final double radius;
  final double alpha;

  @override
  void paint(Canvas canvas, Size size) {
    final pos = pointer.value;
    if (pos == null || size.isEmpty) return;

    final paint = Paint()
      ..shader = RadialGradient(
        colors: [
          tint.withValues(alpha: alpha),
          tint.withValues(alpha: alpha * 0.35),
          Colors.transparent,
        ],
        stops: const [0.0, 0.45, 1.0],
      ).createShader(Rect.fromCircle(center: pos, radius: radius));

    canvas.drawRect(Offset.zero & size, paint);
  }

  @override
  bool shouldRepaint(_SpecularPainter oldDelegate) =>
      oldDelegate.tint != tint ||
      oldDelegate.radius != radius ||
      oldDelegate.alpha != alpha;
}
