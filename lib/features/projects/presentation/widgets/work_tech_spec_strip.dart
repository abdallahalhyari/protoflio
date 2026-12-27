import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';

/// Minimal typographic technology list for Work cards, Experience roles, and
/// Case Study mastheads: crisp monospace items with clean spacing and zero
/// bordered pill clutter or trailing orphan punctuation.
class WorkTechSpecStrip extends StatelessWidget {
  const WorkTechSpecStrip({
    super.key,
    required this.tags,
    this.maxItems,
  });

  final List<String> tags;
  final int? maxItems;

  @override
  Widget build(BuildContext context) {
    final visible = maxItems == null ? tags : tags.take(maxItems!).toList();
    if (visible.isEmpty) return const SizedBox.shrink();

    final textStyle = TextStyle(
      fontFamily: AppTypography.monoFont,
      fontSize: AppTypography.caption,
      fontWeight: FontWeight.w500,
      color: context.mutedText,
      height: 1.5,
    );

    return Wrap(
      spacing: AppSpacing.md,
      runSpacing: 6,
      children: [
        for (final tag in visible)
          Text(
            tag,
            textDirection: TextDirection.ltr,
            style: textStyle,
          ),
      ],
    );
  }
}
