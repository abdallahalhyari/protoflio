import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/shell/presentation/controllers/home_controller.dart';
import 'package:profile/features/shell/presentation/widgets/command_palette_entries.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/directional_icon.dart';
import 'package:profile/shared/widgets/portfolio_dialog.dart';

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
    builder: (_) => _CommandPaletteDialog(
      hostContext: context,
      controller: controller,
      onShowHelp: onShowHelp,
    ),
  );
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
  List<PaletteEntry> _currentFiltered = const [];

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

  void _runEntry(PaletteEntry entry) {
    SoundService.instance.playClick();
    Navigator.of(context).pop();
    WidgetsBinding.instance.addPostFrameCallback((_) => entry.onRun());
  }

  KeyEventResult _handleKey(KeyEvent event, List<PaletteEntry> filtered) {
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
    final all = buildCommandPaletteEntries(
      context,
      hostContext: widget.hostContext,
      controller: widget.controller,
      onShowHelp: widget.onShowHelp,
    );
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

  final PaletteEntry entry;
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
