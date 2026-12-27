import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:profile/core/bloc/locale/locale_bloc.dart';
import 'package:profile/core/bloc/locale/locale_event.dart';
import 'package:profile/core/bloc/theme/theme_bloc.dart';
import 'package:profile/core/bloc/theme/theme_event.dart';
import 'package:profile/core/config/profile_links.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/services/cv_service.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_router.dart';
import 'package:profile/features/shell/presentation/controllers/home_controller.dart';
import 'package:profile/features/shell/presentation/widgets/nav/top_nav.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

/// Actionable item presented inside the `Cmd+K` / `Ctrl+K` Command Palette.
@immutable
class PaletteEntry {
  const PaletteEntry({
    required this.category,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.keywords,
    required this.onRun,
    this.badge,
  });

  final String category;
  final String title;
  final String subtitle;
  final IconData icon;
  final String keywords;
  final String? badge;
  final VoidCallback onRun;
}

/// Builds the localized catalog of sections, case studies, and quick actions
/// for the Command Palette.
List<PaletteEntry> buildCommandPaletteEntries(
  BuildContext dialogContext, {
  required BuildContext hostContext,
  required HomeController? controller,
  VoidCallback? onShowHelp,
}) {
  final l10n = AppLocalizations.of(dialogContext)!;
  final navLabels = TopNav.getLabels(hostContext);
  final entries = <PaletteEntry>[];

  if (controller != null) {
    const sectionMeta = [
      (Icons.home_rounded, 'home intro cover hero'),
      (Icons.grid_view_rounded, 'work projects portfolio showcase'),
      (Icons.timeline_rounded, 'experience career timeline roles'),
      (Icons.auto_awesome_mosaic_rounded, 'skills tech stack capabilities'),
      (Icons.layers_rounded, 'engineering architecture blueprint layers'),
      (Icons.alternate_email_rounded, 'about contact email brno resume'),
      (Icons.mail_outline_rounded, 'contact reach email linkedin github'),
    ];
    for (var i = 0; i < navLabels.length && i < sectionMeta.length; i++) {
      final target = i;
      final label = navLabels[i];
      entries.add(PaletteEntry(
        category: l10n.commandPaletteCategorySections,
        title: label,
        subtitle: l10n.navHome == label
            ? l10n.navSubCover
            : switch (i) {
                1 => l10n.navSubWork,
                2 => l10n.navSubExperience,
                3 => l10n.navSubStack,
                4 => l10n.navSubEngineering,
                _ => l10n.navSubContact,
              },
        icon: sectionMeta[i].$1,
        keywords: '${sectionMeta[i].$2} $label',
        badge: '${i + 1}',
        onRun: () {
          if (hostContext.mounted) controller.goTo(target);
        },
      ));
    }
  }

  entries.addAll([
    PaletteEntry(
      category: l10n.commandPaletteCategoryStudies,
      title: 'NatHealth — E-Health Gate',
      subtitle: 'ISO-7816 APDU NFC & hardware-backed JWT claims',
      icon: Icons.contactless_rounded,
      keywords: 'nathealth e-health gate nfc apdu jwt flutter kotlin swift',
      onRun: () {
        if (hostContext.mounted) {
          CaseStudyRouter.push(hostContext, 'nathealth');
        }
      },
    ),
    PaletteEntry(
      category: l10n.commandPaletteCategoryStudies,
      title: l10n.projectNameNatRing,
      subtitle: 'BLE smart-ring ECG waveform & 2s SQLCipher batching',
      icon: Icons.monitor_heart_rounded,
      keywords: 'natring wearable ble ring ecg telemetrybloc sqlcipher',
      onRun: () {
        if (hostContext.mounted) {
          CaseStudyRouter.push(hostContext, 'nathealth', showNatRing: true);
        }
      },
    ),
    PaletteEntry(
      category: l10n.commandPaletteCategoryStudies,
      title: l10n.raqibTitle,
      subtitle: l10n.raqibUniversity,
      icon: Icons.radar_rounded,
      keywords: 'raqibjo android java gps maps sos webrtc graduation capstone',
      onRun: () {
        if (hostContext.mounted) CaseStudyRouter.push(hostContext, 'raqibjo');
      },
    ),
    PaletteEntry(
      category: l10n.commandPaletteCategoryStudies,
      title: 'ESKADENIA Software',
      subtitle: 'Enterprise ERP, LIS & campus mobile modules',
      icon: Icons.apartment_rounded,
      keywords: 'eskadenia hospital medical school erp enterprise flutter',
      onRun: () {
        if (hostContext.mounted) {
          CaseStudyRouter.push(hostContext, 'eskadenia');
        }
      },
    ),
    PaletteEntry(
      category: l10n.commandPaletteCategoryStudies,
      title: 'Solutions Now IT',
      subtitle: 'Video stories & loyalty rewards apps',
      icon: Icons.movie_filter_rounded,
      keywords: 'solutions now video camera hardware loyalty ios android',
      onRun: () {
        if (hostContext.mounted) {
          CaseStudyRouter.push(hostContext, 'solutions');
        }
      },
    ),
    PaletteEntry(
      category: l10n.commandPaletteCategoryStudies,
      title: 'Future Advanced Internet Solutions (FAIS)',
      subtitle: 'M-Commerce checkout & live streaming players',
      icon: Icons.storefront_rounded,
      keywords: 'fais ecommerce streaming hls dash checkout mobile',
      onRun: () {
        if (hostContext.mounted) CaseStudyRouter.push(hostContext, 'fais');
      },
    ),
    PaletteEntry(
      category: l10n.commandPaletteCategoryStudies,
      title: l10n.demoJordanErpTitle,
      subtitle: l10n.demoDashboard,
      icon: Icons.open_in_new_rounded,
      keywords: 'mizan jordan erp demo arabic english rtl distribution',
      onRun: () {
        Analytics.event('demo_click', params: {
          'project': 'jordan_erp',
          'action': 'command_palette',
        });
        launchUrl(
          Uri.parse(ProfileLinks.jordanErpDemo),
          mode: LaunchMode.externalApplication,
        );
      },
    ),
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
  ]);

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
