import 'package:flutter/material.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/widgets/app_toast_content.dart';

/// Semantic role for an [AppToast]. `neutral` keeps the theme's inverse
/// surface look (no accent bar); the rest paint a 4px status-color rail
/// down the leading edge.
enum ToastStatus { ok, critical, warn, info, neutral }

/// Themed snack-bar wrapper. Wraps `ScaffoldMessenger.showSnackBar` with a
/// status accent bar + default icon + semantic prefix so 20+ callsites
/// stop hand-rolling `SnackBar(content: Text(...))`.
///
/// Non-neutral variants prepend the status role to the semantic label
/// (`"Error: send failed"`) so screen readers hear the severity.
class AppToast {
  AppToast._();

  // Floating SnackBars already account for the system safe area. Leave the
  // folio/pager clear and pass pointer events through the margin.
  static EdgeInsets _margin(BuildContext context, [double? width]) {
    final screen = MediaQuery.sizeOf(context);
    final horizontal = width == null
        ? AppSpacing.md
        : ((screen.width - width) / 2).clamp(0.0, screen.width / 2);
    final bottom = AppBreakpoints.isDesktop(context)
        ? 76.0
        : 84.0 +
            (MediaQuery.textScalerOf(context).scale(28) - 28).clamp(0.0, 60.0);
    return EdgeInsets.fromLTRB(horizontal, 0, horizontal, bottom);
  }

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> show(
    BuildContext context, {
    required String message,
    ToastStatus status = ToastStatus.neutral,
    IconData? icon,
    Duration duration = AppMotion.toast,
    SnackBarAction? action,
    // Fixed width for a compact floating card instead of a full-width bar;
    // null keeps the default edge-to-edge floating snack.
    double? width,
  }) {
    final effectiveIcon = icon ?? _defaultIcon(status);
    final accent = _accent(status);
    final theme = Theme.of(context);
    final onInverse = theme.colorScheme.onInverseSurface;

    return _showSnack(
      context,
      SnackBar(
        behavior: SnackBarBehavior.floating,
        hitTestBehavior: HitTestBehavior.deferToChild,
        margin: _margin(context, width),
        duration: duration,
        backgroundColor: theme.colorScheme.inverseSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        padding: EdgeInsets.zero,
        content: BasicToastContent(
          message: message,
          semanticsLabel: _semanticsLabel(status, message),
          icon: effectiveIcon,
          accent: accent,
          onInverse: onInverse,
        ),
        action: action,
      ),
    );
  }

  /// Floating pill toast — transparent snack chrome + glass container
  /// with a status-tinted border and icon. Signature visual used by
  /// email-copy / share-link flows across contact / intro / nav / case
  /// study. Matches the hand-rolled design that lived in ~4 places.
  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showGlass(
    BuildContext context, {
    required String message,
    ToastStatus status = ToastStatus.ok,
    IconData? icon,
    Duration duration = AppMotion.toast,
  }) {
    final effectiveIcon = icon ?? _defaultIcon(status);
    final accent = _accent(status) ?? Theme.of(context).colorScheme.primary;

    return _showSnack(
      context,
      SnackBar(
        behavior: SnackBarBehavior.floating,
        hitTestBehavior: HitTestBehavior.deferToChild,
        backgroundColor: Colors.transparent,
        elevation: 0,
        duration: duration,
        margin: _margin(context),
        content: GlassToastContent(
          message: message,
          semanticsLabel: _semanticsLabel(status, message),
          icon: effectiveIcon,
          accent: accent,
        ),
      ),
    );
  }

  /// A small, actionable toast that stays clear of persistent navigation.
  ///
  /// Used for optional return-to-progress prompts: it sits above the bottom
  /// chrome instead of spanning the page and competing with the folio bar.
  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason>
      showCornerAction(
    BuildContext context, {
    required String message,
    required String actionLabel,
    required VoidCallback onAction,
    IconData icon = Icons.history_rounded,
    Duration duration = const Duration(seconds: 5),
  }) {
    return _showSnack(
      context,
      SnackBar(
        behavior: SnackBarBehavior.floating,
        hitTestBehavior: HitTestBehavior.deferToChild,
        backgroundColor: Colors.transparent,
        elevation: 0,
        padding: EdgeInsets.zero,
        margin: _margin(context),
        duration: duration,
        content: Align(
          alignment: AlignmentDirectional.centerEnd,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 380),
            child: CornerActionToast(
              message: message,
              actionLabel: actionLabel,
              icon: icon,
              onAction: onAction,
            ),
          ),
        ),
      ),
    );
  }

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> _showSnack(
    BuildContext context,
    SnackBar snackBar,
  ) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    return messenger.showSnackBar(snackBar);
  }

  static IconData? _defaultIcon(ToastStatus status) => switch (status) {
        ToastStatus.ok => Icons.check_circle_rounded,
        ToastStatus.critical => Icons.error_rounded,
        ToastStatus.warn => Icons.warning_rounded,
        ToastStatus.info => Icons.info_rounded,
        ToastStatus.neutral => null,
      };

  static Color? _accent(ToastStatus status) => switch (status) {
        ToastStatus.ok => AppColors.statusOk,
        ToastStatus.critical => AppColors.statusCritical,
        ToastStatus.warn => AppColors.statusWarn,
        ToastStatus.info => AppColors.statusInfo,
        ToastStatus.neutral => null,
      };

  static String _semanticsLabel(ToastStatus status, String message) {
    final prefix = switch (status) {
      ToastStatus.ok => 'Success',
      ToastStatus.critical => 'Error',
      ToastStatus.warn => 'Warning',
      ToastStatus.info => 'Info',
      ToastStatus.neutral => null,
    };
    return prefix == null ? message : '$prefix: $message';
  }
}
