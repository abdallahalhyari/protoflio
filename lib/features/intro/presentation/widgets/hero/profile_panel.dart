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
    final isDark = context.isDarkMode;
    final radius = BorderRadius.circular(isWide ? 28 : 18);
    final photo = PortraitReveal(
      animation: reveal,
      child: AspectRatio(
        aspectRatio: isWide ? 1.05 : 0.88,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: radius,
            boxShadow: AppElevation.floating(isDark),
          ),
          foregroundDecoration: BoxDecoration(
            borderRadius: radius,
            border: Border.all(
              color: isDark
                  ? Colors.white.withValues(alpha: 0.16)
                  : AppColors.ink900.withValues(alpha: 0.10),
            ),
          ),
          clipBehavior: Clip.antiAlias,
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
