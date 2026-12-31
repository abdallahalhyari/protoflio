import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/utils/portrait_asset.dart';
import 'package:profile/shared/widgets/retrying_asset_image.dart';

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
          coverPortraitAsset(context),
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
