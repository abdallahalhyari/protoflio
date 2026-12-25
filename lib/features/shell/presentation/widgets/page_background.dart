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

/// Soft reflected light behind the portrait and the section stage.
class _StudioAtmospherePainter extends CustomPainter {
  const _StudioAtmospherePainter({required this.isDark});

  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;

    final maxSide = size.longestSide;

    final center = Offset(size.width * 0.78, size.height * 0.16);
    final light = isDark ? AppColors.gold : AppColors.cardStock;
    final paint = Paint()
      ..shader = RadialGradient(
        colors: [
          light.withValues(alpha: isDark ? 0.066 : 0.62),
          light.withValues(alpha: 0),
        ],
      ).createShader(Rect.fromCircle(center: center, radius: maxSide * 0.58));
    canvas.drawRect(Offset.zero & size, paint);
  }

  @override
  bool shouldRepaint(_StudioAtmospherePainter oldDelegate) =>
      oldDelegate.isDark != isDark;
}
