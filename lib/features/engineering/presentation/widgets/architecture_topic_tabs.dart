import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/engineering/domain/entities/architecture_topic.dart';
import 'package:profile/features/engineering/presentation/utils/architecture_labels.dart';
import 'package:profile/features/engineering/presentation/widgets/architecture_topic_rail.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/utils/bidi.dart';
import 'package:profile/shared/widgets/edge_fade_scroller.dart';
import 'package:profile/shared/widgets/tactile_step_button.dart';

/// Architecture topic selector: renders as a horizontal numbered blueprint
/// studio strip on desktop ([horizontalStrip]), a vertical rail when
/// [vertical] is true, or a compact topic menu on mobile / narrow screens.
class ArchitectureTopicTabs extends StatefulWidget {
  final List<ArchitectureTopic> topics;
  final int selectedIndex;
  final ValueChanged<int> onSelectTopic;

  /// Optional callback invoked instead of [onSelectTopic] when the selection
  /// was initiated from the keyboard (arrow keys, Home/End, or Enter/Space),
  /// allowing the parent to cut immediately with zero transition animation.
  final ValueChanged<int>? onKeyboardSelectTopic;

  /// When true, renders a numbered vertical index rail.
  final bool vertical;

  /// When true (desktop Blueprint Studio layout), renders a sleek horizontal
  /// numbered topic strip with pinned `01 / 07` prev/next controls and
  /// instant arrow-key navigation.
  final bool horizontalStrip;

  const ArchitectureTopicTabs({
    super.key,
    required this.topics,
    required this.selectedIndex,
    required this.onSelectTopic,
    this.onKeyboardSelectTopic,
    this.vertical = false,
    this.horizontalStrip = false,
  });

  @override
  State<ArchitectureTopicTabs> createState() => _ArchitectureTopicTabsState();
}

class _ArchitectureTopicTabsState extends State<ArchitectureTopicTabs> {
  final Map<int, GlobalKey> _pillKeys = {};
  final Map<int, FocusNode> _pillFocusNodes = {};

  GlobalKey _keyFor(int i) =>
      _pillKeys.putIfAbsent(i, () => GlobalKey(debugLabel: 'arch_strip_$i'));

  FocusNode _focusNodeFor(int i) => _pillFocusNodes.putIfAbsent(
        i,
        () => FocusNode(debugLabel: 'arch_strip_focus_$i'),
      );

  @override
  void dispose() {
    for (final node in _pillFocusNodes.values) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  void didUpdateWidget(ArchitectureTopicTabs oldWidget) {
    super.didUpdateWidget(oldWidget);
    if ((widget.horizontalStrip || widget.vertical) &&
        widget.selectedIndex != oldWidget.selectedIndex) {
      final instant = HardwareKeyboard.instance.logicalKeysPressed.isNotEmpty;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final ctx = _pillKeys[widget.selectedIndex]?.currentContext;
        if (ctx == null || !ctx.mounted) return;
        Scrollable.ensureVisible(
          ctx,
          alignment: 0.35,
          alignmentPolicy: widget.vertical
              ? ScrollPositionAlignmentPolicy.keepVisibleAtEnd
              : ScrollPositionAlignmentPolicy.explicit,
          duration: (instant || AppMedia.reduceMotion(context))
              ? Duration.zero
              : AppMotion.snap,
          curve: AppMotion.easeOutSnappy,
        );
      });
    }
  }

  void _select(int index, {required bool keyboard}) {
    if (keyboard && widget.onKeyboardSelectTopic != null) {
      widget.onKeyboardSelectTopic!(index);
    } else {
      widget.onSelectTopic(index);
    }
  }

  void _stepByKeyboard(int index) {
    final total = widget.topics.length;
    if (total == 0) return;
    final target = ((index % total) + total) % total;
    _focusNodeFor(target).requestFocus();
    _select(target, keyboard: true);
  }

  @override
  Widget build(BuildContext context) {
    final topics = widget.topics;
    if (topics.isEmpty) return const SizedBox.shrink();
    final total = topics.length;
    final safe = widget.selectedIndex.clamp(0, total - 1);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final pos = ltrAlways(
      context,
      '${(safe + 1).toString().padLeft(2, '0')} / '
      '${total.toString().padLeft(2, '0')}',
    );
    final l10n = AppLocalizations.of(context)!;

    final progress = Text(
      pos,
      style: TextStyle(
        fontSize: AppTypography.caption,
        fontWeight: FontWeight.w600,
        color: context.mutedText,
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
    );

    if (widget.horizontalStrip) {
      final forwardKey =
          isRtl ? LogicalKeyboardKey.arrowLeft : LogicalKeyboardKey.arrowRight;
      final backwardKey =
          isRtl ? LogicalKeyboardKey.arrowRight : LogicalKeyboardKey.arrowLeft;

      return Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: context.cardGlass,
          borderRadius: BorderRadius.circular(AppRadius.card),
          border: Border.all(color: context.glassBorder),
        ),
        child: Row(
          children: [
            Expanded(
              child: CallbackShortcuts(
                bindings: <ShortcutActivator, VoidCallback>{
                  SingleActivator(forwardKey): () => _stepByKeyboard(safe + 1),
                  SingleActivator(backwardKey): () => _stepByKeyboard(safe - 1),
                  const SingleActivator(LogicalKeyboardKey.home): () =>
                      _stepByKeyboard(0),
                  const SingleActivator(LogicalKeyboardKey.end): () =>
                      _stepByKeyboard(total - 1),
                },
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final pills = [
                      for (int i = 0; i < total; i++)
                        KeyedSubtree(
                          key: _keyFor(i),
                          child: BlueprintStripPill(
                            index: i,
                            topic: topics[i],
                            isSelected: safe == i,
                            focusNode: _focusNodeFor(i),
                            onTap: (keyboard) => _select(i, keyboard: keyboard),
                          ),
                        ),
                    ];
                    if (constraints.maxWidth >= 560) {
                      return Wrap(
                        spacing: AppSpacing.xs,
                        runSpacing: AppSpacing.xs,
                        children: pills,
                      );
                    }
                    return EdgeFadeScroller(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          for (int i = 0; i < pills.length; i++) ...[
                            if (i > 0) const SizedBox(width: AppSpacing.xs),
                            pills[i],
                          ],
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
            Container(
              width: 1,
              height: 24,
              margin: const EdgeInsets.symmetric(horizontal: AppSpacing.sm + 2),
              color: context.divider,
            ),
            progress,
            const SizedBox(width: AppSpacing.sm),
            TactileStepButton(
              tooltip: l10n.previousTopic,
              icon: Icons.arrow_back_rounded,
              iconSize: 18,
              nudgeDirection: true,
              onStepPressed: (keyboard) => _select(
                (safe - 1 + total) % total,
                keyboard: keyboard,
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
            TactileStepButton(
              tooltip: l10n.nextTopic,
              icon: Icons.arrow_forward_rounded,
              iconSize: 18,
              nudgeDirection: true,
              onStepPressed: (keyboard) => _select(
                (safe + 1) % total,
                keyboard: keyboard,
              ),
            ),
          ],
        ),
      );
    }

    if (widget.vertical) {
      return CallbackShortcuts(
          bindings: {
            const SingleActivator(LogicalKeyboardKey.arrowDown): () =>
                _stepByKeyboard(safe + 1),
            const SingleActivator(LogicalKeyboardKey.arrowUp): () =>
                _stepByKeyboard(safe - 1),
            const SingleActivator(LogicalKeyboardKey.arrowRight): () =>
                _stepByKeyboard(safe + (isRtl ? -1 : 1)),
            const SingleActivator(LogicalKeyboardKey.arrowLeft): () =>
                _stepByKeyboard(safe + (isRtl ? 1 : -1)),
            const SingleActivator(LogicalKeyboardKey.home): () =>
                _stepByKeyboard(0),
            const SingleActivator(LogicalKeyboardKey.end): () =>
                _stepByKeyboard(total - 1),
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (int i = 0; i < topics.length; i++) ...[
                if (i > 0 && safe != i && safe != i - 1)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Divider(
                        height: 1, thickness: 1, color: context.divider),
                  )
                else if (i > 0)
                  const SizedBox(height: AppSpacing.xs),
                ArchitectureRailRow(
                  key: _keyFor(i),
                  focusNode: _focusNodeFor(i),
                  index: i,
                  topic: topics[i],
                  isSelected: safe == i,
                  onTap: () => widget.onSelectTopic(i),
                ),
              ],
            ],
          ));
    }
    return Row(
      children: [
        Expanded(
          child: MenuAnchor(
            style: MenuStyle(
              backgroundColor: WidgetStatePropertyAll(context.modalSurface),
              surfaceTintColor:
                  const WidgetStatePropertyAll(Colors.transparent),
              elevation: const WidgetStatePropertyAll(12),
              shape: WidgetStatePropertyAll(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.control),
                  side: BorderSide(color: context.glassBorder),
                ),
              ),
            ),
            menuChildren: [
              for (int i = 0; i < total; i++)
                MenuItemButton(
                  onPressed: () => widget.onSelectTopic(i),
                  leadingIcon: i == safe
                      ? Icon(Icons.check_rounded, color: context.sequenceLine)
                      : SizedBox(
                          width: 24,
                          child: Center(
                            child: Text(
                              '${i + 1}',
                              style: TextStyle(
                                fontSize: AppTypography.label,
                                color: context.mutedText,
                                fontFeatures: const [
                                  FontFeature.tabularFigures(),
                                ],
                              ),
                            ),
                          ),
                        ),
                  child: Text(architectureTopicLabel(l10n, topics[i].title)),
                ),
            ],
            builder: (context, controller, _) => OutlinedButton(
              onPressed: controller.isOpen ? controller.close : controller.open,
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(0, 44),
                backgroundColor: context.tonalSurface,
                foregroundColor: context.onSurface,
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
                side: BorderSide(
                  color: controller.isOpen
                      ? context.sequenceLine
                      : context.glassBorderStrong,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.control),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Wrap(
                      spacing: AppSpacing.sm,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [Text(l10n.engineeringTopic), progress],
                    ),
                  ),
                  Icon(
                    controller.isOpen
                        ? Icons.expand_less_rounded
                        : Icons.expand_more_rounded,
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        TactileStepButton(
          tooltip: l10n.previousTopic,
          icon: Icons.arrow_back_rounded,
          iconSize: 18,
          nudgeDirection: true,
          onStepPressed: (keyboard) => _select(
            (safe - 1 + total) % total,
            keyboard: keyboard,
          ),
        ),
        const SizedBox(width: AppSpacing.xs + 2),
        TactileStepButton(
          tooltip: l10n.nextTopic,
          icon: Icons.arrow_forward_rounded,
          iconSize: 18,
          nudgeDirection: true,
          onStepPressed: (keyboard) => _select(
            (safe + 1) % total,
            keyboard: keyboard,
          ),
        ),
      ],
    );
  }
}
