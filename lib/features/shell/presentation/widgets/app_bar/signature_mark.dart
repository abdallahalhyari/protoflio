import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';

/// A folded A with the two contactless waves from the portrait, finished in
/// brushed champagne gold (dark) or burnished antique bronze (light).
class SignatureMark extends StatelessWidget {
  const SignatureMark({super.key});
  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    return ExcludeSemantics(
      child: CustomPaint(
        size: const Size(44, 32),
        painter: _SignaturePainter(
          primary: Theme.of(context).colorScheme.primary,
          isDark: isDark,
        ),
      ),
    );
  }
}

class _SignaturePainter extends CustomPainter {
  const _SignaturePainter({required this.primary, required this.isDark});
  final Color primary;
  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 44, size.height / 32);
    const bounds = Rect.fromLTWH(0, 0, 44, 32);
    final shader = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: isDark
          ? [
              AppColors.ivory.withValues(alpha: 0.92),
              AppColors.goldSoft,
              AppColors.gold,
            ]
          : [
              AppColors.goldDeep,
              primary,
              AppColors.goldDeep,
            ],
      stops: const [0.0, 0.45, 1.0],
    ).createShader(bounds);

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
    canvas.drawPath(glyph, Paint()..shader = shader);
    final signal = Paint()
      ..shader = shader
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
      oldDelegate.primary != primary || oldDelegate.isDark != isDark;
}
