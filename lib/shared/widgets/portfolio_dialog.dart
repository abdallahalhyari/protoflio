import 'package:flutter/material.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/l10n/app_localizations.dart';

/// Accessible 44×44 modal/sheet dismiss button matching the circular tonal
/// chrome used across dialogs and sheets.
class PortfolioCloseButton extends StatelessWidget {
  const PortfolioCloseButton({
    super.key,
    this.tonalFill = true,
    this.useMaybePop = false,
  });

  final bool tonalFill;
  final bool useMaybePop;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: AppLocalizations.of(context)!.closeTooltip,
      constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
      style: tonalFill
          ? IconButton.styleFrom(
              backgroundColor: context.tonalSurface,
              shape: const CircleBorder(),
              side: BorderSide(color: context.glassBorder),
            )
          : null,
      onPressed: () {
        SoundService.instance.playClick();
        final navigator = Navigator.of(context);
        if (useMaybePop) {
          navigator.maybePop();
        } else {
          navigator.pop();
        }
      },
      icon: Icon(
        Icons.close_rounded,
        size: 18,
        color: context.onSurface,
      ),
    );
  }
}

/// Displays a dialog with composite-only scale + fade motion (`AppMotion.snap`
/// enter / `AppMotion.xs` faster exit, `AppMotion.easeOutSnappy`) and an
/// opacity-only fallback when the user prefers reduced motion
/// (`AppMedia.reduceMotion`).
Future<T?> showPortfolioDialog<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  String? barrierLabel,
  bool barrierDismissible = true,
  Color? barrierColor,
}) {
  final reduce = AppMedia.reduceMotion(context);
  final themes = InheritedTheme.capture(
    from: context,
    to: Navigator.of(context, rootNavigator: true).context,
  );
  return Navigator.of(context, rootNavigator: true).push<T>(
    _PortfolioDialogRoute<T>(
      pageBuilder: (dialogContext, _, __) => themes.wrap(
        Builder(builder: builder),
      ),
      barrierDismissible: barrierDismissible,
      barrierLabel: barrierLabel ??
          MaterialLocalizations.of(context).modalBarrierDismissLabel,
      barrierColor: barrierColor ?? Colors.black.withValues(alpha: 0.55),
      transitionDuration: reduce ? AppMotion.reducedFade : AppMotion.snap,
      exitDuration: reduce ? AppMotion.reducedFade : AppMotion.xs,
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
    ),
  );
}

class _PortfolioDialogRoute<T> extends RawDialogRoute<T> {
  _PortfolioDialogRoute({
    required super.pageBuilder,
    required super.barrierDismissible,
    required super.barrierLabel,
    required super.barrierColor,
    required super.transitionDuration,
    required this.exitDuration,
    required super.transitionBuilder,
  });

  final Duration exitDuration;

  @override
  Duration get reverseTransitionDuration => exitDuration;
}
