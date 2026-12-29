import 'package:flutter/material.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/primary_button.dart';
import 'package:profile/shared/widgets/secondary_button.dart';

class IntroCtaRow extends StatelessWidget {
  const IntroCtaRow({
    super.key,
    required this.onViewWork,
    required this.onContact,
    this.alignStart = false,
  });

  final VoidCallback onViewWork;
  final VoidCallback onContact;
  final bool alignStart;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final actions = [
      MergeSemantics(
        child: PrimaryButton(
          label: loc.viewMyWork,
          trailingIcon: Icons.arrow_forward_rounded,
          onPressed: () {
            SoundService.instance.playClick();
            onViewWork();
          },
        ),
      ),
      SecondaryButton(
        label: loc.introEmailMe,
        icon: Icons.mail_outline_rounded,
        minHeight: 52,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        tintBackgroundOnRest: false,
        accentForegroundOnHover: true,
        onPressed: () {
          SoundService.instance.playClick();
          Analytics.ctaStartConversation();
          onContact();
        },
      ),
    ];
    return LayoutBuilder(builder: (context, constraints) {
      if (constraints.maxWidth < 410 ||
          MediaQuery.textScalerOf(context).scale(14) > 18) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [actions.first, const SizedBox(height: 12), actions.last],
        );
      }
      return Wrap(
        spacing: 12,
        runSpacing: 10,
        crossAxisAlignment: WrapCrossAlignment.center,
        alignment: alignStart ? WrapAlignment.start : WrapAlignment.center,
        children: actions,
      );
    });
  }
}
