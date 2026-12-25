import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/utils/bidi.dart';

/// One labelled line of prose: a quiet label above its sentence (stacked) or
/// beside it in a clean two-column spec grid ([inline] on wide surfaces).
class LabeledLine extends StatelessWidget {
  const LabeledLine({
    super.key,
    required this.label,
    required this.text,
    this.maxLines,
    this.inline = false,
  });

  final String label;
  final String text;
  final int? maxLines;
  final bool inline;

  @override
  Widget build(BuildContext context) {
    final labelWidget = Text(
      label,
      style: TextStyle(
        fontSize: AppTypography.label,
        height: 1.45,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.2,
        color: context.sequenceLine,
      ),
    );

    final bodyWidget = Text(
      ltrContent(context, text),
      maxLines: maxLines,
      overflow: maxLines == null ? null : TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: inline ? AppTypography.body : AppTypography.label + 1,
        height: 1.55,
        color: context.onSurface.withValues(alpha: 0.92),
      ),
    );

    final useInline =
        inline && MediaQuery.textScalerOf(context).scale(14) <= 18;

    if (useInline) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            SizedBox(width: 88, child: labelWidget),
            const SizedBox(width: AppSpacing.md),
            Expanded(child: bodyWidget),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          labelWidget,
          const SizedBox(height: 2),
          bodyWidget,
        ],
      ),
    );
  }
}
