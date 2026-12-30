part of 'vcard_qr_dialog.dart';

class _VCardQrPlate extends StatelessWidget {
  const _VCardQrPlate({
    required this.data,
    required this.reticleColor,
  });

  final String data;
  final Color reticleColor;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      foregroundPainter: _QrReticlePainter(color: reticleColor),
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.cardStock,
            borderRadius: BorderRadius.circular(AppRadius.card),
            border: Border.all(
              color: reticleColor.withValues(alpha: 0.45),
            ),
          ),
          child: QrImageView(
            data: data,
            size: 196,
            padding: const EdgeInsets.all(4),
            eyeStyle: const QrEyeStyle(
              eyeShape: QrEyeShape.square,
              color: AppColors.ink950,
            ),
            dataModuleStyle: const QrDataModuleStyle(
              dataModuleShape: QrDataModuleShape.square,
              color: AppColors.ink950,
            ),
            errorCorrectionLevel: QrErrorCorrectLevel.M,
          ),
        ),
      ),
    );
  }
}

class _VCardIdentityPlate extends StatelessWidget {
  const _VCardIdentityPlate({
    required this.l10n,
    required this.accent,
  });

  final AppLocalizations l10n;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.smd,
      ),
      decoration: BoxDecoration(
        color: context.tonalSurface,
        borderRadius: BorderRadius.circular(AppRadius.control),
      ),
      child: Column(
        children: [
          Text(
            '${l10n.cardGivenName} ${l10n.cardSurname}',
            style: TextStyle(
              fontFamily: AppTypography.headingFamily(rtl: rtl),
              fontSize: AppTypography.title,
              fontWeight: rtl ? FontWeight.w600 : FontWeight.w400,
              letterSpacing: rtl ? 0 : -0.3,
              height: 1.15,
              color: context.onSurface,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 3),
          Text(
            l10n.introRoleLine,
            style: TextStyle(
              fontSize: AppTypography.caption,
              color: accent,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 5),
          Text(
            '${ltrAlways(context, ProfileLinks.email)} · '
            '${ltrAlways(context, ProfileLinks.phoneDisplay)}',
            style: TextStyle(
              fontFamily: AppTypography.bodyFont,
              fontSize: AppTypography.label,
              color: context.mutedText,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _QrReticlePainter extends CustomPainter {
  const _QrReticlePainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withValues(alpha: 0.72)
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 1.6;

    const arm = 12.0;
    const r = 5.0;
    final w = size.width;
    final h = size.height;

    final tl = Path()
      ..moveTo(0, arm)
      ..lineTo(0, r)
      ..quadraticBezierTo(0, 0, r, 0)
      ..lineTo(arm, 0);
    canvas.drawPath(tl, paint);

    final tr = Path()
      ..moveTo(w - arm, 0)
      ..lineTo(w - r, 0)
      ..quadraticBezierTo(w, 0, w, r)
      ..lineTo(w, arm);
    canvas.drawPath(tr, paint);

    final bl = Path()
      ..moveTo(0, h - arm)
      ..lineTo(0, h - r)
      ..quadraticBezierTo(0, h, r, h)
      ..lineTo(arm, h);
    canvas.drawPath(bl, paint);

    final br = Path()
      ..moveTo(w - arm, h)
      ..lineTo(w - r, h)
      ..quadraticBezierTo(w, h, w, h - r)
      ..lineTo(w, h - arm);
    canvas.drawPath(br, paint);
  }

  @override
  bool shouldRepaint(_QrReticlePainter oldDelegate) =>
      oldDelegate.color != color;
}
