import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';

/// Shared tonal secondary button matching [PrimaryButton]'s tactile press scale,
/// fine-pointer hover contrast, and accessible minimum tap target while
/// preserving Material [OutlinedButton] semantics and theme behavior.
class SecondaryButton extends StatefulWidget {
  const SecondaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.iconColor,
    this.iconSize = 18,
    this.minHeight = 48,
    this.padding = const EdgeInsets.symmetric(
      horizontal: 18,
      vertical: 12,
    ),
    this.borderRadius = AppRadius.control,
    this.tintBackgroundOnRest = true,
    this.accentBorder = false,
    this.accentForeground = false,
    this.accentForegroundOnHover = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final Color? iconColor;
  final double iconSize;
  final double minHeight;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final bool tintBackgroundOnRest;
  final bool accentBorder;
  final bool accentForeground;
  final bool accentForegroundOnHover;

  @override
  State<SecondaryButton> createState() => _SecondaryButtonState();
}

class _SecondaryButtonState extends State<SecondaryButton> {
  bool _hovered = false;
  bool _pressed = false;
  bool _focused = false;

  void _onFocus(bool focused) => setState(() => _focused = focused);

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onPressed != null;
    final reduce = AppMedia.reduceMotion(context);
    final accent = context.accentText;
    final highlight = widget.accentForegroundOnHover && (_hovered || _focused);

    final Color foreground;
    if (widget.accentForeground || highlight) {
      foreground = accent;
    } else {
      foreground = context.onSurface;
    }

    final Color background;
    if (_hovered) {
      background = widget.tintBackgroundOnRest
          ? context.tonalSurfaceHover
          : context.tonalSurface;
    } else {
      background = widget.tintBackgroundOnRest
          ? context.tonalSurface
          : Colors.transparent;
    }

    final Color borderColor;
    if (_focused) {
      borderColor = accent;
    } else if (_hovered) {
      borderColor = accent.withValues(alpha: 0.55);
    } else if (widget.accentBorder) {
      borderColor = accent.withValues(alpha: 0.42);
    } else {
      borderColor = widget.tintBackgroundOnRest
          ? context.glassBorderStrong
          : context.onSurface.withValues(alpha: 0.35);
    }

    final style = OutlinedButton.styleFrom(
      minimumSize: Size(0, widget.minHeight),
      padding: widget.padding,
      backgroundColor: background,
      foregroundColor: foreground,
      side: BorderSide(color: borderColor),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(widget.borderRadius),
      ),
      textStyle: const TextStyle(
        fontSize: AppTypography.body,
        fontWeight: FontWeight.w600,
      ),
      animationDuration: reduce || _focused ? Duration.zero : AppMotion.micro,
    );

    final resolvedIconColor = widget.iconColor ??
        (widget.accentForeground || highlight
            ? accent
            : (_hovered ? context.onSurface : context.mutedText));

    final button = widget.icon != null
        ? OutlinedButton.icon(
            onPressed: widget.onPressed,
            onFocusChange: _onFocus,
            icon: AnimatedSlide(
              duration: reduce || _focused ? Duration.zero : AppMotion.xs,
              curve: AppMotion.easeOutSnappy,
              offset: highlight && _hovered && !reduce
                  ? const Offset(0, -0.12)
                  : Offset.zero,
              child: Icon(
                widget.icon,
                size: widget.iconSize,
                color: resolvedIconColor,
              ),
            ),
            label: Text(widget.label),
            style: style,
          )
        : OutlinedButton(
            onFocusChange: _onFocus,
            onPressed: widget.onPressed,
            style: style,
            child: Text(widget.label),
          );

    return MouseRegion(
      onEnter: (e) {
        if (enabled && e.kind == PointerDeviceKind.mouse) {
          setState(() => _hovered = true);
        }
      },
      onExit: (_) {
        if (_hovered) setState(() => _hovered = false);
      },
      child: Listener(
        behavior: HitTestBehavior.translucent,
        onPointerDown: (e) {
          if (enabled &&
              (e.kind == PointerDeviceKind.mouse ||
                  e.kind == PointerDeviceKind.touch)) {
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
          scale: !reduce && _pressed ? 0.97 : 1.0,
          duration: reduce
              ? Duration.zero
              : (_pressed ? AppMotion.micro : AppMotion.xs),
          curve: AppMotion.easeOutSnappy,
          child: button,
        ),
      ),
    );
  }
}
