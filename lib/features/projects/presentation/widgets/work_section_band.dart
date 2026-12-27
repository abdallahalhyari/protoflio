import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';

/// Quiet chapter label + hairline divider organizing Work into commercial
/// case studies vs. live prototype & graduation capstone.
class WorkSectionBand extends StatelessWidget {
  const WorkSectionBand({
    super.key,
    required this.label,
  });

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          WorkBandLabel(label: label),
          const SizedBox(height: AppSpacing.xs + 2),
          Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  context.divider,
                  context.divider.withValues(alpha: 0.0),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class WorkBandLabel extends StatelessWidget {
  const WorkBandLabel({super.key, required this.label});
  final String label;
  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return Text(
      label.toUpperCase(),
      style: TextStyle(
        fontFamily: rtl ? AppTypography.bodyFont : AppTypography.monoFont,
        fontSize: AppTypography.caption,
        fontWeight: FontWeight.w700,
        letterSpacing: rtl ? 0 : 1.0,
        color: context.mutedText,
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
    );
  }
}
