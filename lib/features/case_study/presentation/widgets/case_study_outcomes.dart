import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';

/// Use the same reading column as the role and problem sections.
class OutcomeNotes extends StatelessWidget {
  const OutcomeNotes({super.key, required this.items});

  final List<String> items;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (int i = 0; i < items.length; i++) ...[
            if (i > 0) Divider(height: AppSpacing.xl, color: context.divider),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsetsDirectional.only(
                      top: 2, end: AppSpacing.smd),
                  child: Icon(Icons.check_circle_outline_rounded,
                      size: 21, color: context.sequenceLine),
                ),
                Expanded(
                  child: Text(items[i],
                      style: TextStyle(
                        fontSize: AppTypography.lead,
                        height: 1.5,
                        color: context.onSurface,
                      )),
                ),
              ],
            ),
          ],
        ],
      );
}
