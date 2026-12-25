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
    final isDark = context.isDarkMode;
    final wordmark = FittedBox(
      fit: BoxFit.scaleDown,
      child: Text(
        '${l.cardGivenName} ${l.cardSurname}',
        style: TextStyle(
            fontSize: AppTypography.display,
            fontWeight: FontWeight.w700,
            letterSpacing:
                Directionality.of(context) == TextDirection.rtl ? 0 : -1.6,
            color: context.onSurface),
      ),
    );
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 40),
      child: Column(
        children: [
          Divider(height: 1, color: context.divider),
          const SizedBox(height: AppSpacing.xl),
          const SignatureMark(),
          const SizedBox(height: AppSpacing.md),
          isDark
              ? ShaderMask(
                  blendMode: BlendMode.srcIn,
                  shaderCallback: (bounds) => LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.white,
                      Colors.white.withValues(alpha: 0.78),
                    ],
                    stops: const [0.35, 1.0],
                  ).createShader(bounds),
                  child: wordmark,
                )
              : wordmark,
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
