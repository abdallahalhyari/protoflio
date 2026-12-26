import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';

/// Plain typographic technology item on mobile Work cards (no pill borders).
class CardTechTagChip extends StatelessWidget {
  final String tag;

  const CardTechTagChip({super.key, required this.tag});

  @override
  Widget build(BuildContext context) {
    return Text(
      tag,
      textDirection: TextDirection.ltr,
      style: TextStyle(
        fontFamily: AppTypography.monoFont,
        color: context.mutedText,
        fontSize: AppTypography.label,
        fontWeight: FontWeight.w500,
        height: 1.45,
      ),
    );
  }
}
