import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/skills/presentation/utils/skill_category_labels.dart';
import 'package:profile/features/skills/presentation/widgets/skill_stack_index.dart';
import 'package:profile/l10n/app_localizations.dart';

/// A single menu keeps the full list and all categories within reach.
class SkillsDomainFilterBar extends StatelessWidget {
  const SkillsDomainFilterBar({
    super.key,
    required this.group,
    required this.showCore,
    required this.counts,
    required this.onSelect,
  });

  static const primary = 'CORE';
  final String group;
  final bool showCore;
  final Map<String, int> counts;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final options = {
      if (showCore) primary: l.skillsCore,
      'ALL': l.skillsAll,
      for (final c in kSkillStackOrder)
        if ((counts[c] ?? 0) > 0) c: skillCategoryLabel(l, c),
    };
    return PopupMenuButton<String>(
      key: const Key('skill_groups'),
      tooltip: l.skillsBrowse,
      initialValue: group,
      position: PopupMenuPosition.under,
      color: context.modalSurface,
      popUpAnimationStyle:
          AppMedia.reduceMotion(context) ? AnimationStyle.noAnimation : null,
      onSelected: (next) {
        if (next != group) onSelect(next);
      },
      itemBuilder: (context) => [
        for (final option in options.entries)
          PopupMenuItem(
            key: ValueKey('skill_group_${option.key}'),
            value: option.key,
            child: Row(children: [
              Expanded(child: Text(option.value)),
              if (option.key == group)
                Icon(Icons.check_rounded,
                    size: 18, color: context.sequenceLine),
            ]),
          ),
      ],
      child: Container(
        constraints: const BoxConstraints(minHeight: 48),
        padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.smd, vertical: AppSpacing.sm),
        decoration: BoxDecoration(
          border: Border.all(color: context.glassBorderStrong),
          borderRadius: BorderRadius.circular(AppRadius.control),
          color: context.tonalSurface,
        ),
        child: Row(children: [
          Icon(Icons.grid_view_rounded, color: context.sequenceLine, size: 18),
          const SizedBox(width: AppSpacing.smd),
          Expanded(
              child: Text(options[group] ?? l.skillsAll,
                  style: TextStyle(
                      color: context.onSurface, fontWeight: FontWeight.w600))),
          Icon(Icons.expand_more_rounded, color: context.mutedText),
        ]),
      ),
    );
  }
}
