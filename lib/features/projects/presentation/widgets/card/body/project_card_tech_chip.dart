import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';

/// One technology on a Work card. A non-interactive machined pill matching
/// the Skills and Live Demo tag grammar.
class CardTechTagChip extends StatelessWidget {
  final String tag;

  const CardTechTagChip({super.key, required this.tag});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: context.tonalSurface,
        borderRadius: BorderRadius.circular(AppRadius.chip),
        border: Border.all(color: context.divider),
      ),
      child: Text(
        tag,
        textDirection: TextDirection.ltr,
        style: TextStyle(
          color: context.mutedText,
          fontSize: AppTypography.label,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
