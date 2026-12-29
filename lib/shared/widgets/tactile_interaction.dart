import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:profile/core/theme/tokens.dart';

/// Shared pointer-press compression, mouse-only hover tracking, focus state,
/// and optional pointer-vs-keyboard activation detection for custom-styled
/// clickable surfaces ([InkWell] inside transparent [Material]).
class TactileInkWell extends StatefulWidget {
  const TactileInkWell({
    super.key,
    this.onTap,
    this.onStepTap,
    this.focusNode,
    this.borderRadius,
    this.customBorder,
    this.pressedScale = 0.97,
    this.hoveredScale = 1.0,
    this.splashColor,
    this.highlightColor,
    required this.builder,
  }) : assert(onTap != null || onStepTap != null);

  final VoidCallback? onTap;

  /// Alternative tap callback receiving `true` when activated from keyboard
  /// focus rather than pointer press.
  final ValueChanged<bool>? onStepTap;
  final FocusNode? focusNode;
  final BorderRadius? borderRadius;
  final ShapeBorder? customBorder;
  final double pressedScale;
  final double hoveredScale;
  final Color? splashColor;
  final Color? highlightColor;
  final Widget Function(BuildContext context, bool hovered, bool focused)
      builder;

  @override
  State<TactileInkWell> createState() => _TactileInkWellState();
}

class _TactileInkWellState extends State<TactileInkWell> {
  bool _hovered = false;
  bool _focused = false;
  bool _pressed = false;
  bool _sawPointerDown = false;

  void _handleTap() {
    final keyboard = !_sawPointerDown;
    _sawPointerDown = false;
    if (widget.onStepTap != null) {
      widget.onStepTap!(keyboard);
    } else {
      widget.onTap?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    final reduce = AppMedia.reduceMotion(context);
    final active = _hovered || _focused;
    final targetScale = reduce
        ? 1.0
        : (_pressed
            ? widget.pressedScale
            : (active ? widget.hoveredScale : 1.0));

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (e) {
        if (e.kind == PointerDeviceKind.mouse && !_hovered) {
          setState(() => _hovered = true);
        }
      },
      onExit: (_) {
        if (_hovered) setState(() => _hovered = false);
      },
      child: AnimatedScale(
        scale: targetScale,
        duration: reduce
            ? Duration.zero
            : (_pressed
                ? AppMotion.micro
                : (widget.hoveredScale != 1.0 ? AppMotion.snap : AppMotion.xs)),
        curve: AppMotion.easeOutSnappy,
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            focusNode: widget.focusNode,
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
            borderRadius:
                widget.customBorder == null ? widget.borderRadius : null,
            customBorder: widget.customBorder,
            hoverColor: Colors.transparent,
            splashColor: widget.splashColor,
            highlightColor: widget.highlightColor,
            child: widget.builder(context, _hovered, _focused),
          ),
        ),
      ),
    );
  }
}

/// Wraps a pressable control with pointer-only tactile scale compression
/// (`scale(0.97)`, `AppMotion.micro` press / `AppMotion.xs` release,
/// `AppMotion.easeOutSnappy`) and optional mouse-only hover tracking without
/// adding nested accessibility controls or competing in the gesture arena.
class TactilePressWrapper extends StatefulWidget {
  const TactilePressWrapper({
    super.key,
    required this.child,
    this.enabled = true,
    this.pressedScale = 0.97,
    this.releaseDuration,
    this.cursor,
    this.onHoverChanged,
  });

  final Widget child;
  final bool enabled;
  final double pressedScale;
  final Duration? releaseDuration;
  final MouseCursor? cursor;
  final ValueChanged<bool>? onHoverChanged;

  @override
  State<TactilePressWrapper> createState() => _TactilePressWrapperState();
}

class _TactilePressWrapperState extends State<TactilePressWrapper> {
  bool _pressed = false;
  bool _hovered = false;

  void _setPressed(bool value) {
    if (_pressed == value || !mounted) return;
    setState(() => _pressed = value);
  }

  @override
  void didUpdateWidget(covariant TactilePressWrapper oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!widget.enabled && (_pressed || _hovered)) {
      _pressed = false;
      if (_hovered) {
        _hovered = false;
        widget.onHoverChanged?.call(false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = AppMedia.reduceMotion(context);
    final scaled = widget.enabled && _pressed && !reduceMotion;
    final release = widget.releaseDuration ?? AppMotion.xs;

    return MouseRegion(
      cursor: widget.enabled && widget.cursor != null
          ? widget.cursor!
          : MouseCursor.defer,
      onEnter: (event) {
        if (!widget.enabled || event.kind != PointerDeviceKind.mouse) return;
        if (!_hovered) {
          _hovered = true;
          widget.onHoverChanged?.call(true);
        }
      },
      onExit: (_) {
        if (_hovered) {
          _hovered = false;
          widget.onHoverChanged?.call(false);
        }
      },
      child: Listener(
        behavior: HitTestBehavior.translucent,
        onPointerDown: (event) {
          if (!widget.enabled) return;
          if (event.kind == PointerDeviceKind.mouse ||
              event.kind == PointerDeviceKind.touch) {
            _setPressed(true);
          }
        },
        onPointerUp: (_) => _setPressed(false),
        onPointerCancel: (_) => _setPressed(false),
        child: AnimatedScale(
          scale: scaled ? widget.pressedScale : 1.0,
          duration: reduceMotion
              ? Duration.zero
              : (_pressed ? AppMotion.micro : release),
          curve: AppMotion.easeOutSnappy,
          child: widget.child,
        ),
      ),
    );
  }
}

/// Animated directional icon wrapper for external links or downloads on mouse
/// hover. Disabled under [AppMedia.reduceMotion].
class HoverNudgeIcon extends StatefulWidget {
  const HoverNudgeIcon({
    super.key,
    required this.builder,
    this.hoverOffset = const Offset(0.12, -0.08),
    this.pressedScale = 0.97,
  });

  final Widget Function(BuildContext context, Widget Function(Widget icon) wrap)
      builder;
  final Offset hoverOffset;
  final double pressedScale;

  @override
  State<HoverNudgeIcon> createState() => _HoverNudgeIconState();
}

class _HoverNudgeIconState extends State<HoverNudgeIcon> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = AppMedia.reduceMotion(context);
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final effectiveOffset = Offset(
      widget.hoverOffset.dx * (rtl ? -1 : 1),
      widget.hoverOffset.dy,
    );

    return TactilePressWrapper(
      pressedScale: widget.pressedScale,
      onHoverChanged: (value) {
        if (mounted) setState(() => _hovered = value);
      },
      child: widget.builder(context, (icon) {
        return AnimatedSlide(
          offset: _hovered && !reduceMotion ? effectiveOffset : Offset.zero,
          duration: reduceMotion
              ? Duration.zero
              : (_hovered ? AppMotion.chipHover : AppMotion.micro),
          curve: AppMotion.easeOutSnappy,
          child: icon,
        );
      }),
    );
  }
}
