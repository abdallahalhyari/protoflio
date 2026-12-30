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
import 'package:profile/shared/widgets/secondary_button.dart';
import 'package:profile/shared/widgets/tactile_interaction.dart';
import 'package:qr_flutter/qr_flutter.dart';

part 'vcard_qr_plates.dart';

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
    final theme = Theme.of(context);
    final accent = context.accentText;
    final l10n = AppLocalizations.of(context)!;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final reticleColor = _copied ? context.statusPositive : accent;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Container(
        width: 388,
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: context.modalCardDecoration(strongBorder: true),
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
                  const TactilePressWrapper(
                    child: PortfolioCloseButton(),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md + 4),

              // Flat Optical QR Plate with precision vector corner reticles
              _VCardQrPlate(
                data: VCardQrDialog.vCardData,
                reticleColor: reticleColor,
              ),
              const SizedBox(height: AppSpacing.md + 2),

              // Flat Tonal Credential Summary Plate
              _VCardIdentityPlate(l10n: l10n, accent: accent),
              const SizedBox(height: AppSpacing.md + 2),

              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: SecondaryButton(
                      label: l10n.vcardCopyText,
                      icon: _copied ? Icons.check_rounded : Icons.copy_rounded,
                      iconSize: 16,
                      iconColor: _copied
                          ? context.adaptiveAccentText(context.statusPositive)
                          : context.onSurface,
                      minHeight: 44,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 12,
                      ),
                      onPressed: () => _copyVCard(context, l10n),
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
