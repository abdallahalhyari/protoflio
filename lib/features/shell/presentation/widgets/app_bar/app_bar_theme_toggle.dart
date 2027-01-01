import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:profile/core/bloc/theme/theme_bloc.dart';
import 'package:profile/core/bloc/theme/theme_event.dart';
import 'package:profile/core/bloc/theme/theme_state.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/shared/widgets/theme_icon_toggle_button.dart';

class AppBarThemeToggle extends StatelessWidget {
  const AppBarThemeToggle({super.key});

  @override
  Widget build(BuildContext context) {
    try {
      context.read<ThemeBloc>();
    } catch (_) {
      return const SizedBox.shrink();
    }
    return BlocBuilder<ThemeBloc, ThemeState>(
      buildWhen: (prev, curr) => prev.mode != curr.mode,
      builder: (_, themeState) {
        final dark = themeState.isDark;
        final l10n = AppLocalizations.of(context)!;
        return ThemeIconToggleButton(
          dark: dark,
          label: dark ? l10n.switchToLightMode : l10n.switchToDarkMode,
          iconColor: context.mutedText,
          constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
          onPressed: () {
            SoundService.instance.playClick();
            context.read<ThemeBloc>().add(const ThemeModeToggled());
          },
        );
      },
    );
  }
}
