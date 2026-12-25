import 'package:flutter/material.dart';
import 'package:profile/core/theme/tokens.dart';

/// Displays a dialog with composite-only scale + fade motion (`AppMotion.snap`,
/// `AppMotion.easeOutSnappy`) and an opacity-only fallback when the user prefers
/// reduced motion (`AppMedia.reduceMotion`).
Future<T?> showPortfolioDialog<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  String? barrierLabel,
  bool barrierDismissible = true,
  Color? barrierColor,
}) {
  final reduce = AppMedia.reduceMotion(context);
  return showGeneralDialog<T>(
    context: context,
    barrierDismissible: barrierDismissible,
    barrierLabel: barrierLabel ??
        MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: barrierColor ?? Colors.black.withValues(alpha: 0.55),
    transitionDuration: reduce ? AppMotion.reducedFade : AppMotion.snap,
    pageBuilder: (dialogContext, _, __) => builder(dialogContext),
    transitionBuilder: (dialogContext, animation, _, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: AppMotion.easeOutSnappy,
        reverseCurve: AppMotion.easeOutSnappy,
      );
      if (reduce || AppMedia.reduceMotion(dialogContext)) {
        return FadeTransition(opacity: curved, child: child);
      }
      return FadeTransition(
        opacity: curved,
        child: ScaleTransition(
          scale: Tween<double>(begin: 0.96, end: 1.0).animate(curved),
          child: child,
        ),
      );
    },
  );
}
