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
                visualDensity: VisualDensity.standard,
                padding: EdgeInsets.symmetric(
                    horizontal:
                        widget.dense ? AppSpacing.sm + 2 : AppSpacing.md),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.smd)),
                textStyle: TextStyle(
                  fontSize: widget.dense
                      ? AppTypography.body
                      : AppTypography.body + 1,
                  fontWeight: FontWeight.w500,
                ),
              ).copyWith(
                side: WidgetStateProperty.resolveWith((states) {
                  if (states.contains(WidgetState.focused)) {
                    return BorderSide(color: scheme.primary, width: 2);
                  }
                  return BorderSide.none;
                }),
              ),
              child: Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                    child: Text(widget.label),
                  ),
                  PositionedDirectional(
                    start: 0,
                    end: 0,
                    bottom: 0,
                    child: AnimatedScale(
                      scale: widget.active ? 1 : 0,
                      curve: AppMotion.easeOutSnappy,
                      duration:
                          reduceMotion ? Duration.zero : AppMotion.chipHover,
                      child: ColoredBox(
                        color: context.accentText,
                        child: const SizedBox(height: 2),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
