import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/shell/presentation/controllers/home_controller.dart';
import 'package:profile/features/shell/presentation/widgets/command_palette_entries.dart';
import 'package:profile/features/shell/presentation/widgets/command_palette_row.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/portfolio_dialog.dart';

part 'command_palette_sections.dart';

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
    onKeyEvent: (_, event) => _handleKey(event),
  );
  final ScrollController _listScroll = ScrollController();
  final ValueNotifier<int> _selectedIndex = ValueNotifier<int>(0);
  final GlobalKey _activeRowKey = GlobalKey();
  Locale? _cachedLocale;
  Brightness? _cachedBrightness;
  List<PaletteEntry>? _cachedAll;
  String? _cachedQuery;
  List<PaletteEntry> _filtered = const [];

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
    _selectedIndex.dispose();
    super.dispose();
  }

  void _syncCatalog(BuildContext context) {
    final locale = Localizations.localeOf(context);
    final brightness = Theme.of(context).brightness;
    final query = _queryController.text.trim().toLowerCase();
    final catalogChanged = _cachedAll == null ||
        _cachedLocale != locale ||
        _cachedBrightness != brightness;
    if (catalogChanged) {
      _cachedLocale = locale;
      _cachedBrightness = brightness;
      _cachedAll = buildCommandPaletteEntries(
        context,
        hostContext: widget.hostContext,
        controller: widget.controller,
        onShowHelp: widget.onShowHelp,
      );
    }
    if (catalogChanged || _cachedQuery != query) {
      _cachedQuery = query;
      final all = _cachedAll!;
      _filtered = query.isEmpty
          ? all
          : [
              for (final item in all)
                if (item.title.toLowerCase().contains(query) ||
                    item.subtitle.toLowerCase().contains(query) ||
                    item.category.toLowerCase().contains(query) ||
                    item.keywords.toLowerCase().contains(query))
                  item,
            ];
    }
  }

  void _runEntry(PaletteEntry entry) {
    SoundService.instance.playClick();
    Navigator.of(context).pop();
    WidgetsBinding.instance.addPostFrameCallback((_) => entry.onRun());
  }

  void _moveSelection(int delta) {
    if (_filtered.isEmpty) return;
    final next =
        (_selectedIndex.value + delta + _filtered.length) % _filtered.length;
    _selectedIndex.value = next;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_listScroll.hasClients) return;
      final ctx = _activeRowKey.currentContext;
      if (ctx != null && ctx.mounted) {
        Scrollable.ensureVisible(
          ctx,
          duration:
              AppMedia.reduceMotion(context) ? Duration.zero : AppMotion.xs,
          curve: AppMotion.easeOutSnappy,
          alignmentPolicy: delta >= 0
              ? ScrollPositionAlignmentPolicy.keepVisibleAtEnd
              : ScrollPositionAlignmentPolicy.keepVisibleAtStart,
        );
        return;
      }
      final max = _listScroll.position.maxScrollExtent;
      final target = next == 0
          ? 0.0
          : (next >= _filtered.length - 1
              ? max
              : (max * (next / _filtered.length)).clamp(0.0, max));
      _listScroll.jumpTo(target);
    });
  }

  KeyEventResult _handleKey(KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    final k = event.logicalKey;
    if (k == LogicalKeyboardKey.escape) {
      Navigator.of(context).pop();
      return KeyEventResult.handled;
    }
    if (_filtered.isEmpty) return KeyEventResult.ignored;
    if (k == LogicalKeyboardKey.arrowDown) {
      _moveSelection(1);
      return KeyEventResult.handled;
    }
    if (k == LogicalKeyboardKey.arrowUp) {
      _moveSelection(-1);
      return KeyEventResult.handled;
    }
    if (k == LogicalKeyboardKey.enter || k == LogicalKeyboardKey.numpadEnter) {
      _runEntry(_filtered[_selectedIndex.value.clamp(0, _filtered.length - 1)]);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    _syncCatalog(context);
    final isDesktop = AppBreakpoints.isDesktop(context);
    final maxH = (MediaQuery.sizeOf(context).height * 0.72).clamp(260.0, 520.0);

    return Dialog(
      backgroundColor: context.modalSurface,
      insetPadding: EdgeInsets.symmetric(
        horizontal: isDesktop ? AppSpacing.md : AppSpacing.sm + 4,
        vertical: AppSpacing.lg,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.container),
        side: BorderSide(color: context.glassBorderStrong),
      ),
      child: Focus(
        onKeyEvent: (_, event) => _handleKey(event),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 520, maxHeight: maxH),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _CommandPaletteSearchHeader(
                queryController: _queryController,
                inputFocus: _inputFocus,
                hintText: l10n.commandPaletteHint,
                isDesktop: isDesktop,
                onQueryChanged: () {
                  _selectedIndex.value = 0;
                  setState(() {});
                  if (_listScroll.hasClients) _listScroll.jumpTo(0);
                },
                onSubmitted: () {
                  if (_filtered.isNotEmpty) {
                    _runEntry(_filtered[
                        _selectedIndex.value.clamp(0, _filtered.length - 1)]);
                  }
                },
              ),
              Divider(height: 1, color: context.divider),
              Flexible(
                child: _CommandPaletteResultsList(
                  scrollController: _listScroll,
                  filtered: _filtered,
                  selectedIndex: _selectedIndex,
                  activeRowKey: _activeRowKey,
                  emptyLabel: l10n.commandPaletteEmpty,
                  onHoverIndex: (i) {
                    if (_selectedIndex.value != i) _selectedIndex.value = i;
                  },
                  onSelectEntry: _runEntry,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
