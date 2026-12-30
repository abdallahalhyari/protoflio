import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';

/// Bespoke flat vector ISO/IEC 7816 smart-card contact plate & NFC wave seal.
/// Shifts its contactless signal arcs to [SurfaceTone.statusPositive] when the
/// visitor copies the direct email address.
class ContactlessChipEmblem extends StatelessWidget {
  const ContactlessChipEmblem({
    super.key,
    this.copied = false,
    this.size = 44,
  });

  final bool copied;
  final double size;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final reduceMotion = AppMedia.reduceMotion(context);
    final goldInk = context.accentText;

    return ExcludeSemantics(
      child: RepaintBoundary(
        child: TweenAnimationBuilder<double>(
          tween: Tween<double>(end: copied ? 1.0 : 0.0),
          duration: reduceMotion ? AppMotion.reducedFade : AppMotion.snap,
          curve: AppMotion.easeOutSnappy,
          builder: (context, progress, _) {
            final borderTone = Color.lerp(
              goldInk.withValues(alpha: isDark ? 0.34 : 0.26),
              context.statusPositive.withValues(alpha: 0.55),
              progress,
            )!;
            return Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                color: context.tonalSurface,
                borderRadius: BorderRadius.circular(AppRadius.control),
                border: Border.all(color: borderTone),
              ),
              child: CustomPaint(
                painter: _SmartCardSealPainter(
                  plateInk: goldInk,
                  waveInk:
                      Color.lerp(goldInk, context.statusPositive, progress)!,
                  fillTone: goldInk.withValues(alpha: isDark ? 0.14 : 0.10),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _SmartCardSealPainter extends CustomPainter {
  const _SmartCardSealPainter({
    required this.plateInk,
    required this.waveInk,
    required this.fillTone,
  });

  final Color plateInk;
  final Color waveInk;
  final Color fillTone;

  @override
  void paint(Canvas canvas, Size size) {
    final sx = size.width / 44.0;
    final sy = size.height / 44.0;
    canvas.scale(sx, sy);

    // ISO smart-card contact pad on the left half.
    final chipRect = RRect.fromRectAndRadius(
      const Rect.fromLTWH(8.5, 13.5, 14.5, 17.0),
      const Radius.circular(3.0),
    );
    canvas.drawRRect(chipRect, Paint()..color = fillTone);

    final stroke = Paint()
      ..color = plateInk.withValues(alpha: 0.85)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.25;
    canvas.drawRRect(chipRect, stroke);

    // Precision contact pad subdivisions.
    final innerStroke = Paint()
      ..color = plateInk.withValues(alpha: 0.55)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.95;
    canvas.drawLine(
        const Offset(13.3, 13.8), const Offset(13.3, 30.2), innerStroke);
    canvas.drawLine(
        const Offset(18.2, 13.8), const Offset(18.2, 30.2), innerStroke);
    canvas.drawLine(
        const Offset(8.8, 19.2), const Offset(13.3, 19.2), innerStroke);
    canvas.drawLine(
        const Offset(18.2, 19.2), const Offset(22.7, 19.2), innerStroke);
    canvas.drawLine(
        const Offset(8.8, 24.8), const Offset(13.3, 24.8), innerStroke);
    canvas.drawLine(
        const Offset(18.2, 24.8), const Offset(22.7, 24.8), innerStroke);

    // Three contactless RF arcs radiating to the right.
    final wavePaint = Paint()
      ..color = waveInk
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 1.5;

    const waveCenter = Offset(22.5, 22.0);
    for (final radius in const <double>[5.2, 8.8, 12.4]) {
      canvas.drawArc(
        Rect.fromCircle(center: waveCenter, radius: radius),
        -0.62,
        1.24,
        false,
        wavePaint,
      );
    }
  }

  @override
  bool shouldRepaint(_SmartCardSealPainter oldDelegate) =>
      oldDelegate.plateInk != plateInk ||
      oldDelegate.waveInk != waveInk ||
      oldDelegate.fillTone != fillTone;
}
