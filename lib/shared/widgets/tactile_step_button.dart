import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/widgets/directional_icon.dart';

/// Shared 44x44 bordered step button with hover tint, focus ring, press scale,
/// and subtle directional arrow nudge used by dossier and topic rail controls.
class TactileStepButton extends StatefulWidget {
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
  State<TactileStepButton> createState() => _TactileStepButtonState();
}

class _TactileStepButtonState extends State<TactileStepButton> {
  bool _hovered = false;
  bool _focused = false;
  bool _pressed = false;
  bool _sawPointerDown = false;

  void _handleTap() {
    final keyboard = !_sawPointerDown;
    _sawPointerDown = false;
    if (widget.onStepPressed != null) {
      widget.onStepPressed!(keyboard);
    } else {
      widget.onPressed?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final reduce = AppMedia.reduceMotion(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final isForward = widget.icon == Icons.arrow_forward_rounded;
    final nudge = (isForward ? 0.14 : -0.14) * (isRtl ? -1 : 1);

    final iconWidget = DirIcon(
      widget.icon,
      size: widget.iconSize,
      color: _hovered ? context.accentText : context.onSurface,
    );

    return Tooltip(
      message: widget.tooltip,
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
        child: AnimatedScale(
          scale: !reduce && _pressed ? 0.96 : 1.0,
          duration: reduce
              ? Duration.zero
              : (_pressed ? AppMotion.micro : AppMotion.xs),
          curve: AppMotion.easeOutSnappy,
          child: Material(
            color: _hovered ? context.tonalSurfaceHover : context.tonalSurface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.control),
              side: BorderSide(
                color: _focused
                    ? scheme.primary
                    : (_hovered
                        ? context.accentText.withValues(alpha: 0.45)
                        : context.glassBorderStrong),
                width: _focused ? 1.5 : 1.0,
              ),
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: _handleTap,
              onFocusChange: (f) => setState(() => _focused = f),
              onTapDown: (_) {
                _sawPointerDown = true;
                setState(() => _pressed = true);
              },
              onTapUp: (_) => setState(() => _pressed = false),
              onTapCancel: () {
                _sawPointerDown = false;
                setState(() => _pressed = false);
              },
              hoverColor: Colors.transparent,
              child: SizedBox(
                width: 44,
                height: 44,
                child: Center(
                  child: widget.nudgeDirection
                      ? AnimatedSlide(
                          offset: _hovered && !reduce
                              ? Offset(nudge, 0)
                              : Offset.zero,
                          duration:
                              reduce ? Duration.zero : AppMotion.chipHover,
                          curve: AppMotion.easeOutSnappy,
                          child: iconWidget,
                        )
                      : iconWidget,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
