part of 'layer_stack.dart';

/// Framing card with dot-matrix blueprint canvas for non-embedded [LayerStack].
class _LayerBlueprintFrame extends StatelessWidget {
  const _LayerBlueprintFrame({
    required this.line,
    required this.child,
  });

  final Color line;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    return SpecularSpotlight(
      tint: line,
      child: Container(
        decoration: BoxDecoration(
          color: context.cardGlass,
          borderRadius: BorderRadius.circular(AppRadius.container),
          border: Border.all(color: context.glassBorder),
        ),
        clipBehavior: Clip.antiAlias,
        child: CustomPaint(
          painter: BlueprintDotGridPainter(
            dotColor: (isDark ? AppColors.tealLight : AppColors.ink400)
                .withValues(alpha: isDark ? 0.09 : 0.14),
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: child,
          ),
        ),
      ),
    );
  }
}

/// GPU-composited entrance wrapper for each layer card (opacity + subtle lift +
/// 0.985 -> 1.0 scale). Never blocks pointer interaction while playing.
class _StaggeredLayerItem extends StatelessWidget {
  const _StaggeredLayerItem({
    required this.animation,
    required this.skipAnimation,
    required this.child,
  });

  final Animation<double> animation;
  final bool skipAnimation;
  final Widget child;

  static final Animatable<Offset> _slideTween = Tween<Offset>(
    begin: const Offset(0, 0.045),
    end: Offset.zero,
  );
  static final Animatable<double> _scaleTween = Tween<double>(
    begin: 0.985,
    end: 1.0,
  );

  @override
  Widget build(BuildContext context) {
    if (skipAnimation) return child;

    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: _slideTween.animate(animation),
        child: ScaleTransition(
          scale: _scaleTween.animate(animation),
          child: child,
        ),
      ),
    );
  }
}
