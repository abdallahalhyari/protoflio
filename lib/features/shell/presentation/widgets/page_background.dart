import 'package:flutter/material.dart';

/// Shared opaque canvas behind the desktop pager and mobile feed.
class PageBackground extends StatelessWidget {
  const PageBackground({super.key, required this.child, this.overlay});

  final Widget child;
  final Color? overlay;

  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context).scaffoldBackgroundColor;
    final fill = overlay == null ? base : Color.alphaBlend(overlay!, base);

    return ColoredBox(color: fill, child: child);
  }
}
