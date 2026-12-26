import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:profile/core/bloc/locale/locale_bloc.dart';
import 'package:profile/core/bloc/locale/locale_event.dart';
import 'package:profile/core/bloc/locale/locale_state.dart';
import 'package:profile/core/bloc/theme/theme_bloc.dart';
import 'package:profile/core/bloc/theme/theme_event.dart';
import 'package:profile/core/bloc/theme/theme_state.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/shell/presentation/widgets/shortcut_help_dialog.dart';
import 'package:profile/shared/widgets/theme_icon_toggle_button.dart';

/// Top-right desktop utility dock: language picker, theme toggle, audio mute
/// and keyboard shortcuts share the main navigation baseline.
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
                _AudioTogglePuck(dark: dark),
                _ShortcutsPuck(dark: dark),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _Puck extends StatefulWidget {
  const _Puck({
    required this.dark,
    required this.child,
  });

  final bool dark;
  final Widget child;

  @override
  State<_Puck> createState() => _PuckState();
}

class _PuckState extends State<_Puck> {
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = AppMedia.reduceMotion(context);

    return MouseRegion(
      onEnter: (e) {
        if (e.kind == PointerDeviceKind.mouse) setState(() => _hovered = true);
      },
      onExit: (_) {
        if (_hovered) setState(() => _hovered = false);
      },
      child: Listener(
        onPointerDown: (_) => setState(() => _pressed = true),
        onPointerUp: (_) {
          if (_pressed) setState(() => _pressed = false);
        },
        onPointerCancel: (_) {
          if (_pressed) setState(() => _pressed = false);
        },
        child: AnimatedScale(
          scale: _pressed && !reduceMotion ? 0.92 : 1.0,
          duration: reduceMotion
              ? Duration.zero
              : (_pressed ? AppMotion.micro : AppMotion.xs),
          curve: AppMotion.easeOutSnappy,
          child: AnimatedContainer(
            duration: reduceMotion ? Duration.zero : AppMotion.snap,
            curve: AppMotion.easeOutSnappy,
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _hovered ? context.tonalSurfaceHover : Colors.transparent,
              border: Border.all(
                color: _hovered ? context.glassBorder : Colors.transparent,
              ),
            ),
            child: Center(child: widget.child),
          ),
        ),
      ),
    );
  }
}

class _LanguagePickerPuck extends StatelessWidget {
  const _LanguagePickerPuck({required this.dark});
  final bool dark;

  @override
  Widget build(BuildContext context) {
    return _Puck(
      dark: dark,
      child: BlocBuilder<LocaleBloc, LocaleState>(
        builder: (context, localeState) {
          final locale = localeState.locale;
          final l10n = AppLocalizations.of(context)!;
          // One node, named once: the label merges into the menu button
          // (which keeps its focus state, so screen readers follow Tab),
          // and the hover tooltip stays out of the spoken name.
          return MergeSemantics(
            child: Semantics(
              button: true,
              label:
                  l10n.changeLanguageCurrent(locale.languageCode.toUpperCase()),
              child: Tooltip(
                message: l10n.changeLanguage,
                excludeFromSemantics: true,
                child: PopupMenuButton<String>(
                  tooltip: '',
                  padding: EdgeInsets.zero,
                  iconSize: 18,
                  color: context.modalSurface,
                  surfaceTintColor: Colors.transparent,
                  elevation: 12,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.control),
                    side: BorderSide(color: context.glassBorder),
                  ),
                  icon: Icon(Icons.language_rounded,
                      color: dark ? Colors.white : AppColors.ink900, size: 18),
                  onSelected: (val) {
                    HapticFeedback.lightImpact();
                    SoundService.instance.playClick();
                    context.read<LocaleBloc>().add(LocaleChanged(val));
                  },
                  itemBuilder: (context) => [
                    for (final (code, label) in const [
                      ('en', 'English'),
                      ('ar', 'العربية'),
                      ('cs', 'Čeština'),
                    ])
                      PopupMenuItem<String>(
                        value: code,
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                label,
                                style: TextStyle(
                                  fontSize: AppTypography.body,
                                  fontWeight: locale.languageCode == code
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                  color: locale.languageCode == code
                                      ? context.accentText
                                      : context.onSurface,
                                ),
                              ),
                            ),
                            if (locale.languageCode == code) ...[
                              const SizedBox(width: 12),
                              Icon(
                                Icons.check_rounded,
                                size: 16,
                                color: context.accentText,
                              ),
                            ],
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ThemeTogglePuck extends StatelessWidget {
  const _ThemeTogglePuck({required this.dark});
  final bool dark;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return _Puck(
      dark: dark,
      child: ThemeIconToggleButton(
        dark: dark,
        label: dark ? l10n.switchToLightMode : l10n.switchToDarkMode,
        iconColor: dark ? Colors.white : AppColors.ink900,
        constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
        onPressed: () {
          HapticFeedback.lightImpact();
          SoundService.instance.playClick();
          context.read<ThemeBloc>().add(const ThemeModeToggled());
        },
      ),
    );
  }
}

/// Opens the keyboard-shortcuts help, the same dialog the `?` key opens.
class _ShortcutsPuck extends StatelessWidget {
  const _ShortcutsPuck({required this.dark});
  final bool dark;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return MergeSemantics(
      child: Semantics(
        button: true,
        label: l10n.keyboardHintTitle,
        child: _Puck(
          dark: dark,
          child: Tooltip(
            message: l10n.keyboardHintTitle,
            excludeFromSemantics: true,
            child: IconButton(
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
              icon: Icon(
                Icons.keyboard_rounded,
                color: dark ? Colors.white : AppColors.ink900,
                size: 18,
              ),
              onPressed: () {
                SoundService.instance.playClick();
                showShortcutHelpDialog(context);
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _AudioTogglePuck extends StatelessWidget {
  const _AudioTogglePuck({required this.dark});
  final bool dark;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return ValueListenableBuilder<bool>(
      valueListenable: SoundService.instance.isEnabled,
      builder: (context, enabled, _) {
        return MergeSemantics(
          child: Semantics(
            button: true,
            toggled: enabled,
            label: enabled ? l10n.muteSoundEffects : l10n.enableSoundEffects,
            child: _Puck(
              dark: dark,
              child: Tooltip(
                message: enabled
                    ? l10n.soundEffectsOnTooltip
                    : l10n.soundEffectsMutedTooltip,
                excludeFromSemantics: true,
                child: IconButton(
                  padding: EdgeInsets.zero,
                  constraints:
                      const BoxConstraints(minWidth: 40, minHeight: 40),
                  icon: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Icon(
                        enabled
                            ? Icons.volume_up_rounded
                            : Icons.volume_off_rounded,
                        color: enabled
                            ? (dark ? Colors.white : AppColors.ink900)
                            : (dark
                                ? Colors.white.withValues(alpha: 0.60)
                                : AppColors.ink400),
                        size: 18,
                      ),
                      if (enabled)
                        Positioned(
                          right: -1,
                          top: -1,
                          child: Container(
                            width: 5,
                            height: 5,
                            decoration: const BoxDecoration(
                              color: AppColors.teal,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                    ],
                  ),
                  onPressed: () {
                    HapticFeedback.lightImpact();
                    SoundService.instance.toggle();
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
