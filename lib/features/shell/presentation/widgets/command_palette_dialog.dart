import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_router.dart';
import 'package:profile/features/shell/presentation/controllers/home_controller.dart';
import 'package:profile/features/shell/presentation/widgets/nav/top_nav.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/directional_icon.dart';
import 'package:profile/shared/widgets/portfolio_dialog.dart';
import 'package:url_launcher/url_launcher.dart';

/// Shows the keyboard-first Quick Jump & Command Palette (`Cmd+K` / `Ctrl+K`)
/// allowing visitors to search and activate sections, case studies, theme/sound
/// switches, resume download, and language selection cleanly.
Future<void> showCommandPaletteDialog(
  BuildContext context, {
  HomeController? controller,
  VoidCallback? onShowHelp,
}) {
  final l10n = AppLocalizations.of(context)!;
  return showPortfolioDialog<void>(
    context: context,
    barrierLabel: l10n.commandPaletteTitle,
    barrierColor: Colors.black.withValues(alpha: 0.55),
    builder: (dialogCtx) => _CommandPaletteDialog(
      hostContext: context,
      controller: controller,
      onShowHelp: onShowHelp,
    ),
  );
}

class _PaletteEntry {
  const _PaletteEntry({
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

class _CommandPaletteDialog extends StatefulWidget {
  const _CommandPaletteDialog({
    required this.hostContext,
    required this.controller,
    this.onShowHelp,
  });

  final BuildContext hostContext;
  final HomeController? controller;
  final VoidCallback? onShowHelp;

  @override
  State<_CommandPaletteDialog> createState() => _CommandPaletteDialogState();
}

class _CommandPaletteDialogState extends State<_CommandPaletteDialog> {
  final TextEditingController _queryController = TextEditingController();
  late final FocusNode _inputFocus = FocusNode(
    debugLabel: 'CommandPaletteInput',
    onKeyEvent: (_, event) => _handleKey(event, _currentFiltered),
  );
  final ScrollController _listScroll = ScrollController();
  int _selectedIndex = 0;
  List<_PaletteEntry> _currentFiltered = const [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _inputFocus.requestFocus();
    });
  }

  @override
  void dispose() {
    _queryController.dispose();
    _inputFocus.dispose();
    _listScroll.dispose();
    super.dispose();
  }

  List<_PaletteEntry> _buildEntries(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final host = widget.hostContext;
    final controller = widget.controller;
    final navLabels = TopNav.getLabels(host);
    final entries = <_PaletteEntry>[];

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
        entries.add(_PaletteEntry(
          category: l10n.commandPaletteCategorySections,
          title: label,
          subtitle: l10n.navHome == label
              ? l10n.navSubCover
              : (i == 1
                  ? l10n.navSubWork
                  : (i == 2
                      ? l10n.navSubExperience
                      : (i == 3
                          ? l10n.navSubStack
                          : (i == 4
                              ? l10n.navSubEngineering
                              : l10n.navSubContact)))),
          icon: sectionMeta[i].$1,
          keywords: '${sectionMeta[i].$2} $label',
          badge: '${i + 1}',
          onRun: () {
            if (host.mounted) controller.goTo(target);
          },
        ));
      }
    }

    entries.addAll([
      _PaletteEntry(
        category: l10n.commandPaletteCategoryStudies,
        title: 'NatHealth — E-Health Gate',
        subtitle: 'ISO-7816 APDU NFC & hardware-backed JWT claims',
        icon: Icons.contactless_rounded,
        keywords: 'nathealth e-health gate nfc apdu jwt flutter kotlin swift',
        onRun: () {
          if (host.mounted) CaseStudyRouter.push(host, 'nathealth');
        },
      ),
      _PaletteEntry(
        category: l10n.commandPaletteCategoryStudies,
        title: l10n.projectNameNatRing,
        subtitle: 'BLE smart-ring ECG waveform & 2s SQLCipher batching',
        icon: Icons.monitor_heart_rounded,
        keywords: 'natring wearable ble ring ecg telemetrybloc sqlcipher',
        onRun: () {
          if (host.mounted) {
            CaseStudyRouter.push(host, 'nathealth', showNatRing: true);
          }
        },
      ),
      _PaletteEntry(
        category: l10n.commandPaletteCategoryStudies,
        title: l10n.raqibTitle,
        subtitle: l10n.raqibUniversity,
        icon: Icons.radar_rounded,
        keywords:
            'raqibjo android java gps maps sos webrtc graduation capstone',
        onRun: () {
          if (host.mounted) CaseStudyRouter.push(host, 'raqibjo');
        },
      ),
      _PaletteEntry(
        category: l10n.commandPaletteCategoryStudies,
        title: 'ESKADENIA Software',
        subtitle: 'Enterprise ERP, LIS & campus mobile modules',
        icon: Icons.apartment_rounded,
        keywords: 'eskadenia hospital medical school erp enterprise flutter',
        onRun: () {
          if (host.mounted) CaseStudyRouter.push(host, 'eskadenia');
        },
      ),
      _PaletteEntry(
        category: l10n.commandPaletteCategoryStudies,
        title: 'Solutions Now IT',
        subtitle: 'Video stories & loyalty rewards apps',
        icon: Icons.movie_filter_rounded,
        keywords: 'solutions now video camera hardware loyalty ios android',
        onRun: () {
          if (host.mounted) CaseStudyRouter.push(host, 'solutions');
        },
      ),
      _PaletteEntry(
        category: l10n.commandPaletteCategoryStudies,
        title: 'Future Advanced Internet Solutions (FAIS)',
        subtitle: 'M-Commerce checkout & live streaming players',
        icon: Icons.storefront_rounded,
        keywords: 'fais ecommerce streaming hls dash checkout mobile',
        onRun: () {
          if (host.mounted) CaseStudyRouter.push(host, 'fais');
        },
      ),
      _PaletteEntry(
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
    ]);

    entries.addAll([
      _PaletteEntry(
        category: l10n.commandPaletteCategoryActions,
        title: l10n.shortcutToggleTheme,
        subtitle:
            context.isDarkMode ? l10n.switchToLightMode : l10n.switchToDarkMode,
        icon: context.isDarkMode
            ? Icons.light_mode_rounded
            : Icons.dark_mode_rounded,
        keywords: 'theme dark light mode appearance switch',
        badge: 'T',
        onRun: () {
          if (host.mounted) {
            host.read<ThemeBloc>().add(const ThemeModeToggled());
          }
        },
      ),
      _PaletteEntry(
        category: l10n.commandPaletteCategoryActions,
        title: l10n.shortcutViewCv,
        subtitle: l10n.navResume,
        icon: Icons.download_rounded,
        keywords: 'resume cv pdf download dossier',
        badge: 'R',
        onRun: () {
          if (host.mounted) CvService.open(host);
        },
      ),
      _PaletteEntry(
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
      localeBloc = host.read<LocaleBloc>();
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
        entries.add(_PaletteEntry(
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

    if (widget.onShowHelp != null) {
      entries.add(_PaletteEntry(
        category: l10n.commandPaletteCategoryActions,
        title: l10n.keyboardHintTitle,
        subtitle: l10n.showHelpShortcut,
        icon: Icons.keyboard_alt_rounded,
        keywords: 'shortcuts help hotkeys keys ?',
        badge: '?',
        onRun: widget.onShowHelp!,
      ));
    }

    return entries;
  }

  void _runEntry(_PaletteEntry entry) {
    SoundService.instance.playClick();
    Navigator.of(context).pop();
    WidgetsBinding.instance.addPostFrameCallback((_) => entry.onRun());
  }

  KeyEventResult _handleKey(KeyEvent event, List<_PaletteEntry> filtered) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    final k = event.logicalKey;
    if (k == LogicalKeyboardKey.escape) {
      Navigator.of(context).pop();
      return KeyEventResult.handled;
    }
    if (filtered.isEmpty) return KeyEventResult.ignored;
    if (k == LogicalKeyboardKey.arrowDown) {
      setState(() => _selectedIndex = (_selectedIndex + 1) % filtered.length);
      return KeyEventResult.handled;
    }
    if (k == LogicalKeyboardKey.arrowUp) {
      setState(
        () => _selectedIndex =
            (_selectedIndex - 1 + filtered.length) % filtered.length,
      );
      return KeyEventResult.handled;
    }
    if (k == LogicalKeyboardKey.enter || k == LogicalKeyboardKey.numpadEnter) {
      _runEntry(filtered[_selectedIndex.clamp(0, filtered.length - 1)]);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final query = _queryController.text.trim().toLowerCase();
    final all = _buildEntries(context);
    final filtered = query.isEmpty
        ? all
        : [
            for (final item in all)
              if (item.title.toLowerCase().contains(query) ||
                  item.subtitle.toLowerCase().contains(query) ||
                  item.category.toLowerCase().contains(query) ||
                  item.keywords.toLowerCase().contains(query))
                item,
          ];
    _currentFiltered = filtered;
    final activeIndex =
        filtered.isEmpty ? 0 : _selectedIndex.clamp(0, filtered.length - 1);
    final maxH = (MediaQuery.sizeOf(context).height * 0.72).clamp(260.0, 520.0);

    return Dialog(
      backgroundColor: context.modalSurface,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.container),
        side: BorderSide(color: context.glassBorderStrong),
      ),
      child: Focus(
        onKeyEvent: (_, event) => _handleKey(event, filtered),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 520, maxHeight: maxH),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.md,
                  AppSpacing.md,
                  AppSpacing.sm,
                  AppSpacing.sm,
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.search_rounded,
                      size: 20,
                      color: context.accentText,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: TextField(
                        key: const Key('command_palette_search_field'),
                        controller: _queryController,
                        focusNode: _inputFocus,
                        style: TextStyle(
                          color: context.onSurface,
                          fontSize: AppTypography.lead,
                        ),
                        decoration: InputDecoration(
                          isDense: true,
                          hintText: l10n.commandPaletteHint,
                          hintStyle: TextStyle(color: context.mutedText),
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          contentPadding:
                              const EdgeInsets.symmetric(vertical: 10),
                        ),
                        onChanged: (_) => setState(() => _selectedIndex = 0),
                        onSubmitted: (_) {
                          if (filtered.isNotEmpty) {
                            _runEntry(filtered[activeIndex]);
                          }
                        },
                      ),
                    ),
                    if (defaultTargetPlatform == TargetPlatform.macOS || kIsWeb)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: context.tonalSurface,
                          borderRadius: BorderRadius.circular(AppRadius.xs),
                          border: Border.all(color: context.glassBorder),
                        ),
                        child: Text(
                          'ESC',
                          style: TextStyle(
                            fontFamily: AppTypography.monoFont,
                            fontSize: AppTypography.label,
                            color: context.mutedText,
                          ),
                        ),
                      ),
                    const SizedBox(width: AppSpacing.xs),
                    IconButton(
                      constraints:
                          const BoxConstraints(minWidth: 44, minHeight: 44),
                      icon: Icon(
                        Icons.close_rounded,
                        size: 18,
                        color: context.onSurface,
                      ),
                      tooltip: l10n.closeTooltip,
                      onPressed: () {
                        SoundService.instance.playClick();
                        Navigator.of(context).pop();
                      },
                    ),
                  ],
                ),
              ),
              Divider(height: 1, color: context.divider),
              Flexible(
                child: filtered.isEmpty
                    ? Padding(
                        padding: const EdgeInsets.all(AppSpacing.xl),
                        child: Text(
                          l10n.commandPaletteEmpty,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: context.mutedText,
                            fontSize: AppTypography.body,
                          ),
                        ),
                      )
                    : ListView.builder(
                        controller: _listScroll,
                        shrinkWrap: true,
                        padding: const EdgeInsets.all(AppSpacing.sm),
                        itemCount: filtered.length,
                        itemBuilder: (context, i) {
                          final item = filtered[i];
                          final prevCat =
                              i > 0 ? filtered[i - 1].category : null;
                          final showCat = item.category != prevCat;
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              if (showCat)
                                Padding(
                                  padding: EdgeInsets.fromLTRB(
                                    AppSpacing.sm,
                                    i == 0 ? AppSpacing.xs : AppSpacing.sm + 2,
                                    AppSpacing.sm,
                                    AppSpacing.xs,
                                  ),
                                  child: Text(
                                    item.category,
                                    style: TextStyle(
                                      fontFamily: AppTypography.monoFont,
                                      fontSize: AppTypography.label,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.6,
                                      color: context.mutedText,
                                    ),
                                  ),
                                ),
                              _PaletteRow(
                                entry: item,
                                selected: i == activeIndex,
                                onHover: () {
                                  if (_selectedIndex != i) {
                                    setState(() => _selectedIndex = i);
                                  }
                                },
                                onTap: () => _runEntry(item),
                              ),
                            ],
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PaletteRow extends StatelessWidget {
  const _PaletteRow({
    required this.entry,
    required this.selected,
    required this.onHover,
    required this.onTap,
  });

  final _PaletteEntry entry;
  final bool selected;
  final VoidCallback onHover;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    return Semantics(
      button: true,
      selected: selected,
      label: '${entry.title}, ${entry.subtitle}',
      excludeSemantics: true,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (e) {
          if (e.kind == PointerDeviceKind.mouse) onHover();
        },
        child: Material(
          color: selected
              ? context.accentText.withValues(alpha: isDark ? 0.14 : 0.09)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(AppRadius.control),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(AppRadius.control),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.smd,
                  vertical: AppSpacing.xs + 2,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: selected
                            ? context.accentText
                                .withValues(alpha: isDark ? 0.18 : 0.12)
                            : context.tonalSurface,
                        borderRadius: BorderRadius.circular(AppRadius.sm),
                        border: Border.all(
                          color: selected
                              ? context.accentText.withValues(alpha: 0.40)
                              : context.glassBorder,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Icon(
                        entry.icon,
                        size: 16,
                        color:
                            selected ? context.accentText : context.mutedText,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm + 2),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            entry.title,
                            style: TextStyle(
                              fontSize: AppTypography.body,
                              fontWeight:
                                  selected ? FontWeight.w700 : FontWeight.w600,
                              color: context.onSurface,
                            ),
                          ),
                          Text(
                            entry.subtitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: AppTypography.caption,
                              color: context.mutedText,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (entry.badge != null) ...[
                      const SizedBox(width: AppSpacing.sm),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: context.tonalSurface,
                          borderRadius: BorderRadius.circular(AppRadius.xs),
                          border: Border.all(color: context.glassBorder),
                        ),
                        child: Text(
                          entry.badge!,
                          style: TextStyle(
                            fontFamily: AppTypography.monoFont,
                            fontSize: AppTypography.label,
                            fontWeight: FontWeight.w700,
                            color: selected
                                ? context.accentText
                                : context.mutedText,
                          ),
                        ),
                      ),
                    ] else if (selected) ...[
                      const SizedBox(width: AppSpacing.sm),
                      DirIcon(
                        Icons.arrow_forward_rounded,
                        size: 14,
                        color: context.accentText,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
