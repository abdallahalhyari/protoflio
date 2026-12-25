import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/widgets/conditional_blur.dart';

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

    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    return messenger.showSnackBar(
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
        content: _ToastContent(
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

    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    return messenger.showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        hitTestBehavior: HitTestBehavior.deferToChild,
        backgroundColor: Colors.transparent,
        elevation: 0,
        duration: duration,
        margin: _margin(context),
        content: _GlassToastContent(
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
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();

    return messenger.showSnackBar(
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
            child: _CornerActionToast(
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

class _GlassToastContent extends StatelessWidget {
  const _GlassToastContent({
    required this.message,
    required this.semanticsLabel,
    required this.icon,
    required this.accent,
  });

  final String message;
  final String semanticsLabel;
  final IconData? icon;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    return Semantics(
      label: semanticsLabel,
      liveRegion: true,
      child: ExcludeSemantics(
        child: Center(
          child: ConditionalBlur(
            borderRadius: BorderRadius.circular(AppRadius.pill),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.smd,
              ),
              decoration: BoxDecoration(
                color: context.glassSurface,
                borderRadius: BorderRadius.circular(AppRadius.pill),
                border: Border.all(
                  color: accent.withValues(alpha: 0.65),
                  width: 1.2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: isDark ? 0.45 : 0.12),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) ...[
                    Icon(icon, color: accent, size: AppTypography.lead),
                    const SizedBox(width: AppSpacing.smd),
                  ],
                  Flexible(
                    child: Text(
                      message,
                      style: TextStyle(
                        color: context.onSurface,
                        fontSize: AppTypography.body,
                        fontWeight: FontWeight.w600,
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

class _CornerActionToast extends StatelessWidget {
  const _CornerActionToast({
    required this.message,
    required this.actionLabel,
    required this.icon,
    required this.onAction,
  });

  final String message;
  final String actionLabel;
  final IconData icon;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    return Semantics(
      container: true,
      liveRegion: true,
      child: ConditionalBlur(
        borderRadius: BorderRadius.circular(AppRadius.pill),
        child: Container(
          padding: const EdgeInsetsDirectional.only(start: 12, end: 6),
          decoration: BoxDecoration(
            color: context.glassSurface,
            borderRadius: BorderRadius.circular(AppRadius.pill),
            border: Border.all(color: accent.withValues(alpha: 0.55)),
            boxShadow: [
              BoxShadow(
                color: Colors.black
                    .withValues(alpha: context.isDarkMode ? 0.34 : 0.12),
                blurRadius: 18,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 16, color: accent),
              const SizedBox(width: AppSpacing.sm),
              Flexible(
                child: Text(
                  message,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: context.onSurface,
                    fontSize: AppTypography.label + 1,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              TextButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).hideCurrentSnackBar();
                  onAction();
                },
                style: TextButton.styleFrom(
                  foregroundColor: accent,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.smd,
                    vertical: AppSpacing.sm,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                  ),
                ),
                child: Text(
                  actionLabel,
                  style: const TextStyle(
                    fontSize: AppTypography.label,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ToastContent extends StatelessWidget {
  const _ToastContent({
    required this.message,
    required this.semanticsLabel,
    required this.icon,
    required this.accent,
    required this.onInverse,
  });

  final String message;
  final String semanticsLabel;
  final IconData? icon;
  final Color? accent;
  final Color onInverse;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticsLabel,
      liveRegion: true,
      child: ExcludeSemantics(
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (accent != null) Container(width: 4, color: accent),
              // Flexible: unconstrained, a long message never wrapped and
              // ran underneath the snack's action button on phones.
              Flexible(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.smd,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (icon != null) ...[
                        Icon(icon,
                            size: AppTypography.lead,
                            color: accent ?? onInverse),
                        const SizedBox(width: AppSpacing.sm),
                      ],
                      Flexible(
                        child: Text(
                          message,
                          style: TextStyle(
                            color: onInverse,
                            fontSize: AppTypography.body,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
