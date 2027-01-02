import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/tactile_interaction.dart';

part 'layer_stack_buttons.dart';
part 'layer_stack_trace_button.dart';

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
            _LayerFlowModeToggle(
              reverse: reverse,
              line: line,
              requestLabel: requestLabel,
              recoveryLabel: recoveryLabel,
              onChanged: onModeChanged,
            ),
            _LayerTraceFlowButton(
              stepCount: stepCount,
              line: line,
              isTracing: isTracing,
              reverse: reverse,
              onPressed: onTriggerTrace,
            ),
            _LayerExpandAllButton(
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
