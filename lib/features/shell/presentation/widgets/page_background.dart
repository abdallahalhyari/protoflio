import 'package:flutter/material.dart';

/// Use one continuous surface behind the desktop pager and mobile feed.
class PageBackground extends StatelessWidget {
  const PageBackground({super.key, required this.child, this.overlay});

  final Widget child;
  final Color? overlay;

  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context).scaffoldBackgroundColor;
    return RepaintBoundary(
      child: ColoredBox(
        color: overlay == null ? base : Color.alphaBlend(overlay!, base),
        child: child,
      ),
    );
  }
}
