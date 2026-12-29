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
          scale: _pressed && !reduceMotion ? 0.96 : 1.0,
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

enum _Utility { sound, shortcuts }

class _MoreMenu extends StatelessWidget {
  const _MoreMenu();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final reduce = AppMedia.reduceMotion(context);
    return PopupMenuButton<_Utility>(
      key: const Key('toolbar_more'),
      tooltip: MaterialLocalizations.of(context).moreButtonTooltip,
      icon: const Icon(Icons.more_horiz_rounded),
      iconColor: context.onSurface,
      constraints: const BoxConstraints(minWidth: 210, maxWidth: 304),
      position: PopupMenuPosition.under,
      color: context.modalSurface,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: context.glassBorder),
        borderRadius: BorderRadius.circular(AppRadius.control),
      ),
      popUpAnimationStyle: reduce
          ? AnimationStyle.noAnimation
          : const AnimationStyle(
              duration: AppMotion.xs, reverseDuration: AppMotion.micro),
      onSelected: (action) {
        switch (action) {
          case _Utility.sound:
            HapticFeedback.lightImpact();
            SoundService.instance.toggle();
          case _Utility.shortcuts:
            SoundService.instance.playClick();
            showShortcutHelpDialog(context);
        }
      },
      itemBuilder: (context) => [
        PopupMenuItem(
          value: _Utility.sound,
          child: ValueListenableBuilder<bool>(
            valueListenable: SoundService.instance.isEnabled,
            builder: (_, enabled, __) => Semantics(
              toggled: enabled,
              child: Row(children: [
                Icon(
                    enabled
                        ? Icons.volume_up_rounded
                        : Icons.volume_off_rounded,
                    size: 20),
                const SizedBox(width: AppSpacing.smd),
                Expanded(
                    child: Text(
                        enabled ? l.muteSoundEffects : l.enableSoundEffects)),
              ]),
            ),
          ),
        ),
        PopupMenuItem(
          value: _Utility.shortcuts,
          child: Row(children: [
            const Icon(Icons.keyboard_rounded, size: 20),
            const SizedBox(width: AppSpacing.smd),
            Expanded(child: Text(l.keyboardHintTitle)),
          ]),
        ),
      ],
    );
  }
}
