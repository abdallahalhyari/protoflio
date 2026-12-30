part of 'command_palette_entries.dart';

List<PaletteEntry> _buildActionEntries(
  BuildContext dialogContext,
  BuildContext hostContext,
  AppLocalizations l10n,
  VoidCallback? onShowHelp,
) {
  final entries = <PaletteEntry>[
    PaletteEntry(
      category: l10n.commandPaletteCategoryActions,
      title: l10n.shortcutToggleTheme,
      subtitle: dialogContext.isDarkMode
          ? l10n.switchToLightMode
          : l10n.switchToDarkMode,
      icon: dialogContext.isDarkMode
          ? Icons.light_mode_rounded
          : Icons.dark_mode_rounded,
      keywords: 'theme dark light mode appearance switch',
      badge: 'T',
      onRun: () {
        if (hostContext.mounted) {
          hostContext.read<ThemeBloc>().add(const ThemeModeToggled());
        }
      },
    ),
    PaletteEntry(
      category: l10n.commandPaletteCategoryActions,
      title: l10n.shortcutViewCv,
      subtitle: l10n.navResume,
      icon: Icons.download_rounded,
      keywords: 'resume cv pdf download dossier',
      badge: 'R',
      onRun: () {
        if (hostContext.mounted) CvService.open(hostContext);
      },
    ),
    PaletteEntry(
      category: l10n.commandPaletteCategoryActions,
      title: l10n.shortcutToggleAudio,
      subtitle: SoundService.instance.isEnabled.value
          ? l10n.muteSoundEffects
          : l10n.enableSoundEffects,
      icon: Icons.volume_up_rounded,
      keywords: 'sound mute unmute audio clicks',
      badge: 'M',
      onRun: SoundService.instance.toggle,
    ),
  ];

  LocaleBloc? localeBloc;
  try {
    localeBloc = hostContext.read<LocaleBloc>();
  } catch (_) {
    localeBloc = null;
  }
  if (localeBloc != null) {
    final bloc = localeBloc;
    for (final (code, name) in const [
      ('en', 'English'),
      ('ar', 'العربية'),
      ('cs', 'Čeština'),
    ]) {
      entries.add(PaletteEntry(
        category: l10n.commandPaletteCategoryActions,
        title: '${l10n.heroFactLanguagesLabel}: $name',
        subtitle: l10n.changeLanguage,
        icon: Icons.translate_rounded,
        keywords: 'language locale $code $name arabic czech english',
        badge: code.toUpperCase(),
        onRun: () => bloc.add(LocaleChanged(code)),
      ));
    }
  }

  if (onShowHelp != null) {
    entries.add(PaletteEntry(
      category: l10n.commandPaletteCategoryActions,
      title: l10n.keyboardHintTitle,
      subtitle: l10n.showHelpShortcut,
      icon: Icons.keyboard_alt_rounded,
      keywords: 'shortcuts help hotkeys keys ?',
      badge: '?',
      onRun: onShowHelp,
    ));
  }

  return entries;
}
