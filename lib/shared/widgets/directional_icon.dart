import 'package:flutter/material.dart';

/// Mirrors a directional icon (e.g. `arrow_forward_rounded`,
/// `chevron_right_rounded`) horizontally when the ambient text direction
/// is RTL. Use for **navigational** arrows — prev/next carets, "go to"
/// carets, page-turn glyphs. **Don't** wrap semantic arrows like the
/// "open external link" out-arrow, which should point in a fixed
/// direction regardless of locale.
class DirIcon extends StatelessWidget {
  const DirIcon(this.icon, {super.key, this.size, this.color});

  final IconData icon;
  final double? size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    if (!rtl) return Icon(icon, size: size, color: color);
    // Flutter's Icon automatically mirrors glyphs whose IconData sets
    // matchTextDirection: true (e.g. arrow_forward_rounded, chevron_right_rounded).
    // Pin textDirection: TextDirection.ltr on the inner Icon so DirIcon's
    // single horizontal mirror never double-flips them back to LTR.
    return Transform(
      alignment: Alignment.center,
      transform: Matrix4.identity()..scaleByDouble(-1.0, 1.0, 1.0, 1.0),
      child: Icon(
        icon,
        size: size,
        color: color,
        textDirection: TextDirection.ltr,
      ),
    );
  }
}
