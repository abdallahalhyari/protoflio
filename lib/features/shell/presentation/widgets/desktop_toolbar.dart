import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:profile/core/bloc/locale/locale_bloc.dart';
import 'package:profile/core/bloc/locale/locale_event.dart';
import 'package:profile/core/bloc/locale/locale_state.dart';
import 'package:profile/core/bloc/theme/theme_bloc.dart';
import 'package:profile/core/bloc/theme/theme_event.dart';
import 'package:profile/core/bloc/theme/theme_state.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/shell/presentation/widgets/shortcut_help_dialog.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/tactile_interaction.dart';
import 'package:profile/shared/widgets/theme_icon_toggle_button.dart';

part 'desktop_toolbar_items.dart';

/// Keep language and theme one click away. Group less frequent actions.
class DesktopToolbar extends StatelessWidget {
  const DesktopToolbar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      buildWhen: (prev, curr) => prev.mode != curr.mode,
      builder: (context, themeState) {
        final dark = themeState.isDark;
        return TooltipTheme(
          data: TooltipTheme.of(context).copyWith(
            waitDuration: AppMotion.tooltipWait,
            exitDuration: Duration.zero,
            preferBelow: true,
            verticalOffset: AppSpacing.md,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 4),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _LanguagePickerPuck(dark: dark),
                _ThemeTogglePuck(dark: dark),
                const _MoreMenu(),
              ],
            ),
          ),
        );
      },
    );
  }
}
