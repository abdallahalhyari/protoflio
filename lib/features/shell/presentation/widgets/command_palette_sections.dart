part of 'command_palette_dialog.dart';

class _CommandPaletteSearchHeader extends StatelessWidget {
  const _CommandPaletteSearchHeader({
    required this.queryController,
    required this.inputFocus,
    required this.hintText,
    required this.isDesktop,
    required this.onQueryChanged,
    required this.onSubmitted,
  });

  final TextEditingController queryController;
  final FocusNode inputFocus;
  final String hintText;
  final bool isDesktop;
  final VoidCallback onQueryChanged;
  final VoidCallback onSubmitted;

  @override
  Widget build(BuildContext context) {
    return Padding(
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
              controller: queryController,
              focusNode: inputFocus,
              style: TextStyle(
                color: context.onSurface,
                fontSize: isDesktop ? AppTypography.lead : AppTypography.body,
              ),
              decoration: InputDecoration(
                isDense: true,
                hintText: hintText,
                hintStyle: TextStyle(
                  color: context.mutedText,
                  fontSize:
                      isDesktop ? AppTypography.lead : AppTypography.caption,
                ),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 10),
              ),
              onChanged: (_) => onQueryChanged(),
              onSubmitted: (_) => onSubmitted(),
            ),
          ),
          if (isDesktop &&
              (defaultTargetPlatform == TargetPlatform.macOS || kIsWeb))
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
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
          const PortfolioCloseButton(tonalFill: false),
        ],
      ),
    );
  }
}

class _CommandPaletteResultsList extends StatelessWidget {
  const _CommandPaletteResultsList({
    required this.scrollController,
    required this.filtered,
    required this.selectedIndex,
    required this.activeRowKey,
    required this.emptyLabel,
    required this.onHoverIndex,
    required this.onSelectEntry,
  });

  final ScrollController scrollController;
  final List<PaletteEntry> filtered;
  final ValueListenable<int> selectedIndex;
  final GlobalKey activeRowKey;
  final String emptyLabel;
  final ValueChanged<int> onHoverIndex;
  final ValueChanged<PaletteEntry> onSelectEntry;

  @override
  Widget build(BuildContext context) {
    if (filtered.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Text(
          emptyLabel,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: context.mutedText,
            fontSize: AppTypography.body,
          ),
        ),
      );
    }

    return ValueListenableBuilder<int>(
      valueListenable: selectedIndex,
      builder: (context, selected, _) {
        final activeIndex = selected.clamp(0, filtered.length - 1);
        return ListView.builder(
          controller: scrollController,
          shrinkWrap: true,
          padding: const EdgeInsets.all(AppSpacing.sm),
          itemCount: filtered.length,
          itemBuilder: (context, i) {
            final item = filtered[i];
            final prevCat = i > 0 ? filtered[i - 1].category : null;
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
                PaletteRow(
                  key: i == activeIndex ? activeRowKey : null,
                  entry: item,
                  selected: i == activeIndex,
                  onHover: () => onHoverIndex(i),
                  onTap: () => onSelectEntry(item),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
