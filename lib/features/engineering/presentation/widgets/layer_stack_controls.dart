import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/widgets/tactile_interaction.dart';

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
class LayerTraceFlowButton extends StatelessWidget {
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
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final scheme = Theme.of(context).colorScheme;
    final startLabel = reverse ? 'L$stepCount' : 'L1';
    final endLabel = reverse ? 'L1' : 'L$stepCount';
    final semanticsLabel = reverse
        ? 'Trace recovery L$stepCount to L1'
        : 'Trace layers L1 to L$stepCount';

    return Semantics(
      button: true,
      label: semanticsLabel,
      child: TactileInkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(AppRadius.smd),
        builder: (context, hovered, focused) {
          final active = isTracing || hovered;
          return Container(
            constraints: const BoxConstraints(minHeight: 40),
            decoration: BoxDecoration(
              color: line.withValues(
                alpha: active ? (isDark ? 0.18 : 0.13) : (isDark ? 0.10 : 0.07),
              ),
              borderRadius: BorderRadius.circular(AppRadius.smd),
              border: Border.all(
                color: focused
                    ? scheme.primary
                    : line.withValues(
                        alpha: active
                            ? (isDark ? 0.55 : 0.42)
                            : (isDark ? 0.28 : 0.22),
                      ),
                width: focused ? 1.5 : 1.0,
              ),
            ),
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
                      isTracing
                          ? (reverse
                              ? Icons.north_rounded
                              : Icons.south_rounded)
                          : Icons.play_arrow_rounded,
                      size: 13,
                      color: line,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Text(
                      startLabel,
                      style: TextStyle(
                        fontFamily: AppTypography.monoFont,
                        fontSize: AppTypography.label,
                        fontWeight: FontWeight.w700,
                        color: line,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 3),
                      child: Icon(
                        Icons.arrow_forward_rounded,
                        size: 11,
                        color: line,
                        textDirection: TextDirection.ltr,
                      ),
                    ),
                    Text(
                      endLabel,
                      style: TextStyle(
                        fontFamily: AppTypography.monoFont,
                        fontSize: AppTypography.label,
                        fontWeight: FontWeight.w700,
                        color: line,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Top bar above the architecture tiers displaying the tier count indicator
/// alongside direction mode, trace signal trigger, and expand/collapse control.
class LayerStackHeaderBar extends StatelessWidget {
  const LayerStackHeaderBar({
    super.key,
    required this.tiersLabel,
    required this.stepCount,
    required this.line,
    required this.isTracing,
    required this.reverse,
    required this.allExpanded,
    required this.requestLabel,
    required this.recoveryLabel,
    required this.expandLabel,
    required this.onModeChanged,
    required this.onTriggerTrace,
    required this.onToggleExpandAll,
  });

  final String tiersLabel;
  final int stepCount;
  final Color line;
  final bool isTracing;
  final bool reverse;
  final bool allExpanded;
  final String requestLabel;
  final String recoveryLabel;
  final String expandLabel;
  final ValueChanged<bool> onModeChanged;
  final VoidCallback onTriggerTrace;
  final VoidCallback onToggleExpandAll;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.xs,
      crossAxisAlignment: WrapCrossAlignment.center,
      alignment: WrapAlignment.spaceBetween,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ExcludeSemantics(
              child: Container(
                width: 2.5,
                height: 16,
                decoration: BoxDecoration(
                  color: context.accentText,
                  borderRadius: BorderRadius.circular(AppRadius.xxs),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Text(
              tiersLabel,
              style: TextStyle(
                fontSize: AppTypography.caption,
                fontWeight: FontWeight.w700,
                color: context.accentText,
              ),
            ),
          ],
        ),
        Wrap(
          spacing: AppSpacing.xs,
          runSpacing: AppSpacing.xs,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            LayerFlowModeToggle(
              reverse: reverse,
              line: line,
              requestLabel: requestLabel,
              recoveryLabel: recoveryLabel,
              onChanged: onModeChanged,
            ),
            LayerTraceFlowButton(
              stepCount: stepCount,
              line: line,
              isTracing: isTracing,
              reverse: reverse,
              onPressed: onTriggerTrace,
            ),
            LayerExpandAllButton(
              allExpanded: allExpanded,
              label: expandLabel,
              onPressed: onToggleExpandAll,
            ),
          ],
        ),
      ],
    );
  }
}
