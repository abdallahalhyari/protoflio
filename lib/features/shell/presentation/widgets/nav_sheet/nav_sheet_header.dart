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
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Semantics(
            header: true,
            child: Text(
              AppLocalizations.of(context)!.uiPortfolioSections,
              style: TextStyle(
                color: context.onSurface,
                fontSize: AppTypography.lead,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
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
