import 'package:flutter/material.dart';
import 'package:profile/core/theme/tokens.dart';

/// Theme switch `IconButton` that preserves focus identity across dark/light
/// swaps while playing a gentle scale+fade (or opacity-only under reduced
/// motion) settle animation.
class ThemeIconToggleButton extends StatefulWidget {
  const ThemeIconToggleButton({
    super.key,
    required this.dark,
    required this.label,
    required this.iconColor,
    required this.constraints,
    required this.onPressed,
  });

  final bool dark;
  final String label;
  final Color iconColor;
  final BoxConstraints constraints;
  final VoidCallback onPressed;

  @override
  State<ThemeIconToggleButton> createState() => _ThemeIconToggleButtonState();
}

class _ThemeIconToggleButtonState extends State<ThemeIconToggleButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _swapController;
  late final Animation<double> _curved;

  @override
  void initState() {
    super.initState();
    _swapController = AnimationController(
      vsync: this,
      duration: AppMotion.chipHover,
      value: 1.0,
    );
    _curved = CurvedAnimation(
      parent: _swapController,
      curve: AppMotion.easeOutSnappy,
    );
  }

  @override
  void didUpdateWidget(covariant ThemeIconToggleButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.dark != widget.dark) {
      final reduce = AppMedia.reduceMotion(context);
      _swapController.duration =
          reduce ? AppMotion.reducedFade : AppMotion.chipHover;
      _swapController.forward(from: 0.0);
    }
  }

  @override
  void dispose() {
    _swapController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dark = widget.dark;
    final reduce = AppMedia.reduceMotion(context);

    final button = Tooltip(
      message: widget.label,
      excludeFromSemantics: true,
      child: IconButton(
        iconSize: 18,
        padding: EdgeInsets.zero,
        constraints: widget.constraints,
        icon: Icon(
          dark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
          color: widget.iconColor,
          size: 18,
        ),
        onPressed: widget.onPressed,
      ),
    );

    return MergeSemantics(
      child: Semantics(
        button: true,
        toggled: dark,
        label: widget.label,
        child: AnimatedBuilder(
          animation: _curved,
          builder: (context, child) {
            final t = _curved.value;
            final opacity = (reduce ? 0.7 : 0.35) + (reduce ? 0.3 : 0.65) * t;
            final scale = reduce ? 1.0 : (0.85 + 0.15 * t);
            return Opacity(
              opacity: opacity.clamp(0.0, 1.0),
              child:
                  reduce ? child : Transform.scale(scale: scale, child: child),
            );
          },
          child: button,
        ),
      ),
    );
  }
}
