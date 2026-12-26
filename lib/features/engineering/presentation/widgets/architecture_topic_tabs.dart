import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/engineering/domain/entities/architecture_topic.dart';
import 'package:profile/features/engineering/presentation/utils/architecture_labels.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/utils/bidi.dart';
import 'package:profile/shared/widgets/directional_icon.dart';
import 'package:profile/shared/widgets/edge_fade_scroller.dart';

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
    if (widget.horizontalStrip &&
        widget.selectedIndex != oldWidget.selectedIndex) {
      final instant = HardwareKeyboard.instance.logicalKeysPressed.isNotEmpty;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final ctx = _pillKeys[widget.selectedIndex]?.currentContext;
        if (ctx == null || !ctx.mounted) return;
        Scrollable.ensureVisible(
          ctx,
          alignment: 0.35,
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
                          child: _BlueprintStripPill(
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
            _RailStepBtn(
              tooltip: l10n.previousTopic,
              icon: Icons.arrow_back_rounded,
              onPressed: (keyboard) => _select(
                (safe - 1 + total) % total,
                keyboard: keyboard,
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
            _RailStepBtn(
              tooltip: l10n.nextTopic,
              icon: Icons.arrow_forward_rounded,
              onPressed: (keyboard) => _select(
                (safe + 1) % total,
                keyboard: keyboard,
              ),
            ),
          ],
        ),
      );
    }

    final controls = Row(
      children: [
        Expanded(
          child: widget.vertical
              ? progress
              : MenuAnchor(
                  style: MenuStyle(
                    backgroundColor:
                        WidgetStatePropertyAll(context.modalSurface),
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
                            ? Icon(Icons.check_rounded,
                                color: context.sequenceLine)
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
                        child:
                            Text(architectureTopicLabel(l10n, topics[i].title)),
                      ),
                  ],
                  builder: (context, controller, _) => OutlinedButton(
                    onPressed:
                        controller.isOpen ? controller.close : controller.open,
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(0, 44),
                      backgroundColor: context.tonalSurface,
                      foregroundColor: context.onSurface,
                      padding:
                          const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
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
        if (!widget.vertical) const SizedBox(width: AppSpacing.sm),
        _RailStepBtn(
          tooltip: l10n.previousTopic,
          icon: Icons.arrow_back_rounded,
          onPressed: (keyboard) => _select(
            (safe - 1 + total) % total,
            keyboard: keyboard,
          ),
        ),
        const SizedBox(width: AppSpacing.xs + 2),
        _RailStepBtn(
          tooltip: l10n.nextTopic,
          icon: Icons.arrow_forward_rounded,
          onPressed: (keyboard) => _select(
            (safe + 1) % total,
            keyboard: keyboard,
          ),
        ),
      ],
    );
    if (!widget.vertical) return controls;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (int i = 0; i < topics.length; i++) ...[
          if (i > 0 && safe != i && safe != i - 1)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Divider(height: 1, thickness: 1, color: context.divider),
            )
          else if (i > 0)
            const SizedBox(height: AppSpacing.xs),
          _ArchitectureRailRow(
            index: i,
            topic: topics[i],
            isSelected: safe == i,
            onTap: () => widget.onSelectTopic(i),
          ),
        ],
        const SizedBox(height: AppSpacing.md),
        controls,
      ],
    );
  }
}

class _BlueprintStripPill extends StatefulWidget {
  const _BlueprintStripPill({
    required this.index,
    required this.topic,
    required this.isSelected,
    required this.focusNode,
    required this.onTap,
  });

  final int index;
  final ArchitectureTopic topic;
  final bool isSelected;
  final FocusNode focusNode;
  final ValueChanged<bool> onTap;

  @override
  State<_BlueprintStripPill> createState() => _BlueprintStripPillState();
}

class _BlueprintStripPillState extends State<_BlueprintStripPill> {
  bool _hovered = false;
  bool _focused = false;
  bool _pressed = false;
  bool _sawPointerDown = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final reduce = AppMedia.reduceMotion(context);
    final isDark = context.isDarkMode;
    final active = widget.isSelected;
    final numLabel = (widget.index + 1).toString().padLeft(2, '0');
    final label = architectureTopicLabel(l10n, widget.topic.title);

    return Semantics(
      button: true,
      selected: active,
      label: label,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (e) {
          if (e.kind == PointerDeviceKind.mouse) {
            setState(() => _hovered = true);
          }
        },
        onExit: (_) {
          if (_hovered) setState(() => _hovered = false);
        },
        child: AnimatedScale(
          scale: !reduce && _pressed ? 0.97 : 1.0,
          duration: reduce
              ? Duration.zero
              : (_pressed ? AppMotion.micro : AppMotion.xs),
          curve: AppMotion.easeOutSnappy,
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              focusNode: widget.focusNode,
              onTap: () {
                final keyboard = !_sawPointerDown;
                _sawPointerDown = false;
                widget.onTap(keyboard);
              },
              onFocusChange: (f) => setState(() => _focused = f),
              onTapDown: (_) {
                _sawPointerDown = true;
                setState(() => _pressed = true);
              },
              onTapUp: (_) => setState(() => _pressed = false),
              onTapCancel: () {
                _sawPointerDown = false;
                setState(() => _pressed = false);
              },
              borderRadius: BorderRadius.circular(AppRadius.control),
              hoverColor: Colors.transparent,
              child: ExcludeSemantics(
                child: AnimatedContainer(
                  duration: reduce ? Duration.zero : AppMotion.chipHover,
                  curve: AppMotion.easeOutSnappy,
                  constraints: const BoxConstraints(minHeight: 44),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: active
                        ? (isDark
                            ? AppColors.darkCardHover
                            : context.tonalSurface)
                        : (_hovered
                            ? context.tonalSurface
                            : Colors.transparent),
                    borderRadius: BorderRadius.circular(AppRadius.control),
                    border: Border.all(
                      color: _focused
                          ? scheme.primary
                          : (active
                              ? context.accentText
                                  .withValues(alpha: isDark ? 0.44 : 0.34)
                              : Colors.transparent),
                      width: _focused ? 1.5 : 1.0,
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            numLabel,
                            style: TextStyle(
                              fontSize: AppTypography.label,
                              fontWeight: FontWeight.w700,
                              color: active
                                  ? context.accentText
                                  : context.mutedText,
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Text(
                            label,
                            style: TextStyle(
                              fontSize: AppTypography.body,
                              fontWeight:
                                  active ? FontWeight.w700 : FontWeight.w500,
                              color: active
                                  ? context.onSurface
                                  : (_hovered
                                      ? context.onSurface
                                      : context.mutedText),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 3),
                      AnimatedOpacity(
                        opacity: active ? 1.0 : 0.0,
                        duration: reduce ? Duration.zero : AppMotion.chipHover,
                        curve: AppMotion.easeOutSnappy,
                        child: AnimatedScale(
                          scale: active ? 1.0 : 0.9,
                          duration:
                              reduce ? Duration.zero : AppMotion.chipHover,
                          curve: AppMotion.easeOutSnappy,
                          child: Container(
                            width: 18,
                            height: 2,
                            decoration: BoxDecoration(
                              color: context.accentText,
                              borderRadius:
                                  BorderRadius.circular(AppRadius.hairline),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ArchitectureRailRow extends StatefulWidget {
  const _ArchitectureRailRow({
    required this.index,
    required this.topic,
    required this.isSelected,
    required this.onTap,
  });

  final int index;
  final ArchitectureTopic topic;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  State<_ArchitectureRailRow> createState() => _ArchitectureRailRowState();
}

class _ArchitectureRailRowState extends State<_ArchitectureRailRow> {
  bool _hovered = false;
  bool _focused = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final reduce = AppMedia.reduceMotion(context);
    final active = widget.isSelected;
    final label = architectureTopicLabel(
      AppLocalizations.of(context)!,
      widget.topic.title,
    );
    final numLabel = (widget.index + 1).toString().padLeft(2, '0');

    final bgColor = active
        ? context.cardGlass
        : (_hovered ? context.tonalSurface : Colors.transparent);
    final borderColor = _focused
        ? scheme.primary
        : (active
            ? scheme.primary.withValues(alpha: context.isDarkMode ? 0.36 : 0.28)
            : Colors.transparent);

    return Semantics(
      button: true,
      selected: active,
      label: label,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (e) {
          if (e.kind == PointerDeviceKind.mouse) {
            setState(() => _hovered = true);
          }
        },
        onExit: (_) {
          if (_hovered) setState(() => _hovered = false);
        },
        child: AnimatedScale(
          scale: !reduce && _pressed ? 0.98 : 1.0,
          duration: reduce
              ? Duration.zero
              : (_pressed ? AppMotion.micro : AppMotion.xs),
          curve: AppMotion.easeOutSnappy,
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              onTap: widget.onTap,
              onFocusChange: (f) => setState(() => _focused = f),
              onTapDown: (_) => setState(() => _pressed = true),
              onTapUp: (_) => setState(() => _pressed = false),
              onTapCancel: () => setState(() => _pressed = false),
              borderRadius: BorderRadius.circular(AppRadius.control),
              hoverColor: Colors.transparent,
              child: ExcludeSemantics(
                child: AnimatedContainer(
                  duration: reduce ? Duration.zero : AppMotion.chipHover,
                  curve: AppMotion.easeOutSnappy,
                  constraints: const BoxConstraints(minHeight: 54),
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(AppRadius.control),
                    border: Border.all(color: borderColor, width: 1.5),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AnimatedContainer(
                          duration:
                              reduce ? Duration.zero : AppMotion.chipHover,
                          width: 2.5,
                          color: active ? scheme.primary : Colors.transparent,
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsetsDirectional.fromSTEB(
                              12,
                              9,
                              12,
                              9,
                            ),
                            child: Row(
                              children: [
                                SizedBox(
                                  width: 26,
                                  child: Text(
                                    numLabel,
                                    style: TextStyle(
                                      fontSize: AppTypography.caption,
                                      fontWeight: FontWeight.w700,
                                      color: active
                                          ? context.accentText
                                          : context.mutedText,
                                      fontFeatures: const [
                                        FontFeature.tabularFigures(),
                                      ],
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        widget.topic.category,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: AppTypography.label,
                                          fontWeight: FontWeight.w600,
                                          color: active
                                              ? context.sequenceLine
                                              : context.mutedText,
                                          height: 1.2,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        label,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: AppTypography.body,
                                          fontWeight: active
                                              ? FontWeight.w700
                                              : FontWeight.w600,
                                          color: active
                                              ? context.onSurface
                                              : context.onSurface
                                                  .withValues(alpha: 0.86),
                                          height: 1.25,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (active || _hovered) ...[
                                  const SizedBox(width: AppSpacing.xs),
                                  DirIcon(
                                    Icons.arrow_forward_rounded,
                                    size: 14,
                                    color: active
                                        ? context.accentText
                                        : context.mutedText,
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RailStepBtn extends StatefulWidget {
  const _RailStepBtn({
    required this.tooltip,
    required this.icon,
    required this.onPressed,
  });

  final String tooltip;
  final IconData icon;
  final ValueChanged<bool> onPressed;

  @override
  State<_RailStepBtn> createState() => _RailStepBtnState();
}

class _RailStepBtnState extends State<_RailStepBtn> {
  bool _hovered = false;
  bool _focused = false;
  bool _pressed = false;
  bool _sawPointerDown = false;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final reduce = AppMedia.reduceMotion(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final isForward = widget.icon == Icons.arrow_forward_rounded;
    final nudge = (isForward ? 0.14 : -0.14) * (isRtl ? -1 : 1);

    return Tooltip(
      message: widget.tooltip,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (e) {
          if (e.kind == PointerDeviceKind.mouse) {
            setState(() => _hovered = true);
          }
        },
        onExit: (_) {
          if (_hovered) setState(() => _hovered = false);
        },
        child: AnimatedScale(
          scale: !reduce && _pressed ? 0.97 : 1.0,
          duration: reduce
              ? Duration.zero
              : (_pressed ? AppMotion.micro : AppMotion.xs),
          curve: AppMotion.easeOutSnappy,
          child: Material(
            color: _hovered ? context.tonalSurfaceHover : context.tonalSurface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.control),
              side: BorderSide(
                color: _focused
                    ? scheme.primary
                    : (_hovered
                        ? context.accentText.withValues(alpha: 0.45)
                        : context.glassBorderStrong),
                width: _focused ? 1.5 : 1.0,
              ),
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () {
                final keyboard = !_sawPointerDown;
                _sawPointerDown = false;
                widget.onPressed(keyboard);
              },
              onFocusChange: (f) => setState(() => _focused = f),
              onTapDown: (_) {
                _sawPointerDown = true;
                setState(() => _pressed = true);
              },
              onTapUp: (_) => setState(() => _pressed = false),
              onTapCancel: () {
                _sawPointerDown = false;
                setState(() => _pressed = false);
              },
              hoverColor: Colors.transparent,
              child: SizedBox(
                width: 44,
                height: 44,
                child: Center(
                  child: AnimatedSlide(
                    offset:
                        _hovered && !reduce ? Offset(nudge, 0) : Offset.zero,
                    duration: reduce ? Duration.zero : AppMotion.chipHover,
                    curve: AppMotion.easeOutSnappy,
                    child: DirIcon(
                      widget.icon,
                      size: 18,
                      color: _hovered ? context.accentText : context.onSurface,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
