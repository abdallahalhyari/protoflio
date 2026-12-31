import 'package:flutter/material.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';

class AppBarAudioToggle extends StatelessWidget {
  const AppBarAudioToggle({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final l10n = AppLocalizations.of(context)!;

    return ValueListenableBuilder<bool>(
      valueListenable: SoundService.instance.isEnabled,
      builder: (_, enabled, __) {
        return MergeSemantics(
          child: Semantics(
            button: true,
            toggled: enabled,
            label: enabled ? l10n.muteSoundEffects : l10n.enableSoundEffects,
            child: Tooltip(
              message:
                  enabled ? l10n.muteSoundEffects : l10n.enableSoundEffects,
              excludeFromSemantics: true,
              child: IconButton(
                iconSize: 18,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
                icon: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Icon(
                      enabled
                          ? Icons.volume_up_rounded
                          : Icons.volume_off_rounded,
                      size: 18,
                      color: enabled
                          ? context.onSurface
                          : (isDark
                              ? Colors.white.withValues(alpha: 0.65)
                              : AppColors.ink400),
                    ),
                    if (enabled)
                      Positioned(
                        right: -1,
                        top: -1,
                        child: Container(
                          width: 5,
                          height: 5,
                          decoration: const BoxDecoration(
                            color: AppColors.sapphire,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                  ],
                ),
                onPressed: SoundService.instance.toggle,
              ),
            ),
          ),
        );
      },
    );
  }
}
