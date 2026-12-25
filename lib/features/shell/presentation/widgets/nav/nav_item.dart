import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';

class NavItem extends StatefulWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;

  /// Tighter padding and a smaller label, for windows under desktop width
  /// where the full-length section names otherwise overflow the header.
  final bool dense;

  const NavItem({
    super.key,
    required this.label,
    required this.active,
    required this.onTap,
    this.dense = false,
  });

  @override
  State<NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<NavItem> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final reduceMotion = AppMedia.reduceMotion(context);

    final isDark = context.isDarkMode;
    final activeBg = scheme.primary.withValues(alpha: isDark ? 0.15 : 0.11);
    final activeBorder = scheme.primary.withValues(alpha: isDark ? 0.34 : 0.26);

    return MergeSemantics(
      child: Semantics(
        selected: widget.active,
        child: Listener(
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
            scale: _pressed && !reduceMotion ? 0.96 : 1.0,
            duration: reduceMotion
                ? Duration.zero
                : (_pressed ? AppMotion.micro : AppMotion.xs),
            curve: AppMotion.easeOutSnappy,
            child: TextButton(
              onPressed: widget.onTap,
              style: TextButton.styleFrom(
                animationDuration:
                    reduceMotion ? Duration.zero : AppMotion.snap,
                minimumSize: const Size(44, 44),
                foregroundColor:
                    widget.active ? context.accentText : context.onSurface,
                backgroundColor: widget.active ? activeBg : Colors.transparent,
                visualDensity: VisualDensity.standard,
                padding: EdgeInsets.symmetric(
                    horizontal:
                        widget.dense ? AppSpacing.sm + 2 : AppSpacing.md),
                shape: const StadiumBorder(),
                textStyle: TextStyle(
                  fontSize: widget.dense
                      ? AppTypography.body
                      : AppTypography.body + 1,
                  fontWeight: widget.active ? FontWeight.w700 : FontWeight.w500,
                ),
              ).copyWith(
                side: WidgetStateProperty.resolveWith((states) {
                  if (states.contains(WidgetState.focused)) {
                    return BorderSide(color: scheme.primary, width: 2);
                  }
                  if (widget.active) {
                    return BorderSide(color: activeBorder);
                  }
                  return BorderSide.none;
                }),
              ),
              child: Text(widget.label),
            ),
          ),
        ),
      ),
    );
  }
}
