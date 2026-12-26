import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/utils/bidi.dart';

/// One achievement under a role, marked with a short editorial rule in the
/// timeline spine's colour. Every highlight carries the same weight.
class HighlightBullet extends StatelessWidget {
  const HighlightBullet({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 11,
            height: 1.5,
            margin: const EdgeInsetsDirectional.only(top: 10, end: 10),
            color: context.sequenceLine.withValues(alpha: 0.8),
          ),
          Expanded(
            child: Text(
              text,
              textDirection: textDirectionFor(context, text),
              textAlign: rtlAlignedStart(context, text),
              style: TextStyle(
                color: context.onSurface,
                fontSize: AppTypography.body,
                height: 1.55,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
