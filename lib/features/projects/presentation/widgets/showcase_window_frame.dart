import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/utils/bidi.dart';

/// Shared vertically centered preview header row (`minHeight: 50`) so paired
/// Work showcase cards keep identical vertical header midlines.
class ShowcaseSubheaderRow extends StatelessWidget {
  const ShowcaseSubheaderRow({
    super.key,
    required this.inset,
    required this.title,
    required this.trailing,
  });

  final double inset;
  final String title;
  final Widget trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: inset, vertical: AppSpacing.sm),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 50),
        child: Align(
          alignment: AlignmentDirectional.centerStart,
          child: SizedBox(
            width: double.infinity,
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.xs,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: context.onSurface,
                    fontSize: AppTypography.body,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                trailing,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Interactive `1280 / 498` showcase window frame with macOS traffic-light dots,
/// host caption, status/role badge, hover zoom, focus border, and corner affordance.
class ShowcaseWindowFrame extends StatefulWidget {
  const ShowcaseWindowFrame({
    super.key,
    required this.inset,
    required this.semanticsLabel,
    required this.hostLabel,
    required this.badgeLabel,
    required this.badgeTone,
    required this.onTap,
    required this.artwork,
    this.hoverScale = 1.02,
    this.stackLargeMobileChrome = false,
  });

  final double inset;
  final String semanticsLabel;
  final String hostLabel;
  final String badgeLabel;
  final Color badgeTone;
  final VoidCallback onTap;
  final Widget artwork;
  final double hoverScale;
  final bool stackLargeMobileChrome;

  @override
  State<ShowcaseWindowFrame> createState() => _ShowcaseWindowFrameState();
}

class _ShowcaseWindowFrameState extends State<ShowcaseWindowFrame> {
  bool _hovered = false;
  bool _focused = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final reduce = AppMedia.reduceMotion(context);
    final isDark = context.isDarkMode;
    final active = _hovered || _focused;

    final hostGroup = Row(
      mainAxisSize:
          widget.stackLargeMobileChrome ? MainAxisSize.max : MainAxisSize.min,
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
            ltrAlways(context, widget.hostLabel),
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
        color: widget.badgeTone.withValues(alpha: isDark ? 0.14 : 0.10),
        borderRadius: BorderRadius.circular(AppRadius.xs),
        border: Border.all(
          color: widget.badgeTone.withValues(alpha: 0.35),
        ),
      ),
      child: Text(
        widget.badgeLabel,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontFamily: AppTypography.monoFont,
          fontSize: AppTypography.label,
          fontWeight: FontWeight.w700,
          color: widget.badgeTone,
        ),
      ),
    );

    return Padding(
      padding: EdgeInsets.fromLTRB(
        widget.inset,
        AppSpacing.xs,
        widget.inset,
        widget.inset,
      ),
      child: Semantics(
        button: true,
        label: widget.semanticsLabel,
        excludeSemantics: true,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (e) {
            if (e.kind == PointerDeviceKind.mouse) {
              setState(() => _hovered = true);
            }
          },
          onExit: (_) {
            if (_hovered) setState(() => _hovered = false);
          },
          child: Listener(
            behavior: HitTestBehavior.translucent,
            onPointerDown: (e) {
              if (e.kind == PointerDeviceKind.mouse ||
                  e.kind == PointerDeviceKind.touch) {
                setState(() => _pressed = true);
              }
            },
            onPointerUp: (_) {
              if (_pressed) setState(() => _pressed = false);
            },
            onPointerCancel: (_) {
              if (_pressed) setState(() => _pressed = false);
            },
            child: AnimatedScale(
              scale: !reduce && _pressed ? 0.99 : 1.0,
              duration: reduce
                  ? Duration.zero
                  : (_pressed ? AppMotion.micro : AppMotion.xs),
              curve: AppMotion.easeOutSnappy,
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: widget.onTap,
                  onFocusChange: (f) => setState(() => _focused = f),
                  borderRadius: BorderRadius.circular(AppRadius.control),
                  child: AnimatedContainer(
                    duration: reduce ? Duration.zero : AppMotion.snap,
                    curve: AppMotion.easeOutSnappy,
                    decoration: BoxDecoration(
                      color: AppColors.darkNight,
                      borderRadius: BorderRadius.circular(AppRadius.control),
                    ),
                    foregroundDecoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppRadius.control),
                      border: Border.all(
                        color: active
                            ? context.accentText
                                .withValues(alpha: isDark ? 0.52 : 0.45)
                            : context.glassBorderStrong,
                        width: active ? 1.5 : 1.0,
                      ),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(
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
                          child: widget.stackLargeMobileChrome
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
                                    badge,
                                  ],
                                ),
                        ),
                        RepaintBoundary(
                          child: AspectRatio(
                            aspectRatio: 1280 / 498,
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                const ColoredBox(color: AppColors.darkNight),
                                AnimatedScale(
                                  scale: !reduce && _hovered
                                      ? widget.hoverScale
                                      : 1.0,
                                  duration: reduce
                                      ? Duration.zero
                                      : AppMotion.chipHover,
                                  curve: AppMotion.easeOutSnappy,
                                  child: widget.artwork,
                                ),
                                PositionedDirectional(
                                  end: AppSpacing.smd,
                                  bottom: AppSpacing.smd,
                                  child: IgnorePointer(
                                    child: AnimatedOpacity(
                                      opacity: active ? 1.0 : 0.0,
                                      duration: reduce
                                          ? Duration.zero
                                          : AppMotion.snap,
                                      curve: AppMotion.easeOutSnappy,
                                      child: Container(
                                        width: 36,
                                        height: 36,
                                        decoration: BoxDecoration(
                                          color: AppColors.darkNight
                                              .withValues(alpha: 0.86),
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: AppColors.goldSoft
                                                .withValues(alpha: 0.45),
                                          ),
                                          boxShadow:
                                              AppElevation.floating(true),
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
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
