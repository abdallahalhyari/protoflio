import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:profile/core/config/profile_links.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/contact/presentation/widgets/contact_dispatch_art.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/utils/bidi.dart';
import 'package:profile/shared/widgets/app_toast.dart';
import 'package:profile/shared/widgets/portfolio_dialog.dart';
import 'package:qr_flutter/qr_flutter.dart';

/// Interactive Recruiter vCard Modal. Renders a high-precision scannable vCard
/// QR pass framed by flat optical reticles, contactless smart-card emblem,
/// localized RTL-safe metadata, and tactile one-tap copy confirmation.
class VCardQrDialog extends StatefulWidget {
  const VCardQrDialog({super.key});

  static const String vCardData = '''BEGIN:VCARD
VERSION:3.0
N:Alhyari;Abdallah;;;
FN:Abdallah Alhyari
TITLE:Senior Mobile Engineer (Flutter & Android)
ORG:NatHealth
EMAIL;TYPE=INTERNET,PREF:${ProfileLinks.email}
TEL;TYPE=CELL:${ProfileLinks.phoneRaw}
URL:https://alhyari.web.app/
URL;TYPE=LinkedIn:${ProfileLinks.linkedIn}
END:VCARD''';

  static Future<void> show(BuildContext context) {
    return showPortfolioDialog<void>(
      context: context,
      builder: (_) => const VCardQrDialog(),
    );
  }

  @override
  State<VCardQrDialog> createState() => _VCardQrDialogState();
}

class _VCardQrDialogState extends State<VCardQrDialog> {
  Timer? _resetTimer;
  bool _copied = false;

  @override
  void dispose() {
    _resetTimer?.cancel();
    super.dispose();
  }

  void _copyVCard(BuildContext context, AppLocalizations l10n) {
    HapticFeedback.lightImpact();
    Clipboard.setData(const ClipboardData(text: VCardQrDialog.vCardData));
    _resetTimer?.cancel();
    setState(() => _copied = true);
    _resetTimer = Timer(AppMotion.toast, () {
      if (!mounted) return;
      setState(() => _copied = false);
    });
    AppToast.show(context, message: l10n.vcardCopied);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final theme = Theme.of(context);
    final accent = context.accentText;
    final l10n = AppLocalizations.of(context)!;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final reticleColor = _copied
        ? context.statusPositive
        : (isDark ? AppColors.goldSoft : AppColors.goldDeep);

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Container(
        width: 388,
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: context.modalSurface,
          borderRadius: BorderRadius.circular(AppRadius.container),
          border: Border.all(color: context.glassBorderStrong),
          boxShadow: AppElevation.modal(isDark),
        ),
        // Scrolls on short windows (a 600px-tall laptop) instead of
        // clipping the QR code and the buttons under it.
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header Bar
              Row(
                children: [
                  ContactlessChipEmblem(copied: _copied, size: 38),
                  const SizedBox(width: AppSpacing.smd),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.vcardDialogTitle,
                          style: TextStyle(
                            fontFamily: AppTypography.headingFamily(rtl: rtl),
                            fontSize:
                                rtl ? AppTypography.lead : AppTypography.title,
                            fontWeight: rtl ? FontWeight.w600 : FontWeight.w400,
                            letterSpacing: rtl ? 0 : -0.3,
                            height: 1.15,
                            color: context.onSurface,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n.vcardScanHint,
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontSize: AppTypography.caption,
                            color: context.mutedText,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  TactilePressWrapper(
                    child: IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      constraints:
                          const BoxConstraints(minWidth: 44, minHeight: 44),
                      style: IconButton.styleFrom(
                        backgroundColor: context.tonalSurface,
                        shape: const CircleBorder(),
                        side: BorderSide(color: context.glassBorder),
                      ),
                      icon: Icon(
                        Icons.close_rounded,
                        size: 18,
                        color: context.onSurface,
                      ),
                      tooltip: l10n.closeTooltip,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md + 4),

              // Flat Optical QR Plate with precision vector corner reticles
              CustomPaint(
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
                      data: VCardQrDialog.vCardData,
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
              ),
              const SizedBox(height: AppSpacing.md + 2),

              // Flat Tonal Credential Summary Plate
              Container(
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
              ),
              const SizedBox(height: AppSpacing.md + 2),

              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: TactilePressWrapper(
                      child: OutlinedButton.icon(
                        onPressed: () => _copyVCard(context, l10n),
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(0, 44),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 12,
                          ),
                          foregroundColor: _copied
                              ? context
                                  .adaptiveAccentText(context.statusPositive)
                              : context.onSurface,
                          backgroundColor: context.tonalSurface,
                          side: BorderSide(
                            color: _copied
                                ? context.statusPositive.withValues(alpha: 0.50)
                                : context.glassBorder,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(AppRadius.control),
                          ),
                        ),
                        icon: Icon(
                          _copied ? Icons.check_rounded : Icons.copy_rounded,
                          size: 16,
                        ),
                        label: Text(l10n.vcardCopyText),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm + 2),
                  Expanded(
                    child: TactilePressWrapper(
                      child: FilledButton.icon(
                        onPressed: () {
                          HapticFeedback.lightImpact();
                          Navigator.of(context).pop();
                        },
                        style: FilledButton.styleFrom(
                          minimumSize: const Size(0, 44),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(AppRadius.control),
                          ),
                        ),
                        icon: const Icon(Icons.check_rounded, size: 16),
                        label: Text(l10n.done),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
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

    // Top-left bracket
    final tl = Path()
      ..moveTo(0, arm)
      ..lineTo(0, r)
      ..quadraticBezierTo(0, 0, r, 0)
      ..lineTo(arm, 0);
    canvas.drawPath(tl, paint);

    // Top-right bracket
    final tr = Path()
      ..moveTo(w - arm, 0)
      ..lineTo(w - r, 0)
      ..quadraticBezierTo(w, 0, w, r)
      ..lineTo(w, arm);
    canvas.drawPath(tr, paint);

    // Bottom-left bracket
    final bl = Path()
      ..moveTo(0, h - arm)
      ..lineTo(0, h - r)
      ..quadraticBezierTo(0, h, r, h)
      ..lineTo(arm, h);
    canvas.drawPath(bl, paint);

    // Bottom-right bracket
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
