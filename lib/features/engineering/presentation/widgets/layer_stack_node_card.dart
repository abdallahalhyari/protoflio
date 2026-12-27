import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/engineering/domain/entities/architecture_topic.dart';
import 'package:profile/shared/utils/bidi.dart';
import 'package:profile/shared/widgets/detail_disclosure.dart';

/// Expandable architecture tier card displaying one [DiagramStep] inside a
/// [LayerStack] canvas.
class LayerNodeCard extends StatefulWidget {
  const LayerNodeCard({
    super.key,
    required this.index,
    required this.step,
    required this.line,
    required this.isExpanded,
    required this.isTraced,
    required this.onHoverChanged,
    required this.onExpandedChanged,
  });

  final int index;
  final DiagramStep step;
  final Color line;
  final bool isExpanded;
  final bool isTraced;
  final ValueChanged<bool> onHoverChanged;
  final ValueChanged<bool> onExpandedChanged;

  @override
  State<LayerNodeCard> createState() => _LayerNodeCardState();
}

class _LayerNodeCardState extends State<LayerNodeCard> {
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final reduce = AppMedia.reduceMotion(context);
    final isGoldNode = widget.step.color == AppColors.gold;
    final nodeTint = isGoldNode ? context.accentText : widget.line;
    final active = _hovered || widget.isExpanded || widget.isTraced;

    return MouseRegion(
      onEnter: (e) {
        if (e.kind == PointerDeviceKind.mouse) {
          setState(() => _hovered = true);
          widget.onHoverChanged(true);
        }
      },
      onExit: (_) {
        if (_hovered) {
          setState(() => _hovered = false);
          widget.onHoverChanged(false);
        }
      },
      child: AnimatedScale(
        scale: !reduce && _pressed ? 0.985 : 1.0,
        duration: reduce
            ? Duration.zero
            : (_pressed ? AppMotion.micro : AppMotion.xs),
        curve: AppMotion.easeOutSnappy,
        child: AnimatedContainer(
          duration: reduce ? Duration.zero : AppMotion.chipHover,
          curve: AppMotion.easeOutSnappy,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.xs,
          ),
          decoration: BoxDecoration(
            color: widget.isTraced
                ? nodeTint.withValues(alpha: isDark ? 0.14 : 0.09)
                : (active
                    ? context.tonalSurfaceHover
                    : (isDark
                        ? AppColors.darkSurface.withValues(alpha: 0.72)
                        : AppColors.paper.withValues(alpha: 0.78))),
            borderRadius: BorderRadius.circular(AppRadius.card),
            border: Border.all(
              color: widget.isTraced
                  ? nodeTint.withValues(alpha: isDark ? 0.72 : 0.58)
                  : (active
                      ? nodeTint.withValues(alpha: isDark ? 0.44 : 0.36)
                      : context.glassBorder),
              width: widget.isTraced ? 1.5 : 1.0,
            ),
          ),
          child: DetailDisclosure(
            primary: true,
            scaleOnPress: false,
            expanded: widget.isExpanded,
            label: widget.step.title,
            subtitle: 'L${widget.index} · ${widget.step.layer}',
            onPressChanged: (p) => setState(() => _pressed = p),
            onExpandedChanged: widget.onExpandedChanged,
            leading: ExcludeSemantics(
              child: AnimatedContainer(
                duration: reduce ? Duration.zero : AppMotion.chipHover,
                curve: AppMotion.easeOutSnappy,
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: nodeTint.withValues(
                    alpha: active
                        ? (isDark ? 0.22 : 0.15)
                        : (isDark ? 0.12 : 0.08),
                  ),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: nodeTint.withValues(
                      alpha: active
                          ? (isDark ? 0.54 : 0.44)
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
                        color: nodeTint,
                        borderRadius: BorderRadius.circular(AppRadius.xxs),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.smd),
                    Expanded(
                      child: Text(
                        widget.step.details,
                        textDirection:
                            textDirectionFor(context, widget.step.details),
                        textAlign:
                            rtlAlignedStart(context, widget.step.details),
                        style: TextStyle(
                          fontSize: AppTypography.listTitle,
                          height: 1.62,
                          color: context.onSurface.withValues(alpha: 0.92),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
