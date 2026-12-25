import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/intro/presentation/widgets/hero_motion.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/utils/career_facts.dart';
import 'package:profile/shared/widgets/retrying_asset_image.dart';
import 'package:profile/shared/widgets/specular_spotlight.dart';

/// The portrait sits over the fine arcs of the contactless signature.
class ProfilePanel extends StatelessWidget {
  const ProfilePanel({super.key, required this.isWide, required this.reveal});

  final bool isWide;
  final Animation<double> reveal;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final radiusValue = isWide ? AppRadius.container : AppRadius.control;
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
              ? AppColors.goldSoft.withValues(alpha: 0.42)
              : AppColors.ink900.withValues(alpha: 0.10),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: SpecularSpotlight(
        borderRadius: radiusValue,
        tint: Colors.white,
        radius: 300,
        intensity: isDark ? 0.10 : 0.12,
        showTopRim: isWide,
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
            Text(l.coverBrno,
                style: TextStyle(
                    fontSize: AppTypography.body,
                    height: 1.45,
                    color: context.mutedText)),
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
    // Keep the warmest light behind the head. The fine concentric arcs
    // echo the two strokes of the signature in the header.
    final stock = Paint()
      ..shader = const RadialGradient(
        center: Alignment(-0.35, -0.48),
        radius: 0.82,
        colors: [
          AppColors.portraitStockLight,
          AppColors.portraitStock,
          AppColors.portraitStockDeep,
        ],
        stops: [0, 0.52, 1],
      ).createShader(bounds);
    canvas.drawRect(bounds, stock);

    final unit = size.shortestSide;
    final center = Offset(size.width * .44, size.height * .68);
    final stroke = Paint()..style = PaintingStyle.stroke;
    for (final radius in const [.445, .465, .59]) {
      stroke
        ..strokeWidth = unit > 250 ? 1 : .65
        ..color = AppColors.portraitTrace.withValues(
          alpha: radius == .445 ? .7 : .34,
        );
      canvas.drawCircle(center, unit * radius, stroke);
    }
  }

  @override
  bool shouldRepaint(_Antenna oldDelegate) => false;
}
