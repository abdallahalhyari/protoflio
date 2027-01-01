import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/engineering/domain/entities/architecture_topic.dart';
import 'package:profile/features/engineering/presentation/utils/architecture_labels.dart';
import 'package:profile/features/engineering/presentation/widgets/architecture_topic_rail.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/tactile_step_button.dart';

/// A vertical topic list on desktop and a compact menu on narrow screens.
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

  const ArchitectureTopicTabs({
    super.key,
    required this.topics,
    required this.selectedIndex,
    required this.onSelectTopic,
    this.onKeyboardSelectTopic,
    this.vertical = false,
  });

  @override
  State<ArchitectureTopicTabs> createState() => _ArchitectureTopicTabsState();
}

class _ArchitectureTopicTabsState extends State<ArchitectureTopicTabs> {
  final Map<int, GlobalKey> _topicKeys = {};
  final Map<int, FocusNode> _topicFocusNodes = {};

  GlobalKey _keyFor(int i) =>
      _topicKeys.putIfAbsent(i, () => GlobalKey(debugLabel: 'arch_strip_$i'));

  FocusNode _focusNodeFor(int i) => _topicFocusNodes.putIfAbsent(
        i,
        () => FocusNode(debugLabel: 'arch_strip_focus_$i'),
      );

  @override
  void dispose() {
    for (final node in _topicFocusNodes.values) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  void didUpdateWidget(ArchitectureTopicTabs oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.vertical && widget.selectedIndex != oldWidget.selectedIndex) {
      final instant = HardwareKeyboard.instance.logicalKeysPressed.isNotEmpty;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final ctx = _topicKeys[widget.selectedIndex]?.currentContext;
        if (ctx == null || !ctx.mounted) return;
        Scrollable.ensureVisible(
          ctx,
          alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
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
    final pos = '${(safe + 1).toString().padLeft(2, '0')} / '
        '${total.toString().padLeft(2, '0')}';
    final l10n = AppLocalizations.of(context)!;

    final progress = Text(
      pos,
      textDirection: TextDirection.ltr,
      style: TextStyle(
        fontSize: AppTypography.caption,
        fontWeight: FontWeight.w600,
        color: context.mutedText,
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
    );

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
                padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm, vertical: AppSpacing.xs),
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Wrap(
                          spacing: AppSpacing.sm,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(
                              l10n.engineeringTopic,
                              style: TextStyle(
                                color: context.mutedText,
                                fontSize: AppTypography.caption,
                              ),
                            ),
                            progress,
                          ],
                        ),
                        Text(
                          architectureTopicLabel(l10n, topics[safe].title),
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xs),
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
