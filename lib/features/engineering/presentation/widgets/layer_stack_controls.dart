import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';

/// Compact segmented selector toggling between Request flow (`L1 -> LN`) and
/// Recovery propagation (`LN -> L1`).
class LayerFlowModeToggle extends StatelessWidget {
  const LayerFlowModeToggle({
    super.key,
    required this.reverse,
    required this.line,
    required this.requestLabel,
    required this.recoveryLabel,
    required this.onChanged,
  });

  final bool reverse;
  final Color line;
  final String requestLabel;
  final String recoveryLabel;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.tonalSurface,
        borderRadius: BorderRadius.circular(AppRadius.smd),
        border: Border.all(color: context.glassBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.all(2),
        child: Wrap(
          spacing: 2,
          runSpacing: 2,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            _ModePill(
              label: requestLabel,
              icon: Icons.south_rounded,
              selected: !reverse,
              line: line,
              onTap: () => onChanged(false),
            ),
            _ModePill(
              label: recoveryLabel,
              icon: Icons.north_rounded,
              selected: reverse,
              line: line,
              onTap: () => onChanged(true),
            ),
          ],
        ),
      ),
    );
  }
}

class _ModePill extends StatelessWidget {
  const _ModePill({
    required this.label,
    required this.icon,
    required this.selected,
    required this.line,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final Color line;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final fg = selected ? line : context.mutedText;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: Material(
        color: selected
            ? line.withValues(alpha: isDark ? 0.18 : 0.12)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 36),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: AppSpacing.xs,
              ),
              child: ExcludeSemantics(
                child: Wrap(
                  spacing: 4,
                  runSpacing: 2,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Icon(icon, size: 12, color: fg),
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: AppTypography.label,
                        fontWeight:
                            selected ? FontWeight.w700 : FontWeight.w600,
                        color: fg,
                      ),
                    ),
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

/// Toggle button expanding or collapsing every tier note in a [LayerStack].
class LayerExpandAllButton extends StatelessWidget {
  const LayerExpandAllButton({
    super.key,
    required this.allExpanded,
    required this.label,
    required this.onPressed,
  });

  final bool allExpanded;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: Material(
        color: context.tonalSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.smd),
          side: BorderSide(color: context.glassBorder),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 40),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm + 2,
                vertical: AppSpacing.xs + 2,
              ),
              child: ExcludeSemantics(
                child: Wrap(
                  spacing: 4,
                  runSpacing: 2,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Icon(
                      allExpanded
                          ? Icons.unfold_less_rounded
                          : Icons.unfold_more_rounded,
                      size: 14,
                      color: context.accentText,
                    ),
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: AppTypography.label,
                        fontWeight: FontWeight.w600,
                        color: context.onSurface,
                      ),
                    ),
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

/// Interactive single-pass signal trace trigger (`L1 -> L4` or `L4 -> L1`) in
/// the [LayerStack] header. Keyboard-focusable with tactile press compression
/// and zero infinite tickers.
class LayerTraceFlowButton extends StatefulWidget {
  const LayerTraceFlowButton({
    super.key,
    required this.stepCount,
    required this.line,
    required this.isTracing,
    required this.reverse,
    required this.onPressed,
  });

  final int stepCount;
  final Color line;
  final bool isTracing;
  final bool reverse;
  final VoidCallback onPressed;

  @override
  State<LayerTraceFlowButton> createState() => _LayerTraceFlowButtonState();
}

class _LayerTraceFlowButtonState extends State<LayerTraceFlowButton> {
  bool _hovered = false;
  bool _focused = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final reduce = AppMedia.reduceMotion(context);
    final scheme = Theme.of(context).colorScheme;
    final active = widget.isTracing || _hovered;
    final startLabel = widget.reverse ? 'L${widget.stepCount}' : 'L1';
    final endLabel = widget.reverse ? 'L1' : 'L${widget.stepCount}';
    final semanticsLabel = widget.reverse
        ? 'Trace recovery L${widget.stepCount} to L1'
        : 'Trace layers L1 to L${widget.stepCount}';

    return Semantics(
      button: true,
      label: semanticsLabel,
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
            color: widget.line.withValues(
              alpha: active ? (isDark ? 0.18 : 0.13) : (isDark ? 0.10 : 0.07),
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.smd),
              side: BorderSide(
                color: _focused
                    ? scheme.primary
                    : widget.line.withValues(
                        alpha: active
                            ? (isDark ? 0.55 : 0.42)
                            : (isDark ? 0.28 : 0.22),
                      ),
                width: _focused ? 1.5 : 1.0,
              ),
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: widget.onPressed,
              onFocusChange: (f) => setState(() => _focused = f),
              onTapDown: (_) => setState(() => _pressed = true),
              onTapUp: (_) => setState(() => _pressed = false),
              onTapCancel: () => setState(() => _pressed = false),
              hoverColor: Colors.transparent,
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 40),
                child: ExcludeSemantics(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm + 2,
                      vertical: AppSpacing.xs + 2,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      textDirection: TextDirection.ltr,
                      children: [
                        Icon(
                          widget.isTracing
                              ? (widget.reverse
                                  ? Icons.north_rounded
                                  : Icons.south_rounded)
                              : Icons.play_arrow_rounded,
                          size: 13,
                          color: widget.line,
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Text(
                          startLabel,
                          style: TextStyle(
                            fontFamily: AppTypography.monoFont,
                            fontSize: AppTypography.label,
                            fontWeight: FontWeight.w700,
                            color: widget.line,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 3),
                          child: Icon(
                            Icons.arrow_forward_rounded,
                            size: 11,
                            color: widget.line,
                            textDirection: TextDirection.ltr,
                          ),
                        ),
                        Text(
                          endLabel,
                          style: TextStyle(
                            fontFamily: AppTypography.monoFont,
                            fontSize: AppTypography.label,
                            fontWeight: FontWeight.w700,
                            color: widget.line,
                            fontFeatures: const [FontFeature.tabularFigures()],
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
