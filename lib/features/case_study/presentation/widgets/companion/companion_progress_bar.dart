import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';

/// Quiet brushed-gold reading progress hairline pinned to the top edge of
/// case study pages, matching the main shell's section progress rule.
class CompanionTopReadingProgressBar extends StatelessWidget {
  const CompanionTopReadingProgressBar({
    super.key,
    required this.progress,
    required this.isDark,
  });

  final double progress;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final reduce = AppMedia.reduceMotion(context);
    final fill = isDark ? AppColors.goldSoft : AppColors.goldDeep;

    return Positioned(
      key: const Key('case_study_reading_progress_bar'),
      top: 0,
      left: 0,
      right: 0,
      height: 2.5,
      child: RepaintBoundary(
        child: ColoredBox(
          color: context.progressTrack,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final filledWidth =
                  constraints.maxWidth * progress.clamp(0.0, 1.0);
              return Align(
                alignment: AlignmentDirectional.centerStart,
                child: AnimatedContainer(
                  duration: reduce ? Duration.zero : AppMotion.micro,
                  curve: AppMotion.easeOutSnappy,
                  width: filledWidth,
                  height: double.infinity,
                  decoration: BoxDecoration(
                    color: fill,
                    gradient: isDark
                        ? const LinearGradient(
                            colors: [AppColors.gold, AppColors.goldSoft],
                          )
                        : null,
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
