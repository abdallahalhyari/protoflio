import 'package:flutter/material.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/l10n/app_localizations.dart';

class SheetHeader extends StatelessWidget {
  const SheetHeader({super.key, required this.isDark});

  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
              child: Semantics(
            header: true,
            child: Text(
              AppLocalizations.of(context)!.uiPortfolioSections,
              style: TextStyle(
                fontFamily: AppTypography.headingFamily(rtl: rtl),
                color: context.onSurface,
                fontSize: rtl ? AppTypography.lead + 2 : 26,
                fontWeight: rtl ? FontWeight.w600 : FontWeight.w400,
                letterSpacing: rtl ? 0 : -0.35,
                height: 1.12,
              ),
            ),
          )),
          IconButton(
            tooltip: AppLocalizations.of(context)!.closeTooltip,
            constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
            style: IconButton.styleFrom(
              backgroundColor: context.tonalSurface,
              shape: const CircleBorder(),
              side: BorderSide(color: context.glassBorder),
            ),
            onPressed: () {
              SoundService.instance.playClick();
              Navigator.of(context).pop();
            },
            icon: Icon(
              Icons.close_rounded,
              size: 18,
              color: context.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
