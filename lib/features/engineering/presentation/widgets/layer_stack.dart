import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/widgets/detail_disclosure.dart';
import 'package:profile/shared/widgets/specular_spotlight.dart';
import 'package:profile/features/engineering/domain/entities/architecture_topic.dart';
import 'package:profile/features/engineering/presentation/utils/architecture_labels.dart';
import 'package:profile/l10n/app_localizations.dart';

/// Interactive architectural blueprint topology: renders the architecture's
/// layers as connected pipeline node cards over an engraved dot-matrix canvas.
/// Each layer expands independently on tap to inspect its implementation notes.
class LayerStack extends StatelessWidget {
  const LayerStack({
    super.key,
    required this.topic,
    this.embedded = false,
  });

  final ArchitectureTopic topic;

  /// When true, omits the outer card shell (kept for flexible reuse).
  final bool embedded;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final line = context.sequenceLine;
    final steps = topic.diagramSteps;
    final isDark = context.isDarkMode;

    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Container(
              width: 2.5,
              height: 16,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    context.accentText,
                    context.accentText.withValues(alpha: 0.25),
                  ],
                ),
                borderRadius: BorderRadius.circular(AppRadius.xxs),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                l10n.engTiers(steps.length),
                style: TextStyle(
                  fontFamily: AppTypography.monoFont,
                  fontSize: AppTypography.label,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                  color: context.accentText,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: line.withValues(alpha: isDark ? 0.12 : 0.08),
                borderRadius: BorderRadius.circular(AppRadius.control - 2),
                border: Border.all(
                  color: line.withValues(alpha: isDark ? 0.28 : 0.20),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.south_rounded, size: 11, color: line),
                  const SizedBox(width: 4),
                  Text(
                    'L1 → L${steps.length}',
                    style: TextStyle(
                      fontFamily: AppTypography.monoFont,
                      fontSize: AppTypography.label - 1,
                      fontWeight: FontWeight.w700,
                      color: line,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        for (var i = 0; i < steps.length; i++) ...[
          if (i > 0) _FlowConnector(color: line),
          _LayerNodeCard(
            index: i + 1,
            step: steps[i],
            line: line,
          ),
        ],
      ],
    );

    final framed = SpecularSpotlight(
      tint: line,
      child: Container(
        decoration: BoxDecoration(
          color: context.cardGlass,
          gradient: isDark
              ? const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [AppColors.darkCardHover, AppColors.darkCard],
                  stops: [0.0, 0.5],
                )
              : null,
          borderRadius: BorderRadius.circular(AppRadius.container),
          border: Border.all(color: context.glassBorder),
          boxShadow:
              isDark ? AppElevation.floating(true) : AppElevation.subtle(false),
        ),
        clipBehavior: Clip.antiAlias,
        child: CustomPaint(
          painter: _BlueprintDotGridPainter(
            dotColor: (isDark ? AppColors.tealLight : AppColors.ink400)
                .withValues(alpha: isDark ? 0.11 : 0.16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: body,
          ),
        ),
      ),
    );

    // The layers are written in English, so they read left to right in
    // every language, as the case studies' English chapters do.
    return Semantics(
      container: true,
      label: 'Layers of ${architectureTopicLabel(l10n, topic.title)}, '
          '${l10n.engTiers(steps.length)}',
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: embedded ? body : framed,
      ),
    );
  }
}

class _FlowConnector extends StatelessWidget {
  const _FlowConnector({required this.color});
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 18,
      child: Row(
        children: [
          const SizedBox(width: 31),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Container(
                  width: 1.5,
                  color: color.withValues(alpha: 0.45),
                ),
              ),
              Icon(
                Icons.arrow_drop_down_rounded,
                size: 14,
                color: color.withValues(alpha: 0.78),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LayerNodeCard extends StatefulWidget {
  const _LayerNodeCard({
    required this.index,
    required this.step,
    required this.line,
  });

  final int index;
  final DiagramStep step;
  final Color line;

  @override
  State<_LayerNodeCard> createState() => _LayerNodeCardState();
}

class _LayerNodeCardState extends State<_LayerNodeCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final reduce = AppMedia.reduceMotion(context);
    final isGoldNode = widget.step.color == AppColors.gold;
    final nodeTint = isGoldNode ? context.accentText : widget.line;

    return MouseRegion(
      onEnter: (e) {
        if (e.kind == PointerDeviceKind.mouse) {
          setState(() => _hovered = true);
        }
      },
      onExit: (_) {
        if (_hovered) setState(() => _hovered = false);
      },
      child: AnimatedContainer(
        duration: reduce ? Duration.zero : AppMotion.snap,
        curve: AppMotion.easeOutSnappy,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: 4,
        ),
        decoration: BoxDecoration(
          color: _hovered
              ? context.tonalSurfaceHover
              : (isDark
                  ? AppColors.darkSurface.withValues(alpha: 0.72)
                  : AppColors.paper.withValues(alpha: 0.78)),
          borderRadius: BorderRadius.circular(AppRadius.card),
          border: Border.all(
            color: _hovered
                ? nodeTint.withValues(alpha: isDark ? 0.42 : 0.34)
                : context.glassBorder,
          ),
        ),
        child: DetailDisclosure(
          primary: true,
          label: widget.step.title,
          subtitle: 'L${widget.index} · ${widget.step.layer}',
          leading: ExcludeSemantics(
            child: AnimatedContainer(
              duration: reduce ? Duration.zero : AppMotion.snap,
              curve: AppMotion.easeOutSnappy,
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: nodeTint.withValues(
                  alpha: _hovered
                      ? (isDark ? 0.20 : 0.14)
                      : (isDark ? 0.12 : 0.08),
                ),
                shape: BoxShape.circle,
                border: Border.all(
                  color: nodeTint.withValues(
                    alpha: _hovered
                        ? (isDark ? 0.50 : 0.40)
                        : (isDark ? 0.28 : 0.22),
                  ),
                ),
              ),
              alignment: Alignment.center,
              child: Icon(widget.step.icon, size: 17, color: nodeTint),
            ),
          ),
          children: [
            const SizedBox(height: AppSpacing.xs),
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    width: 2.5,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppRadius.xxs),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          nodeTint,
                          nodeTint.withValues(alpha: 0.22),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      widget.step.details,
                      style: TextStyle(
                        fontSize: AppTypography.body,
                        height: 1.55,
                        color: context.mutedText,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Subtle engraved dot-matrix blueprint background for the architecture canvas.
class _BlueprintDotGridPainter extends CustomPainter {
  const _BlueprintDotGridPainter({required this.dotColor});

  final Color dotColor;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final paint = Paint()..color = dotColor;
    const step = 22.0;
    for (double y = step / 2; y < size.height; y += step) {
      for (double x = step / 2; x < size.width; x += step) {
        canvas.drawCircle(Offset(x, y), 0.9, paint);
      }
    }
  }

  @override
  bool shouldRepaint(_BlueprintDotGridPainter oldDelegate) =>
      oldDelegate.dotColor != dotColor;
}
