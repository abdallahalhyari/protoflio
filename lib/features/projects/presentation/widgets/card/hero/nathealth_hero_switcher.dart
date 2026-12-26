import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/l10n/app_localizations.dart';

/// Shared dark-glass product switcher anchored on the NatHealth card hero
/// stage so desktop and mobile visitors can switch cleanly between
/// E-Health Gate (NFC smart cards) and NatRing (BLE wearable telemetry).
class NatHealthHeroSwitcher extends StatefulWidget {
  const NatHealthHeroSwitcher({
    super.key,
    required this.showNatRing,
    required this.onChanged,
  });

  final bool showNatRing;
  final ValueChanged<bool> onChanged;

  @override
  State<NatHealthHeroSwitcher> createState() => _NatHealthHeroSwitcherState();
}

class _NatHealthHeroSwitcherState extends State<NatHealthHeroSwitcher> {
  bool _keyboard = false;

  Widget _option(
    BuildContext context, {
    required bool ring,
    required String label,
    required String semanticsLabel,
    required Key key,
  }) {
    final selected = ring == widget.showNatRing;
    final reduce = AppMedia.reduceMotion(context);
    return MergeSemantics(
      child: Semantics(
        selected: selected,
        label: semanticsLabel,
        child: TextButton(
          key: key,
          style: TextButton.styleFrom(
            minimumSize: const Size(0, 38),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.control - 2),
            ),
            backgroundColor: selected
                ? AppColors.darkNight.withValues(alpha: 0.90)
                : Colors.transparent,
            foregroundColor: selected
                ? AppColors.goldSoft
                : Colors.white.withValues(alpha: 0.78),
            side: BorderSide(
              color: selected
                  ? AppColors.goldSoft.withValues(alpha: 0.45)
                  : Colors.transparent,
            ),
            animationDuration:
                (_keyboard || reduce) ? Duration.zero : AppMotion.micro,
          ),
          onPressed: () {
            if (selected) return;
            SoundService.instance.playClick();
            setState(() {
              _keyboard =
                  HardwareKeyboard.instance.logicalKeysPressed.isNotEmpty;
            });
            widget.onChanged(ring);
          },
          child: ExcludeSemantics(
            child: Text(
              label,
              style: TextStyle(
                fontFamily: AppTypography.monoFont,
                fontSize: AppTypography.label,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: AppColors.darkNight.withValues(alpha: 0.76),
        borderRadius: BorderRadius.circular(AppRadius.control),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.16),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _option(
            context,
            ring: false,
            label: 'E-Health Gate',
            semanticsLabel: loc.workSwitchHealthGate,
            key: const Key('nathealth_hero_nfc_btn'),
          ),
          const SizedBox(width: 2),
          _option(
            context,
            ring: true,
            label: 'NatRing',
            semanticsLabel: loc.workSwitchNatRing,
            key: const Key('nathealth_hero_ring_btn'),
          ),
        ],
      ),
    );
  }
}
