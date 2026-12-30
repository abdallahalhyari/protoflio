import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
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
    final isDark = context.isDarkMode;
    final fill = !enabled
        ? base.withValues(alpha: AppAlpha.border)
        : hover
            ? Color.lerp(base, isDark ? Colors.white : Colors.black, 0.12)!
            : base;
    final topSheen = enabled && isDark
        ? Color.lerp(fill, AppColors.ivory, hover ? 0.24 : 0.14)!
        : null;
    return AnimatedContainer(
      duration: reduceMotion || isFocused ? Duration.zero : AppMotion.xs,
      curve: AppMotion.easeOutSnappy,
      decoration: BoxDecoration(
        color: fill,
        gradient: topSheen != null
            ? LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [topSheen, fill],
              )
            : null,
        borderRadius:
            BorderRadius.circular(isPill ? AppRadius.pill : AppRadius.control),
        border: Border.all(
          color: isFocused
              ? scheme.onSurface
              : (enabled && isDark
                  ? AppColors.ivory.withValues(alpha: 0.28)
                  : fill),
          width: isFocused ? 2 : 1,
        ),
      ),
      child: child,
    );
  }
}
