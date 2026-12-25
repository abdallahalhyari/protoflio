import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:profile/core/config/profile_links.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/widgets/app_toast.dart';
import 'package:profile/shared/widgets/portfolio_dialog.dart';

/// Interactive Recruiter vCard Modal. Renders an ultra-clean, high-precision
/// scannable vCard QR code with sleek cards, clear metadata, and one-tap copy.
class VCardQrDialog extends StatelessWidget {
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
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final theme = Theme.of(context);
    final accent = theme.colorScheme.primary;
    final l10n = AppLocalizations.of(context)!;
    final rtl = Directionality.of(context) == TextDirection.rtl;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Container(
        width: 380,
        padding: const EdgeInsets.all(24),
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
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: accent.withValues(alpha: AppAlpha.hover),
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Icon(Icons.qr_code_scanner_rounded,
                        color: accent, size: 18),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.vcardDialogTitle,
                          style: TextStyle(
                            fontFamily: AppTypography.headingFamily(rtl: rtl),
                            fontSize: rtl ? AppTypography.lead + 2 : 24,
                            fontWeight: rtl ? FontWeight.w600 : FontWeight.w400,
                            letterSpacing: rtl ? 0 : -0.35,
                            height: 1.12,
                            color: context.onSurface,
                          ),
                        ),
                        Text(
                          l10n.vcardScanHint,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: context.mutedText,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    constraints:
                        const BoxConstraints(minWidth: 44, minHeight: 44),
                    style: IconButton.styleFrom(
                      backgroundColor: context.tonalSurface,
                      shape: const CircleBorder(),
                      side: BorderSide(color: context.glassBorder),
                    ),
                    icon: Icon(Icons.close_rounded,
                        size: 18, color: context.onSurface),
                    tooltip: l10n.closeTooltip,
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Crisp White QR Card with champagne-gold hairline frame
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppRadius.card),
                  border: Border.all(
                    color: AppColors.gold.withValues(alpha: 0.55),
                  ),
                  boxShadow: AppElevation.subtle(false),
                ),
                child: QrImageView(
                  data: vCardData,
                  size: 200,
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
              const SizedBox(height: 18),

              // Profile Summary Pill
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: context.tonalSurface,
                  borderRadius: BorderRadius.circular(AppRadius.control),
                  border: Border.all(color: context.glassBorder),
                ),
                child: Column(
                  children: [
                    Text(
                      'Abdallah Alhyari',
                      style: TextStyle(
                        fontFamily: AppTypography.editorialFont,
                        fontSize: AppTypography.title + 2,
                        fontWeight: FontWeight.w400,
                        letterSpacing: -0.3,
                        height: 1.15,
                        color: context.onSurface,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n.introRoleLine,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: accent,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${ProfileLinks.email} · ${ProfileLinks.phoneDisplay}',
                      style: theme.textTheme.labelSmall?.copyWith(
                        fontFamily: AppTypography.monoFont,
                        color: context.mutedText,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        HapticFeedback.lightImpact();
                        Clipboard.setData(const ClipboardData(text: vCardData));
                        AppToast.show(context, message: l10n.vcardCopied);
                      },
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(AppRadius.control),
                        ),
                      ),
                      icon: const Icon(Icons.copy_rounded, size: 16),
                      label: Text(l10n.vcardCopyText),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () {
                        HapticFeedback.lightImpact();
                        Navigator.of(context).pop();
                      },
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(AppRadius.control),
                        ),
                      ),
                      icon: const Icon(Icons.check_rounded, size: 16),
                      label: Text(l10n.done),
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
