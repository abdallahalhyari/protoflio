import 'package:flutter/material.dart';
import 'package:profile/core/theme/tokens.dart';

/// Continuous studio-lit architectural canvas behind the desktop pager and
/// mobile feed. Painted once inside a [RepaintBoundary] for zero frame cost.
class PageBackground extends StatelessWidget {
  const PageBackground({super.key, required this.child, this.overlay});

  final Widget child;
  final Color? overlay;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final base = Theme.of(context).scaffoldBackgroundColor;
    final fill = overlay == null ? base : Color.alphaBlend(overlay!, base);

    return RepaintBoundary(
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: fill,
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDark
                ? const [
                    AppColors.stageDarkStart,
                    AppColors.stageDarkMid,
                    AppColors.stageDarkEnd,
                  ]
                : const [
                    AppColors.stageLightStart,
                    AppColors.stageLightMid,
                    AppColors.stageLightEnd,
                  ],
            stops: const [0.0, 0.48, 1.0],
          ),
        ),
        child: CustomPaint(
          painter: _StudioAtmospherePainter(isDark: isDark),
          child: child,
        ),
      ),
    );
  }
}

/// Soft dual-source atelier lighting and whisper-fine contactless arcs behind
/// the portrait and section stages. Painted once inside a [RepaintBoundary].
class _StudioAtmospherePainter extends CustomPainter {
  const _StudioAtmospherePainter({required this.isDark});

  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;

    final maxSide = size.longestSide;

    // Key light: warm champagne-gold reflection top-right behind the portrait.
    final keyCenter = Offset(size.width * 0.78, size.height * 0.16);
    final keyColor = isDark ? AppColors.gold : AppColors.cardStock;
    final keyPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          keyColor.withValues(alpha: isDark ? 0.08 : 0.68),
          keyColor.withValues(alpha: 0),
        ],
      ).createShader(
          Rect.fromCircle(center: keyCenter, radius: maxSide * 0.58));
    canvas.drawRect(Offset.zero & size, keyPaint);

    // Subtle counter-fill: quiet guilloche-teal depth bottom-left.
    final fillCenter = Offset(size.width * 0.12, size.height * 0.88);
    final fillColor = isDark ? AppColors.teal : AppColors.gold;
    final fillPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          fillColor.withValues(alpha: isDark ? 0.036 : 0.032),
          fillColor.withValues(alpha: 0),
        ],
      ).createShader(
          Rect.fromCircle(center: fillCenter, radius: maxSide * 0.48));
    canvas.drawRect(Offset.zero & size, fillPaint);

    // Whisper-fine architectural guilloche arcs echoing the credential plate.
    final arcOrigin = Offset(size.width * 0.92, size.height * 0.12);
    final arcPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.85
      ..color = (isDark ? AppColors.gold : AppColors.goldDeep)
          .withValues(alpha: isDark ? 0.045 : 0.045);
    for (final factor in const [0.34, 0.46, 0.58]) {
      canvas.drawCircle(arcOrigin, maxSide * factor, arcPaint);
    }
  }

  @override
  bool shouldRepaint(_StudioAtmospherePainter oldDelegate) =>
      oldDelegate.isDark != isDark;
}
