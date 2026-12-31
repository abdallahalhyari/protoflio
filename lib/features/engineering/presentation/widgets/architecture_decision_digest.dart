import 'package:flutter/material.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/engineering/domain/entities/architecture_topic.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/editorial_chip.dart';

/// Compact scannable summary strip above an engineering topic's expandable
/// diagram and technical rationale: surfaces architectural category, layer
/// span, and verified safeguard count without crowding initial reading.
class ArchitectureDecisionDigest extends StatelessWidget {
  const ArchitectureDecisionDigest({super.key, required this.topic});

  final ArchitectureTopic topic;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final steps = topic.diagramSteps;
    final hasSpan = steps.isNotEmpty;
    final spanLabel = hasSpan
        ? (steps.length == 1
            ? steps.first.layer
            : '${steps.length} layers: ${steps.first.layer} / ${steps.last.layer}')
        : null;

    return Wrap(
      spacing: AppSpacing.xs,
      runSpacing: AppSpacing.xs,
      children: [
        Directionality(
          textDirection: TextDirection.ltr,
          child: EditorialChip(
            label: topic.category,
            icon: Icons.category_rounded,
            tone: ChipTone.amber,
            dense: true,
          ),
        ),
        if (spanLabel != null)
          Directionality(
            textDirection: TextDirection.ltr,
            child: EditorialChip(
              label: spanLabel,
              icon: Icons.layers_rounded,
              tone: ChipTone.neutral,
              variant: ChipVariant.outline,
              dense: true,
            ),
          ),
        if (topic.technicalHighlights.isNotEmpty)
          EditorialChip(
            label:
                '${l10n.uiKeySafeguards} · ${topic.technicalHighlights.length}',
            icon: Icons.verified_user_rounded,
            tone: ChipTone.sapphire,
            variant: ChipVariant.outline,
            dense: true,
          ),
      ],
    );
  }
}
