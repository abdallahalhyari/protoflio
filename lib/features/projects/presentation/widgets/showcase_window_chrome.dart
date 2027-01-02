import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/utils/bidi.dart';

/// Top window chrome strip inside [ShowcaseWindowFrame], showing window dots,
/// host identifier, and category badge in single-row or stacked layout.
class WindowChromeBar extends StatelessWidget {
  const WindowChromeBar({
    super.key,
    required this.hostLabel,
    required this.badgeLabel,
    required this.badgeTone,
    required this.stackLargeMobileChrome,
  });

  final String hostLabel;
  final String badgeLabel;
  final Color badgeTone;
  final bool stackLargeMobileChrome;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final hostGroup = Row(
      mainAxisSize:
          stackLargeMobileChrome ? MainAxisSize.max : MainAxisSize.min,
      children: [
        for (var d = 0; d < 3; d++) ...[
          if (d > 0) const SizedBox(width: 5),
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: context.mutedText.withValues(alpha: 0.35),
            ),
          ),
        ],
        const SizedBox(width: AppSpacing.sm),
        Flexible(
          child: Text(
            ltrAlways(context, hostLabel),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: AppTypography.monoFont,
              fontSize: AppTypography.label,
              color: context.mutedText,
            ),
          ),
        ),
      ],
    );

    final badge = Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: badgeTone.withValues(alpha: isDark ? 0.14 : 0.10),
        borderRadius: BorderRadius.circular(AppRadius.xs),
        border: Border.all(
          color: badgeTone.withValues(alpha: 0.35),
        ),
      ),
      child: Text(
        badgeLabel,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontFamily: AppTypography.monoFont,
          fontSize: AppTypography.label,
          fontWeight: FontWeight.w700,
          color: badgeTone,
        ),
      ),
    );

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.smd,
        vertical: AppSpacing.xs + 2,
      ),
      decoration: BoxDecoration(
        color: context.tonalSurface,
        border: Border(
          bottom: BorderSide(color: context.divider),
        ),
      ),
      child: stackLargeMobileChrome
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                hostGroup,
                const SizedBox(height: AppSpacing.xs),
                badge,
              ],
            )
          : Row(
              children: [
                Expanded(child: hostGroup),
                const SizedBox(width: AppSpacing.sm),
                Flexible(child: badge),
              ],
            ),
    );
  }
}

/// Interactive preview viewport inside [ShowcaseWindowFrame] with aspect-ratio
/// locking, hover zoom, and an active corner launch indicator.
class WindowPreviewCanvas extends StatelessWidget {
  const WindowPreviewCanvas({
    super.key,
    required this.artwork,
    required this.hoverScale,
    this.aspectRatio = 16 / 9,
    required this.hovered,
    required this.active,
    required this.reduceMotion,
  });

  final Widget artwork;
  final double hoverScale;
  final double aspectRatio;
  final bool hovered;
  final bool active;
  final bool reduceMotion;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: AspectRatio(
        aspectRatio: aspectRatio,
        child: Stack(
          fit: StackFit.expand,
          children: [
            const ColoredBox(color: AppColors.darkSurface),
            AnimatedScale(
              scale: !reduceMotion && hovered ? hoverScale : 1.0,
              duration: reduceMotion ? Duration.zero : AppMotion.chipHover,
              curve: AppMotion.easeOutSnappy,
              child: artwork,
            ),
            PositionedDirectional(
              end: AppSpacing.smd,
              bottom: AppSpacing.smd,
              child: IgnorePointer(
                child: AnimatedOpacity(
                  opacity: active ? 1.0 : 0.0,
                  duration: reduceMotion ? Duration.zero : AppMotion.snap,
                  curve: AppMotion.easeOutSnappy,
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: AppColors.darkNight.withValues(alpha: 0.86),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.goldSoft.withValues(alpha: 0.45),
                      ),
                      boxShadow: AppElevation.floating(true),
                    ),
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.north_east_rounded,
                      size: 16,
                      color: AppColors.goldSoft,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
