import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/widgets/detail_disclosure.dart';
import 'package:profile/shared/widgets/specular_spotlight.dart';
import 'package:profile/features/engineering/domain/entities/architecture_topic.dart';
import 'package:profile/features/engineering/presentation/utils/architecture_labels.dart';
import 'package:profile/l10n/app_localizations.dart';

/// An architecture's layers, top to bottom, on one continuous teal line:
/// teal is the site's colour for order and sequence, and these layers are
/// an order (each depends only on the ones below it, or runs after the
/// one above). Each step can be expanded independently.
class LayerStack extends StatelessWidget {
  const LayerStack({
    super.key,
    required this.topic,
    this.embedded = false,
  });

  final ArchitectureTopic topic;

  /// When true, renders directly inside a parent stage card without adding a
  /// nested card box around itself.
  final bool embedded;

  static const double _spine = 28;
  static const double _node = 11;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final line = context.sequenceLine;
    final steps = topic.diagramSteps;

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
            Text(
              l10n.engTiers(steps.length),
              style: TextStyle(
                fontFamily: AppTypography.monoFont,
                fontSize: AppTypography.label,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
                color: context.accentText,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        for (var i = 0; i < steps.length; i++)
          _LayerRow(
            index: i + 1,
            step: steps[i],
            line: line,
            isFirst: i == 0,
            isLast: i == steps.length - 1,
          ),
      ],
    );

    // The layers are written in English, so they read left to right in
    // every language, as the case studies' English chapters do.
    return Semantics(
      container: true,
      label: 'Layers of ${architectureTopicLabel(l10n, topic.title)}, '
          '${l10n.engTiers(steps.length)}',
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: embedded
            ? body
            : SpecularSpotlight(
                borderRadius: AppRadius.card,
                tint: line,
                child: Container(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  decoration: BoxDecoration(
                    color: context.cardGlass,
                    gradient: context.isDarkMode
                        ? const LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              AppColors.darkCardHover,
                              AppColors.darkCard,
                            ],
                            stops: [0.0, 0.45],
                          )
                        : null,
                    borderRadius: BorderRadius.circular(AppRadius.card),
                    border: Border.all(color: context.glassBorder),
                    boxShadow: context.isDarkMode
                        ? AppElevation.floating(true)
                        : AppElevation.subtle(false),
                  ),
                  child: body,
                ),
              ),
      ),
    );
  }
}

class _LayerRow extends StatelessWidget {
  const _LayerRow({
    required this.index,
    required this.step,
    required this.line,
    required this.isFirst,
    required this.isLast,
  });

  final int index;
  final DiagramStep step;
  final Color line;
  final bool isFirst;
  final bool isLast;

  /// Where the node sits: level with the layer's title line.
  static const double _nodeTop = 26;

  @override
  Widget build(BuildContext context) {
    Widget segment(bool visible) => Center(
          child: Container(
            width: 2,
            color: visible ? line.withValues(alpha: 0.48) : Colors.transparent,
          ),
        );

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: LayerStack._spine,
            child: Column(
              children: [
                SizedBox(height: _nodeTop, child: segment(!isFirst)),
                Container(
                  width: LayerStack._node + 6,
                  height: LayerStack._node + 6,
                  decoration: BoxDecoration(
                    color: line.withValues(alpha: 0.16),
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Container(
                    width: LayerStack._node - 2,
                    height: LayerStack._node - 2,
                    decoration: BoxDecoration(
                      color: line,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                Expanded(child: segment(!isLast)),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Container(
              padding: EdgeInsets.only(
                top: isFirst ? 0 : AppSpacing.sm,
                bottom: isLast ? 0 : AppSpacing.sm,
              ),
              decoration: isFirst
                  ? null
                  : BoxDecoration(
                      border: Border(top: BorderSide(color: context.divider)),
                    ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: context.tonalSurface,
                          borderRadius: BorderRadius.circular(
                            AppRadius.control - 2,
                          ),
                          border: Border.all(
                            color: context.accentText.withValues(
                              alpha: context.isDarkMode ? 0.34 : 0.28,
                            ),
                          ),
                        ),
                        child: Text(
                          'L$index',
                          style: TextStyle(
                            fontFamily: AppTypography.monoFont,
                            fontSize: AppTypography.label,
                            fontWeight: FontWeight.w700,
                            color: context.accentText,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(step.icon, size: 15, color: line),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          step.layer,
                          style: TextStyle(
                            fontSize: AppTypography.label + 1,
                            fontWeight: FontWeight.w600,
                            height: 1.4,
                            color: context.mutedText,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  DetailDisclosure(primary: true, label: step.title, children: [
                    Text(
                      step.details,
                      style: TextStyle(
                        fontSize: AppTypography.body,
                        height: 1.55,
                        color: context.mutedText,
                      ),
                    ),
                  ]),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
