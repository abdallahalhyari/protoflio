import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/widgets/conditional_blur.dart';

/// Glass floating toast pill content rendered by [AppToast.showGlass].
class GlassToastContent extends StatelessWidget {
  const GlassToastContent({
    super.key,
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
            borderRadius: BorderRadius.circular(AppRadius.control),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.smd,
              ),
              decoration: BoxDecoration(
                color: context.glassSurface,
                borderRadius: BorderRadius.circular(AppRadius.control),
                border: Border.all(
                  color: accent.withValues(alpha: 0.55),
                ),
                boxShadow: AppElevation.floating(isDark),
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

/// Compact actionable prompt pill rendered by [AppToast.showCornerAction].
class CornerActionToast extends StatelessWidget {
  const CornerActionToast({
    super.key,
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
        borderRadius: BorderRadius.circular(AppRadius.control),
        child: Container(
          padding: const EdgeInsetsDirectional.only(start: 14, end: 6),
          decoration: BoxDecoration(
            color: context.glassSurface,
            borderRadius: BorderRadius.circular(AppRadius.control),
            border: Border.all(color: accent.withValues(alpha: 0.45)),
            boxShadow: AppElevation.floating(context.isDarkMode),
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
                    borderRadius: BorderRadius.circular(AppRadius.sm),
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

/// Standard inverse-surface toast body rendered by [AppToast.show].
class BasicToastContent extends StatelessWidget {
  const BasicToastContent({
    super.key,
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
                        Icon(
                          icon,
                          size: AppTypography.lead,
                          color: accent ?? onInverse,
                        ),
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
