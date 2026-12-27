import 'package:flutter/material.dart';
import 'package:profile/core/theme/tokens.dart';

/// Vector pipeline connector drawn cleanly below the leading icon well.
/// Illuminates when its downstream layer is expanded, hovered, or traced,
/// and animates a crisp signal bead down (or up in recovery mode) the stem
/// during a user trace.
class LayerFlowConnector extends StatelessWidget {
  const LayerFlowConnector({
    super.key,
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
          painter: _LayerFlowConnectorPainter(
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

class _LayerFlowConnectorPainter extends CustomPainter {
  const _LayerFlowConnectorPainter({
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
  bool shouldRepaint(_LayerFlowConnectorPainter oldDelegate) =>
      oldDelegate.color != color ||
      oldDelegate.lit != lit ||
      oldDelegate.reverse != reverse ||
      oldDelegate.pulseProgress != pulseProgress;
}

/// Subtle engraved dot-matrix blueprint background for the architecture canvas.
class BlueprintDotGridPainter extends CustomPainter {
  const BlueprintDotGridPainter({required this.dotColor});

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
  bool shouldRepaint(BlueprintDotGridPainter oldDelegate) =>
      oldDelegate.dotColor != dotColor;
}
