import 'dart:math' as math;

import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/widgets/specular_spotlight.dart';

export 'package:profile/features/contact/presentation/widgets/contact_portrait_plate.dart';

/// Flat polycarbonate dispatch card backed by precision-drawn contactless RF
/// guilloché arcs. Echoes the cover credential's antenna geometry without
/// gradients or resting drop shadows, and illuminates subtly on mouse hover or
/// when the email address is copied (`copied == true`).
class ContactDispatchCard extends StatefulWidget {
  const ContactDispatchCard({
    super.key,
    required this.child,
    required this.padding,
    this.copied = false,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final bool copied;

  @override
  State<ContactDispatchCard> createState() => _ContactDispatchCardState();
}

class _ContactDispatchCardState extends State<ContactDispatchCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final reduceMotion = AppMedia.reduceMotion(context);
    final targetHover = _hovered ? 1.0 : 0.0;
    final targetCopied = widget.copied ? 1.0 : 0.0;

    final borderColor = widget.copied
        ? context.statusPositive.withValues(alpha: isDark ? 0.45 : 0.38)
        : (_hovered ? context.glassBorderStrong : context.glassBorder);

    return MouseRegion(
      onEnter: (event) {
        if (event.kind != PointerDeviceKind.mouse) return;
        setState(() => _hovered = true);
      },
      onExit: (_) {
        if (_hovered) setState(() => _hovered = false);
      },
      child: SpecularSpotlight(
        child: AnimatedContainer(
          duration: reduceMotion ? Duration.zero : AppMotion.chipHover,
          curve: AppMotion.easeOutSnappy,
          decoration: BoxDecoration(
            color: context.cardGlass,
            borderRadius: BorderRadius.circular(AppRadius.container),
            border: Border.all(color: borderColor),
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            children: [
              Positioned.fill(
                child: ExcludeSemantics(
                  child: IgnorePointer(
                    child: RepaintBoundary(
                      child: TweenAnimationBuilder<double>(
                        tween: Tween<double>(end: targetHover),
                        duration:
                            reduceMotion ? Duration.zero : AppMotion.chipHover,
                        curve: AppMotion.easeOutSnappy,
                        builder: (context, hoverValue, _) {
                          return TweenAnimationBuilder<double>(
                            tween: Tween<double>(end: targetCopied),
                            duration: reduceMotion
                                ? AppMotion.reducedFade
                                : AppMotion.snap,
                            curve: AppMotion.easeOutSnappy,
                            builder: (context, copiedValue, __) {
                              return CustomPaint(
                                painter: _ContactlessGuillochePainter(
                                  goldInk: isDark
                                      ? AppColors.goldSoft
                                      : AppColors.goldDeep,
                                  tealInk: context.sequenceLine,
                                  positiveInk: context.statusPositive,
                                  isDark: isDark,
                                  isRtl: rtl,
                                  hoverProgress: hoverValue,
                                  copiedProgress: copiedValue,
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: widget.padding,
                child: widget.child,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ContactlessGuillochePainter extends CustomPainter {
  const _ContactlessGuillochePainter({
    required this.goldInk,
    required this.tealInk,
    required this.positiveInk,
    required this.isDark,
    required this.isRtl,
    required this.hoverProgress,
    required this.copiedProgress,
  });

  final Color goldInk;
  final Color tealInk;
  final Color positiveInk;
  final bool isDark;
  final bool isRtl;
  final double hoverProgress;
  final double copiedProgress;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;

    // Anchor the contactless RF origin to the trailing top corner so the
    // leading editorial title and email address sit on calm card stock.
    final originX = isRtl ? size.width * 0.08 : size.width * 0.92;
    final originY = size.height * 0.14;
    final origin = Offset(originX, originY);
    final unit = math.min(size.width, size.height).clamp(180.0, 420.0);

    final baseAlpha = isDark ? 0.075 : 0.065;
    final activeBoost = 0.055 * hoverProgress + 0.09 * copiedProgress;

    final arcPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    const radiiFactors = <double>[0.24, 0.38, 0.54, 0.72, 0.92];
    final startAngle = isRtl ? -0.15 : math.pi * 0.48;
    const sweepAngle = math.pi * 0.66;

    for (var i = 0; i < radiiFactors.length; i++) {
      final r = unit * radiiFactors[i];
      final isOuterPair = i >= 3;
      final baseColor = isOuterPair ? tealInk : goldInk;
      final blended = Color.lerp(baseColor, positiveInk, copiedProgress)!;
      final falloff = 1.0 - (i * 0.13);
      arcPaint
        ..strokeWidth = i == 0 ? 1.25 : 0.95
        ..color = blended.withValues(
          alpha: ((baseAlpha + activeBoost) * falloff).clamp(0.02, 0.24),
        );

      canvas.drawArc(
        Rect.fromCircle(center: origin, radius: r),
        startAngle,
        sweepAngle,
        false,
        arcPaint,
      );
    }

    // Subtle Brno meridian crosshair ticks on the outer calibration ring.
    final tickRadius = unit * radiiFactors[2];
    final tickPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0
      ..strokeCap = StrokeCap.round
      ..color = Color.lerp(goldInk, positiveInk, copiedProgress)!.withValues(
        alpha: ((baseAlpha + activeBoost) * 0.85).clamp(0.03, 0.20),
      );

    for (var step = 1; step <= 4; step++) {
      final angle = startAngle + (sweepAngle * (step / 5));
      final inner = Offset(
        origin.dx + math.cos(angle) * (tickRadius - 4),
        origin.dy + math.sin(angle) * (tickRadius - 4),
      );
      final outer = Offset(
        origin.dx + math.cos(angle) * (tickRadius + 4),
        origin.dy + math.sin(angle) * (tickRadius + 4),
      );
      canvas.drawLine(inner, outer, tickPaint);
    }
  }

  @override
  bool shouldRepaint(_ContactlessGuillochePainter oldDelegate) =>
      oldDelegate.goldInk != goldInk ||
      oldDelegate.tealInk != tealInk ||
      oldDelegate.positiveInk != positiveInk ||
      oldDelegate.isDark != isDark ||
      oldDelegate.isRtl != isRtl ||
      oldDelegate.hoverProgress != hoverProgress ||
      oldDelegate.copiedProgress != copiedProgress;
}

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
    final goldInk = isDark ? AppColors.goldSoft : AppColors.goldDeep;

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
