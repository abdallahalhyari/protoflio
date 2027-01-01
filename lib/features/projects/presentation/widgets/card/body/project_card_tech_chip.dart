import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';

/// Compact technology label in an expanded Work card.
class CardTechTagChip extends StatelessWidget {
  final String tag;

  const CardTechTagChip({super.key, required this.tag});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.tonalSurface,
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Text(
          tag,
          textDirection: TextDirection.ltr,
          style: TextStyle(
            fontFamily: AppTypography.monoFont,
            color: context.mutedText,
            fontSize: AppTypography.label,
            fontWeight: FontWeight.w500,
            height: 1.45,
          ),
        ),
      ),
    );
  }
}
