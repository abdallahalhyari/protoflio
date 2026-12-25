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

/// Delicate top-edge studio lighting: warm champagne key-light on the upper
/// start edge and a faint surgical-teal rim on the opposite corner.
class _StudioAtmospherePainter extends CustomPainter {
  const _StudioAtmospherePainter({required this.isDark});

  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;

    final maxSide = size.longestSide;

    // Upper-left warm key-light
    final keyCenter = Offset(size.width * 0.16, -size.height * 0.08);
    final keyRadius = maxSide * 0.62;
    final keyPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          (isDark ? AppColors.gold : AppColors.portraitStockLight)
              .withValues(alpha: isDark ? 0.055 : 0.14),
          Colors.transparent,
        ],
      ).createShader(Rect.fromCircle(center: keyCenter, radius: keyRadius));
    canvas.drawRect(Offset.zero & size, keyPaint);

    // Upper-right surgical-teal ambient bloom
    final rimCenter = Offset(size.width * 0.88, size.height * 0.06);
    final rimRadius = maxSide * 0.52;
    final rimPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          (isDark ? AppColors.tealLight : AppColors.teal)
              .withValues(alpha: isDark ? 0.045 : 0.045),
          Colors.transparent,
        ],
      ).createShader(Rect.fromCircle(center: rimCenter, radius: rimRadius));
    canvas.drawRect(Offset.zero & size, rimPaint);

    // Subtle precision architectural dot-matrix fading softly from the top stage.
    const spacing = 28.0;
    final dotColor = isDark ? Colors.white : AppColors.ink900;
    final maxFadeY = size.height * 0.62;
    if (maxFadeY > spacing) {
      final dotPaint = Paint()..style = PaintingStyle.fill;
      for (var y = spacing * 0.5; y < maxFadeY; y += spacing) {
        final vFade = (1.0 - (y / maxFadeY)).clamp(0.0, 1.0);
        final alpha = (isDark ? 0.052 : 0.055) * vFade * vFade;
        if (alpha < 0.005) continue;
        dotPaint.color = dotColor.withValues(alpha: alpha);
        for (var x = spacing * 0.5; x < size.width; x += spacing) {
          canvas.drawCircle(Offset(x, y), 1.0, dotPaint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(_StudioAtmospherePainter oldDelegate) =>
      oldDelegate.isDark != isDark;
}
