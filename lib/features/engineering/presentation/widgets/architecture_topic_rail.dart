import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/engineering/domain/entities/architecture_topic.dart';
import 'package:profile/features/engineering/presentation/utils/architecture_labels.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/directional_icon.dart';
import 'package:profile/shared/widgets/tactile_interaction.dart';

/// Numbered vertical rail row used when [ArchitectureTopicTabs.vertical] is
/// enabled.
class ArchitectureRailRow extends StatelessWidget {
  const ArchitectureRailRow({
    super.key,
    required this.index,
    required this.topic,
    required this.isSelected,
    required this.onTap,
    required this.focusNode,
  });

  final int index;
  final ArchitectureTopic topic;
  final bool isSelected;
  final VoidCallback onTap;
  final FocusNode focusNode;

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
        focusNode: focusNode,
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
                              child: Text(
                                label,
                                style: TextStyle(
                                  fontSize: AppTypography.listTitle,
                                  fontWeight: active
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                  color: active
                                      ? context.onSurface
                                      : context.mutedText,
                                  height: 1.35,
                                ),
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
