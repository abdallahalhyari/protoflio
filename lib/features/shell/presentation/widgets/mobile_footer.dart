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
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final wordmark = FittedBox(
      fit: BoxFit.scaleDown,
      child: Text(
        '${l.cardGivenName} ${l.cardSurname}',
        style: TextStyle(
          fontFamily: AppTypography.headingFamily(rtl: rtl),
          fontSize: rtl ? AppTypography.display : 48,
          fontWeight: rtl ? FontWeight.w500 : FontWeight.w400,
          letterSpacing: rtl ? 0 : -0.8,
          height: 1.08,
          color: context.onSurface,
        ),
      ),
    );
    Widget colophonRule({required bool flip}) => Container(
          width: 44,
          height: 1,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: flip
                  ? [
                      context.accentText.withValues(alpha: 0.45),
                      Colors.transparent,
                    ]
                  : [
                      Colors.transparent,
                      context.accentText.withValues(alpha: 0.45),
                    ],
            ),
          ),
        );

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
      child: Column(
        children: [
          Divider(height: 1, color: context.divider),
          const SizedBox(height: AppSpacing.xl),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              colophonRule(flip: false),
              const SizedBox(width: AppSpacing.md),
              const SignatureMark(),
              const SizedBox(width: AppSpacing.md),
              colophonRule(flip: true),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          wordmark,
          const SizedBox(height: 8),
          Text(
            l.introRoleLine,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: context.accentText,
              fontSize: AppTypography.body,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l.footerRightsReserved,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: context.subtleText,
              fontSize: AppTypography.caption,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
