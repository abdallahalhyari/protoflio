import 'package:flutter/material.dart';
import 'package:profile/features/shell/presentation/widgets/app_bar/signature_mark.dart';
import 'package:profile/l10n/app_localizations.dart';

import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';

/// End the mobile portfolio with the same mark as the header.
class MobileFooter extends StatelessWidget {
  const MobileFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 32, 24, 40),
      child: Column(
        children: [
          const SignatureMark(),
          const SizedBox(height: AppSpacing.md),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              '${l.cardGivenName} ${l.cardSurname}',
              style: TextStyle(
                  fontSize: AppTypography.display,
                  fontWeight: FontWeight.w700,
                  letterSpacing: Directionality.of(context) == TextDirection.rtl
                      ? 0
                      : -1.6,
                  color: context.onSurface),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l.introRoleLine,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: context.mutedText,
              fontSize: AppTypography.body,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            l.footerRightsReserved,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: context.subtleText,
              fontSize: AppTypography.body,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
