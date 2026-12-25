import 'package:flutter/material.dart';
import 'package:profile/core/theme/tokens.dart';

class PrimaryButtonGradientShell extends StatelessWidget {
  const PrimaryButtonGradientShell({
    super.key,
    required this.base,
    required this.scheme,
    required this.hover,
    required this.enabled,
    required this.isFocused,
    required this.isPill,
    required this.reduceMotion,
    required this.child,
  });

  final Color base;
  final ColorScheme scheme;
  final bool hover;
  final bool enabled;
  final bool isFocused;
  final bool isPill;
  final bool reduceMotion;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fill = !enabled
        ? base.withValues(alpha: AppAlpha.border)
        : hover
            ? Color.lerp(base, Colors.black, 0.12)!
            : base;
    final topColor =
        !enabled ? fill : Color.lerp(fill, Colors.white, isDark ? 0.18 : 0.08)!;
    final bottomColor =
        !enabled ? fill : Color.lerp(fill, Colors.black, isDark ? 0.06 : 0.08)!;

    return AnimatedContainer(
      duration: reduceMotion || isFocused ? Duration.zero : AppMotion.xs,
      curve: AppMotion.easeOutSnappy,
      decoration: BoxDecoration(
        color: fill,
        gradient: enabled
            ? LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [topColor, bottomColor],
              )
            : null,
        borderRadius:
            BorderRadius.circular(isPill ? AppRadius.pill : AppRadius.smd),
        border: Border.all(
          color: isFocused
              ? scheme.onSurface
              : (enabled && isDark
                  ? Colors.white.withValues(alpha: 0.24)
                  : fill),
          width: isFocused ? 2 : 1,
        ),
        boxShadow: enabled
            ? [
                BoxShadow(
                  color: (isDark ? base : AppColors.ink950)
                      .withValues(alpha: hover ? 0.26 : 0.16),
                  blurRadius: hover ? 20 : 14,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: child,
    );
  }
}
