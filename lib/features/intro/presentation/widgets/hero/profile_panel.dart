import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/intro/presentation/widgets/hero_motion.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/utils/career_facts.dart';
import 'package:profile/shared/widgets/retrying_asset_image.dart';
import 'package:profile/shared/widgets/specular_spotlight.dart';

/// The portrait sits over the nested copper turns of a contactless card.
class ProfilePanel extends StatelessWidget {
  const ProfilePanel({super.key, required this.isWide, required this.reveal});

  final bool isWide;
  final Animation<double> reveal;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final radiusValue = isWide ? 28.0 : 18.0;
    final radius = BorderRadius.circular(radiusValue);
    final cardFace = Container(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: AppElevation.floating(isDark),
      ),
      foregroundDecoration: BoxDecoration(
        borderRadius: radius,
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.18)
              : AppColors.ink900.withValues(alpha: 0.10),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: SpecularSpotlight(
        borderRadius: radiusValue,
        tint: Colors.white,
        radius: 300,
        intensity: isDark ? 0.16 : 0.22,
        child: CustomPaint(
          painter: const _Antenna(),
          child: RetryingAssetImage(
            'assets/my_image.webp',
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
            filterQuality: FilterQuality.high,
            semanticLabel: AppLocalizations.of(context)!.semanticPortrait,
          ),
        ),
      ),
    );
    final photo = PortraitReveal(
      animation: reveal,
      child: AspectRatio(
        aspectRatio: isWide ? 1.05 : 0.88,
        child: isWide ? _CredentialTilt(child: cardFace) : cardFace,
      ),
    );
    if (!isWide) return photo;
    return SizedBox(
      width: (MediaQuery.sizeOf(context).height * 0.58).clamp(340.0, 544.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          photo,
          const SizedBox(height: AppSpacing.md),
          ProfileFacts(reveal: reveal),
        ],
      ),
    );
  }
}

/// Subtle physical card tilt on desktop mouse hover (<= 2.2 degrees), giving
/// the contactless credential portrait tactile depth without hurting reading
/// stillness. Disabled under [AppMedia.reduceMotion].
class _CredentialTilt extends StatefulWidget {
  const _CredentialTilt({required this.child});
  final Widget child;

  @override
  State<_CredentialTilt> createState() => _CredentialTiltState();
}

class _CredentialTiltState extends State<_CredentialTilt> {
  Offset _normalized = Offset.zero;

  void _onHover(PointerEvent event, Size size) {
    if (event.kind != PointerDeviceKind.mouse || size.isEmpty) return;
    final dx = ((event.localPosition.dx / size.width) * 2 - 1).clamp(-1.0, 1.0);
    final dy =
        ((event.localPosition.dy / size.height) * 2 - 1).clamp(-1.0, 1.0);
    setState(() => _normalized = Offset(dx, dy));
  }

  void _onExit(PointerEvent _) {
    if (_normalized != Offset.zero) {
      setState(() => _normalized = Offset.zero);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (AppMedia.reduceMotion(context)) return widget.child;
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.biggest;
        return MouseRegion(
          onHover: (e) => _onHover(e, size),
          onExit: _onExit,
          child: TweenAnimationBuilder<Offset>(
            tween: Tween<Offset>(end: _normalized),
            duration:
                _normalized == Offset.zero ? AppMotion.entry : AppMotion.xs,
            curve: AppMotion.easeOutSnappy,
            builder: (context, offset, child) {
              const maxTilt = 0.036; // ~2.1 degrees
              final matrix = Matrix4.identity()
                ..setEntry(3, 2, 0.0012)
                ..rotateX(-offset.dy * maxTilt)
                ..rotateY(offset.dx * maxTilt);
              return Transform(
                alignment: Alignment.center,
                transform: matrix,
                child: child,
              );
            },
            child: widget.child,
          ),
        );
      },
    );
  }
}

class ProfileFacts extends StatelessWidget {
  const ProfileFacts({super.key, required this.reveal});
  final Animation<double> reveal;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return HeroStep(
      animation: reveal,
      begin: 0.46,
      end: 0.94,
      rise: 0.12,
      child: Container(
        padding: const EdgeInsets.only(top: AppSpacing.sm + 2),
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: context.divider)),
        ),
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: AppSpacing.smd,
          runSpacing: AppSpacing.xs,
          children: [
            Text(l.aboutExperienceValue(CareerFacts.yearsOfExperience()),
                style: TextStyle(
                    fontSize: AppTypography.body,
                    fontWeight: FontWeight.w600,
                    color: context.onSurface)),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: context.sequenceLine,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(l.coverBrno,
                      style: TextStyle(
                          fontSize: AppTypography.body,
                          height: 1.45,
                          color: context.mutedText)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Antenna extends CustomPainter {
  const _Antenna();

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = Offset.zero & size;
    // Brushed studio champagne-gold plate with soft directional lighting.
    final stock = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          AppColors.portraitStockLight,
          AppColors.portraitStock,
          AppColors.portraitStockDeep,
        ],
        stops: [0.0, 0.52, 1.0],
      ).createShader(bounds);
    canvas.drawRect(bounds, stock);

    final unit = size.shortestSide;
    canvas.save();
    canvas.translate(size.width * 0.53, size.height * 0.58);
    canvas.rotate(-0.42);
    final coil = Rect.fromCenter(
        center: Offset.zero,
        width: size.width * 1.32,
        height: size.height * 0.92);
    for (var i = 0; i < 6; i++) {
      final inset = unit * i * 0.035;
      final trace = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = unit * (i.isEven ? 0.0068 : 0.0046)
        ..color =
            AppColors.portraitTrace.withValues(alpha: i.isEven ? 0.85 : 0.55);
      canvas.drawRRect(
          RRect.fromRectAndRadius(
              coil.deflate(inset), Radius.circular(unit * 0.24 - inset)),
          trace);
    }
    canvas.restore();

    // Subtle bottom grounding vignette so the subject sits naturally on stock.
    final vignette = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Colors.transparent,
          AppColors.ink950.withValues(alpha: 0.14),
        ],
        stops: const [0.76, 1.0],
      ).createShader(bounds);
    canvas.drawRect(bounds, vignette);
  }

  @override
  bool shouldRepaint(_Antenna oldDelegate) => false;
}
