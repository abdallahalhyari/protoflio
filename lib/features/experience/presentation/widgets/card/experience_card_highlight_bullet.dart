import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/utils/bidi.dart';
import 'package:profile/shared/widgets/directional_icon.dart';

/// One achievement under a role, marked with a short teal rule (the
/// timeline spine's colour). Every highlight carries the same weight:
/// none is singled out in a gold lead-in.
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
          Padding(
            padding: const EdgeInsetsDirectional.only(top: 4, end: 8),
            child: DirIcon(
              Icons.chevron_right_rounded,
              size: 15,
              color: context.sequenceLine,
            ),
          ),
          Expanded(
            child: Text(
              ltrContent(context, text),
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
