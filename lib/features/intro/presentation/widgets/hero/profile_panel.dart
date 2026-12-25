import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/intro/presentation/widgets/hero_motion.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/utils/career_facts.dart';
import 'package:profile/shared/widgets/retrying_asset_image.dart';

/// The portrait sits over the nested copper turns of a contactless card.
class ProfilePanel extends StatelessWidget {
  const ProfilePanel({super.key, required this.isWide, required this.reveal});

  final bool isWide;
  final Animation<double> reveal;

  @override
  Widget build(BuildContext context) {
    final photo = PortraitReveal(
      animation: reveal,
      child: AspectRatio(
        aspectRatio: isWide ? 1.05 : 0.88,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(isWide ? 28 : 18),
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
    );
  }
}

class _Antenna extends CustomPainter {
  const _Antenna();

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = Offset.zero & size;
    canvas.drawRect(bounds, Paint()..color = AppColors.portraitStock);
    final unit = size.shortestSide;
    final trace = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = unit * 0.007
      ..color = AppColors.portraitTrace;
    canvas.translate(size.width * 0.53, size.height * 0.58);
    canvas.rotate(-0.42);
    final coil = Rect.fromCenter(
        center: Offset.zero,
        width: size.width * 1.32,
        height: size.height * 0.92);
    for (var i = 0; i < 6; i++) {
      final inset = unit * i * 0.035;
      canvas.drawRRect(
          RRect.fromRectAndRadius(
              coil.deflate(inset), Radius.circular(unit * 0.24 - inset)),
          trace);
    }
  }

  @override
  bool shouldRepaint(_Antenna oldDelegate) => false;
}
