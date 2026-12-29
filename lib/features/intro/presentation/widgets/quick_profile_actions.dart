import 'package:flutter/material.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/contact/presentation/widgets/vcard_qr_dialog.dart';
import 'package:profile/shared/utils/external_url.dart';
import 'package:profile/shared/widgets/primary_button.dart';
import 'package:profile/shared/utils/mailto.dart';

class QuickProfileActions extends StatelessWidget {
  final VoidCallback onDownloadResume;
  final VoidCallback onCopySummary;
  final String email;
  final String linkedIn;

  const QuickProfileActions({
    super.key,
    required this.onDownloadResume,
    required this.onCopySummary,
    required this.email,
    required this.linkedIn,
  });

  Future<void> _open(BuildContext context, String url, String event) =>
      openExternalUrl(context, url, analyticsEvent: event);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final btnStyle = context.tonalButtonStyle();

    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        PrimaryButton(
          key: const Key('quick_profile_cv'),
          size: PrimaryButtonSize.sm,
          onPressed: () {
            SoundService.instance.playClick();
            onDownloadResume();
          },
          icon: Icons.download_rounded,
          label: l10n.introDownloadResume,
        ),
        OutlinedButton.icon(
          onPressed: () => _open(
              context, mailtoUri(email).toString(), 'quick_profile_email'),
          icon: Icon(
            Icons.mail_outline_rounded,
            size: 17,
            color: context.mutedText,
          ),
          label: Text(l10n.quickProfileEmail),
          style: btnStyle,
        ),
        OutlinedButton.icon(
          onPressed: () => _open(context, linkedIn, 'quick_profile_linkedin'),
          icon: Icon(
            Icons.open_in_new_rounded,
            size: 16,
            color: context.mutedText,
          ),
          label: const Text('LinkedIn'),
          style: btnStyle,
        ),
        OutlinedButton.icon(
          onPressed: () {
            SoundService.instance.playClick();
            VCardQrDialog.show(context);
          },
          icon: Icon(
            Icons.qr_code_2_rounded,
            size: 17,
            color: context.accentText,
          ),
          label: Text(l10n.quickProfileVcard),
          style: btnStyle,
        ),
        OutlinedButton.icon(
          key: const Key('quick_profile_copy'),
          onPressed: onCopySummary,
          icon: Icon(
            Icons.content_copy_rounded,
            size: 16,
            color: context.accentText,
          ),
          label: Text(l10n.quickProfileCopy),
          style: btnStyle,
        ),
      ],
    );
  }
}
