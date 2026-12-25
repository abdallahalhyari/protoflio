import 'package:flutter/material.dart';

/// A folded A with the two contactless waves from the portrait.
class SignatureMark extends StatelessWidget {
  const SignatureMark({super.key});
  @override
  Widget build(BuildContext context) => ExcludeSemantics(
        child: CustomPaint(
          size: const Size(44, 32),
          painter: _SignaturePainter(Theme.of(context).colorScheme.primary),
        ),
      );
}

class _SignaturePainter extends CustomPainter {
  const _SignaturePainter(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 44, size.height / 32);
    final glyph = Path()
      ..moveTo(0, 29)
      ..lineTo(11, 3)
      ..lineTo(18, 3)
      ..lineTo(29, 29)
      ..lineTo(22, 29)
      ..lineTo(14.5, 10)
      ..lineTo(7, 29)
      ..close()
      ..moveTo(11.5, 26)
      ..lineTo(14.5, 19)
      ..lineTo(17.5, 26)
      ..close();
    canvas.drawPath(glyph, Paint()..color = color);
    final signal = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 2.5;
    for (final radius in [12.0, 18.0]) {
      canvas.drawArc(
          Rect.fromCircle(center: const Offset(21, 15), radius: radius),
          -0.57,
          1.14,
          false,
          signal);
    }
  }

  @override
  bool shouldRepaint(_SignaturePainter oldDelegate) =>
      oldDelegate.color != color;
}
