import 'package:flutter/material.dart';

import 'package:profile/core/theme/surface_tone.dart';

/// Between-section separator on mobile continuous scroll: a short
/// centred rule that fades out at both ends.
///
/// It used to carry a "02 · EXPERIENCE" label, but every section now opens
/// with a masthead kicker ("FEATURE 02 · …") straight after it, so the
/// label repeated itself. [number] and [title] remain for callers and are
/// exposed to screen readers only through the section's own header.
class MobileSectionDivider extends StatelessWidget {
  const MobileSectionDivider({
    super.key,
    required this.number,
    required this.title,
  });

  final String number;
  final String title;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 36),
        child: Center(
          child: Container(
            width: 56,
            height: 1.5,
            color: context.guillocheRule,
          ),
        ),
      ),
    );
  }
}
