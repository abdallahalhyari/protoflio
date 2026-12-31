import 'package:flutter/material.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/about/presentation/widgets/credential_holder_card.dart';
import 'package:profile/features/about/presentation/widgets/credential_reach_card.dart';
import 'package:profile/shared/widgets/staggered_entrance.dart';

/// Which half of the sheet to show. Phones list About and Contact as two
/// sections, so each gets its own half instead of the whole sheet twice.
enum CredentialSheetPart { full, holder, reach }

/// Keep the email and essential actions in view, with a short bio alongside.
class CredentialSheet extends StatelessWidget {
  const CredentialSheet({
    super.key,
    required this.isDesktop,
    required this.onSendEmail,
    required this.onCopyEmail,
    required this.onOpenUrl,
    required this.onOpenCv,
    this.part = CredentialSheetPart.full,
    this.copied = false,
    this.animateCheck = false,
    this.entranceVisible = true,
  });

  final bool isDesktop;
  final VoidCallback onSendEmail;
  final VoidCallback onCopyEmail;
  final bool copied;
  final bool animateCheck;
  final ValueChanged<String> onOpenUrl;
  final VoidCallback onOpenCv;
  final CredentialSheetPart part;
  final bool entranceVisible;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final wideDesktop = isDesktop &&
          constraints.maxWidth >= 760 &&
          MediaQuery.textScalerOf(context).scale(16) <= 22;
      final reachWidth = wideDesktop
          ? (constraints.maxWidth - AppSpacing.xl) * (3 / 5)
          : constraints.maxWidth;
      final holderWidth = wideDesktop
          ? (constraints.maxWidth - AppSpacing.xl) * (2 / 5)
          : constraints.maxWidth;
      final reach = CredentialReachCard(
        isDesktop: isDesktop,
        availableWidth: reachWidth,
        stretchToColumn: wideDesktop && part == CredentialSheetPart.full,
        onSendEmail: onSendEmail,
        onCopyEmail: onCopyEmail,
        copied: copied,
        animateCheck: animateCheck,
        onOpenUrl: onOpenUrl,
        onOpenCv: onOpenCv,
        entranceVisible: entranceVisible,
      );
      final holder = StaggeredEntrance(
        isVisible: entranceVisible,
        delayMs: part == CredentialSheetPart.holder ? 0 : 90,
        child: CredentialHolderCard(
          isDesktop: isDesktop,
          availableWidth: holderWidth,
          onOpenUrl: onOpenUrl,
        ),
      );
      if (part == CredentialSheetPart.holder) return holder;
      if (part == CredentialSheetPart.reach) return reach;

      if (wideDesktop) {
        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(flex: 3, child: reach),
              const SizedBox(width: AppSpacing.xl),
              Expanded(flex: 2, child: holder),
            ],
          ),
        );
      }
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        reach,
        const SizedBox(height: AppSpacing.xl),
        holder,
      ]);
    });
  }
}
