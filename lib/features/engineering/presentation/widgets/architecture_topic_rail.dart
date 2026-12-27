import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/engineering/domain/entities/architecture_topic.dart';
import 'package:profile/features/engineering/presentation/utils/architecture_labels.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/directional_icon.dart';
import 'package:profile/shared/widgets/tactile_interaction.dart';

/// Compact numbered pill inside the horizontal desktop topic strip.
class BlueprintStripPill extends StatelessWidget {
  const BlueprintStripPill({
    super.key,
    required this.index,
    required this.topic,
    required this.isSelected,
    required this.focusNode,
    required this.onTap,
  });

  final int index;
  final ArchitectureTopic topic;
  final bool isSelected;
  final FocusNode focusNode;
  final ValueChanged<bool> onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final reduce = AppMedia.reduceMotion(context);
    final isDark = context.isDarkMode;
    final active = isSelected;
    final numLabel = (index + 1).toString().padLeft(2, '0');
    final label = architectureTopicLabel(l10n, topic.title);

    return Semantics(
      button: true,
      selected: active,
      label: label,
      child: TactileInkWell(
        focusNode: focusNode,
        onStepTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.control),
        builder: (context, hovered, focused) {
          return ExcludeSemantics(
            child: AnimatedContainer(
              duration: reduce ? Duration.zero : AppMotion.chipHover,
              curve: AppMotion.easeOutSnappy,
              constraints: const BoxConstraints(minHeight: 44),
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 9,
              ),
              decoration: BoxDecoration(
                color: active
                    ? (isDark ? AppColors.darkCardHover : context.tonalSurface)
                    : (hovered ? context.tonalSurface : Colors.transparent),
                borderRadius: BorderRadius.circular(AppRadius.control),
                border: Border.all(
                  color: focused
                      ? scheme.primary
                      : (active
                          ? context.accentText
                              .withValues(alpha: isDark ? 0.44 : 0.34)
                          : Colors.transparent),
                  width: focused ? 1.5 : 1.0,
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        numLabel,
                        style: TextStyle(
                          fontSize: AppTypography.label,
                          fontWeight: FontWeight.w700,
                          color:
                              active ? context.accentText : context.mutedText,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Text(
                        label,
                        style: TextStyle(
                          fontSize: AppTypography.body,
                          fontWeight:
                              active ? FontWeight.w700 : FontWeight.w500,
                          color: active
                              ? context.onSurface
                              : (hovered
                                  ? context.onSurface
                                  : context.mutedText),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  AnimatedOpacity(
                    opacity: active ? 1.0 : 0.0,
                    duration: reduce ? Duration.zero : AppMotion.chipHover,
                    curve: AppMotion.easeOutSnappy,
                    child: AnimatedScale(
                      scale: active ? 1.0 : 0.9,
                      duration: reduce ? Duration.zero : AppMotion.chipHover,
                      curve: AppMotion.easeOutSnappy,
                      child: Container(
                        width: 18,
                        height: 2,
                        decoration: BoxDecoration(
                          color: context.accentText,
                          borderRadius:
                              BorderRadius.circular(AppRadius.hairline),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Numbered vertical rail row used when [ArchitectureTopicTabs.vertical] is
/// enabled.
class ArchitectureRailRow extends StatelessWidget {
  const ArchitectureRailRow({
    super.key,
    required this.index,
    required this.topic,
    required this.isSelected,
    required this.onTap,
  });

  final int index;
  final ArchitectureTopic topic;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final reduce = AppMedia.reduceMotion(context);
    final active = isSelected;
    final label = architectureTopicLabel(
      AppLocalizations.of(context)!,
      topic.title,
    );
    final numLabel = (index + 1).toString().padLeft(2, '0');

    return Semantics(
      button: true,
      selected: active,
      label: label,
      child: TactileInkWell(
        onTap: onTap,
        pressedScale: 0.98,
        borderRadius: BorderRadius.circular(AppRadius.control),
        builder: (context, hovered, focused) {
          final bgColor = active
              ? context.cardGlass
              : (hovered ? context.tonalSurface : Colors.transparent);
          final borderColor = focused
              ? scheme.primary
              : (active
                  ? scheme.primary
                      .withValues(alpha: context.isDarkMode ? 0.36 : 0.28)
                  : Colors.transparent);

          return ExcludeSemantics(
            child: AnimatedContainer(
              duration: reduce ? Duration.zero : AppMotion.chipHover,
              curve: AppMotion.easeOutSnappy,
              constraints: const BoxConstraints(minHeight: 54),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(AppRadius.control),
                border: Border.all(color: borderColor, width: 1.5),
              ),
              clipBehavior: Clip.antiAlias,
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AnimatedContainer(
                      duration: reduce ? Duration.zero : AppMotion.chipHover,
                      width: 2.5,
                      color: active ? scheme.primary : Colors.transparent,
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(
                          12,
                          9,
                          12,
                          9,
                        ),
                        child: Row(
                          children: [
                            SizedBox(
                              width: 26,
                              child: Text(
                                numLabel,
                                style: TextStyle(
                                  fontSize: AppTypography.caption,
                                  fontWeight: FontWeight.w700,
                                  color: active
                                      ? context.accentText
                                      : context.mutedText,
                                  fontFeatures: const [
                                    FontFeature.tabularFigures(),
                                  ],
                                ),
                              ),
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    topic.category,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: AppTypography.label,
                                      fontWeight: FontWeight.w600,
                                      color: active
                                          ? context.sequenceLine
                                          : context.mutedText,
                                      height: 1.2,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    label,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: AppTypography.body,
                                      fontWeight: active
                                          ? FontWeight.w700
                                          : FontWeight.w600,
                                      color: active
                                          ? context.onSurface
                                          : context.onSurface
                                              .withValues(alpha: 0.86),
                                      height: 1.25,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (active || hovered) ...[
                              const SizedBox(width: AppSpacing.xs),
                              DirIcon(
                                Icons.arrow_forward_rounded,
                                size: 14,
                                color: active
                                    ? context.accentText
                                    : context.mutedText,
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
