import 'dart:math' as math;

import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/widgets/retrying_asset_image.dart';
import 'package:profile/shared/widgets/specular_spotlight.dart';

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
        borderRadius: AppRadius.container,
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

/// Editorial portrait frame on flat warm stock with fine concentric contactless
/// trace arcs and subtle mouse-only physical tilt (disabled under reduced
/// motion). Replaces raw gradient containers while echoing the cover portrait.
class ContactPortraitPlate extends StatefulWidget {
  const ContactPortraitPlate({
    super.key,
    required this.semanticLabel,
    this.width = 80,
    this.height = 96,
  });

  final String semanticLabel;
  final double width;
  final double height;

  @override
  State<ContactPortraitPlate> createState() => _ContactPortraitPlateState();
}

class _ContactPortraitPlateState extends State<ContactPortraitPlate> {
  Offset _tilt = Offset.zero;

  void _onHover(PointerEvent event) {
    if (event.kind != PointerDeviceKind.mouse) return;
    final dx =
        ((event.localPosition.dx / widget.width) * 2 - 1).clamp(-1.0, 1.0);
    final dy =
        ((event.localPosition.dy / widget.height) * 2 - 1).clamp(-1.0, 1.0);
    setState(() => _tilt = Offset(dx, dy));
  }

  void _onExit(PointerEvent _) {
    if (_tilt != Offset.zero) setState(() => _tilt = Offset.zero);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final reduceMotion = AppMedia.reduceMotion(context);
    final radius = BorderRadius.circular(AppRadius.control);

    final plate = Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        color: AppColors.portraitStock,
        borderRadius: radius,
      ),
      foregroundDecoration: BoxDecoration(
        borderRadius: radius,
        border: Border.all(
          color: isDark
              ? AppColors.goldSoft.withValues(alpha: 0.40)
              : AppColors.ink900.withValues(alpha: 0.12),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: CustomPaint(
        painter: const _FlatPortraitTracePainter(),
        child: RetryingAssetImage(
          'assets/my_image.webp',
          fit: BoxFit.cover,
          alignment: Alignment.topCenter,
          cacheWidth: 200,
          semanticLabel: widget.semanticLabel,
        ),
      ),
    );

    if (reduceMotion) return plate;

    return MouseRegion(
      onHover: _onHover,
      onExit: _onExit,
      child: TweenAnimationBuilder<Offset>(
        tween: Tween<Offset>(end: _tilt),
        duration: _tilt == Offset.zero ? AppMotion.entry : AppMotion.xs,
        curve: AppMotion.easeOutSnappy,
        builder: (context, offset, child) {
          const maxAngle = 0.032; // ~1.8 degrees
          final matrix = Matrix4.identity()
            ..setEntry(3, 2, 0.0014)
            ..rotateX(-offset.dy * maxAngle)
            ..rotateY(offset.dx * maxAngle);
          return Transform(
            alignment: Alignment.center,
            transform: matrix,
            child: child,
          );
        },
        child: plate,
      ),
    );
  }
}

class _FlatPortraitTracePainter extends CustomPainter {
  const _FlatPortraitTracePainter();

  @override
  void paint(Canvas canvas, Size size) {
    // Flat stepped warm stock circles instead of a gradient wash.
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = AppColors.portraitStockDeep,
    );
    canvas.drawCircle(
      Offset(size.width * 0.42, size.height * 0.34),
      size.longestSide * 0.62,
      Paint()..color = AppColors.portraitStock,
    );

    final unit = size.shortestSide;
    final center = Offset(size.width * 0.45, size.height * 0.66);
    final stroke = Paint()..style = PaintingStyle.stroke;
    for (final radius in const <double>[0.44, 0.56, 0.68]) {
      stroke
        ..strokeWidth = 0.8
        ..color = AppColors.portraitTrace.withValues(
          alpha: radius == 0.44 ? 0.55 : 0.28,
        );
      canvas.drawCircle(center, unit * radius, stroke);
    }
  }

  @override
  bool shouldRepaint(_FlatPortraitTracePainter oldDelegate) => false;
}

/// Wraps a pressable control with pointer-only tactile scale compression
/// (`scale(0.97)`, `AppMotion.micro` press / `AppMotion.xs` release,
/// `AppMotion.easeOutSnappy`) and optional mouse-only hover tracking without
/// adding nested accessibility controls or competing in the gesture arena.
class TactilePressWrapper extends StatefulWidget {
  const TactilePressWrapper({
    super.key,
    required this.child,
    this.pressedScale = 0.97,
    this.onHoverChanged,
  });

  final Widget child;
  final double pressedScale;
  final ValueChanged<bool>? onHoverChanged;

  @override
  State<TactilePressWrapper> createState() => _TactilePressWrapperState();
}

class _TactilePressWrapperState extends State<TactilePressWrapper> {
  bool _pressed = false;
  bool _hovered = false;

  void _setPressed(bool value) {
    if (_pressed == value || !mounted) return;
    setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = AppMedia.reduceMotion(context);
    return MouseRegion(
      onEnter: (event) {
        if (event.kind != PointerDeviceKind.mouse) return;
        if (!_hovered) {
          _hovered = true;
          widget.onHoverChanged?.call(true);
        }
      },
      onExit: (_) {
        if (_hovered) {
          _hovered = false;
          widget.onHoverChanged?.call(false);
        }
      },
      child: Listener(
        behavior: HitTestBehavior.translucent,
        onPointerDown: (_) => _setPressed(true),
        onPointerUp: (_) => _setPressed(false),
        onPointerCancel: (_) => _setPressed(false),
        child: AnimatedScale(
          scale: _pressed && !reduceMotion ? widget.pressedScale : 1.0,
          duration: reduceMotion
              ? Duration.zero
              : (_pressed ? AppMotion.micro : AppMotion.xs),
          curve: AppMotion.easeOutSnappy,
          child: widget.child,
        ),
      ),
    );
  }
}

/// Animated directional icon wrapper for external links or downloads on mouse
/// hover. Disabled under [AppMedia.reduceMotion].
class HoverNudgeIcon extends StatefulWidget {
  const HoverNudgeIcon({
    super.key,
    required this.builder,
    this.hoverOffset = const Offset(0.12, -0.08),
    this.pressedScale = 0.97,
  });

  final Widget Function(BuildContext context, Widget Function(Widget icon) wrap)
      builder;
  final Offset hoverOffset;
  final double pressedScale;

  @override
  State<HoverNudgeIcon> createState() => _HoverNudgeIconState();
}

class _HoverNudgeIconState extends State<HoverNudgeIcon> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = AppMedia.reduceMotion(context);
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final effectiveOffset = Offset(
      widget.hoverOffset.dx * (rtl ? -1 : 1),
      widget.hoverOffset.dy,
    );

    return TactilePressWrapper(
      pressedScale: widget.pressedScale,
      onHoverChanged: (value) {
        if (mounted) setState(() => _hovered = value);
      },
      child: widget.builder(context, (icon) {
        return AnimatedSlide(
          offset: _hovered && !reduceMotion ? effectiveOffset : Offset.zero,
          duration: reduceMotion
              ? Duration.zero
              : (_hovered ? AppMotion.chipHover : AppMotion.micro),
          curve: AppMotion.easeOutSnappy,
          child: icon,
        );
      }),
    );
  }
}
