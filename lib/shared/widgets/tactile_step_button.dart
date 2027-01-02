import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/widgets/directional_icon.dart';
import 'package:profile/shared/widgets/tactile_interaction.dart';

/// Shared 48x48 bordered step button with hover tint, focus ring, press scale,
/// and subtle directional arrow nudge used by dossier and topic rail controls.
class TactileStepButton extends StatelessWidget {
  const TactileStepButton({
    super.key,
    required this.tooltip,
    required this.icon,
    this.onPressed,
    this.onStepPressed,
    this.iconSize = 17,
    this.nudgeDirection = false,
  }) : assert(onPressed != null || onStepPressed != null);

  final String tooltip;
  final IconData icon;
  final VoidCallback? onPressed;

  /// Optional callback passing `true` when activated from keyboard focus rather
  /// than pointer tap (used when caller skips scroll animation on key steps).
  final ValueChanged<bool>? onStepPressed;
  final double iconSize;
  final bool nudgeDirection;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final reduce = AppMedia.reduceMotion(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final isForward = icon == Icons.arrow_forward_rounded;
    final nudge = (isForward ? 0.14 : -0.14) * (isRtl ? -1 : 1);

    return Tooltip(
      message: tooltip,
      child: TactileInkWell(
        onTap: onPressed,
        onStepTap: onStepPressed,
        pressedScale: 0.96,
        borderRadius: BorderRadius.circular(AppRadius.control),
        builder: (context, hovered, focused) {
          final iconWidget = DirIcon(
            icon,
            size: iconSize,
            color: hovered ? context.accentText : context.onSurface,
          );
          return Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: hovered ? context.tonalSurfaceHover : context.tonalSurface,
              borderRadius: BorderRadius.circular(AppRadius.control),
              border: Border.all(
                color: focused
                    ? scheme.primary
                    : (hovered
                        ? context.accentText.withValues(alpha: 0.45)
                        : context.glassBorderStrong),
                width: focused ? 1.5 : 1.0,
              ),
            ),
            child: Center(
              child: nudgeDirection
                  ? AnimatedSlide(
                      offset:
                          hovered && !reduce ? Offset(nudge, 0) : Offset.zero,
                      duration: reduce ? Duration.zero : AppMotion.chipHover,
                      curve: AppMotion.easeOutSnappy,
                      child: iconWidget,
                    )
                  : iconWidget,
            ),
          );
        },
      ),
    );
  }
}
