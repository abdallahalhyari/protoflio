import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/skills/presentation/utils/skill_category_labels.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/edge_fade_scroller.dart';
import 'package:profile/shared/widgets/tactile_interaction.dart';

/// Scannable domain filter pills keeping Core, All, and every skill category
/// one click or tap away.
class SkillsDomainFilterBar extends StatelessWidget {
  const SkillsDomainFilterBar({
    super.key,
    required this.group,
    required this.showCore,
    required this.counts,
    required this.onSelect,
    this.isDesktop = true,
  });

  static const primary = 'CORE';
  final String group;
  final bool showCore;
  final Map<String, int> counts;
  final ValueChanged<String> onSelect;
  final bool isDesktop;

  List<_FilterOption> _buildOptions(AppLocalizations l) => [
        if (showCore)
          _FilterOption(
            key: primary,
            label: l.skillsCore,
            count: coreSkillNames.length,
            icon: Icons.auto_awesome_rounded,
          ),
        _FilterOption(
          key: 'ALL',
          label: l.skillsAll,
          count: counts['ALL'],
          icon: Icons.grid_view_rounded,
        ),
        for (final category in kSkillStackOrder)
          if ((counts[category] ?? 0) > 0)
            _FilterOption(
              key: category,
              label: skillCategoryLabel(l, category),
              count: counts[category],
              icon: skillCategoryIcon(category),
            ),
      ];

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final pills = [
      for (final option in _buildOptions(l))
        Builder(
          builder: (pillContext) => _DomainFilterPill(
            key: ValueKey('skill_group_${option.key}'),
            option: option,
            selected: option.key == group,
            onTap: () {
              if (option.key != group) onSelect(option.key);
              if (!isDesktop) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (!pillContext.mounted) return;
                  final renderObject = pillContext.findRenderObject();
                  final scrollable = Scrollable.maybeOf(pillContext);
                  if (renderObject == null || scrollable == null) return;
                  // Scroll only the horizontal filter bar so tapping a chip
                  // never nudges the ancestor vertical page viewport.
                  scrollable.position.ensureVisible(
                    renderObject,
                    alignment: 0.5,
                    duration: AppMedia.reduceMotion(pillContext)
                        ? Duration.zero
                        : AppMotion.snap,
                    curve: AppMotion.easeOutSnappy,
                  );
                });
              }
            },
          ),
        ),
    ];

    return Container(
      key: const Key('skill_groups'),
      child: isDesktop
          ? Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xs,
              children: pills,
            )
          : EdgeFadeScroller(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (var i = 0; i < pills.length; i++) ...[
                    if (i > 0) const SizedBox(width: AppSpacing.xs),
                    pills[i],
                  ],
                ],
              ),
            ),
    );
  }
}

class _FilterOption {
  const _FilterOption({
    required this.key,
    required this.label,
    required this.count,
    required this.icon,
  });

  final String key;
  final String label;
  final int? count;
  final IconData icon;
}

class _DomainFilterPill extends StatelessWidget {
  const _DomainFilterPill({
    super.key,
    required this.option,
    required this.selected,
    required this.onTap,
  });

  final _FilterOption option;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final reduce = AppMedia.reduceMotion(context);
    final countText = option.count?.toString();
    final semanticName =
        countText == null ? option.label : '${option.label} ($countText)';

    return Semantics(
      button: true,
      selected: selected,
      label: semanticName,
      child: TactileInkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        builder: (context, hovered, focused) {
          final active = selected || hovered;
          return ExcludeSemantics(
            child: AnimatedContainer(
              duration: reduce ? Duration.zero : AppMotion.snap,
              curve: AppMotion.easeOutSnappy,
              constraints: const BoxConstraints(minHeight: 48),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.smd,
                vertical: 7,
              ),
              decoration: BoxDecoration(
                color: selected
                    ? context.cardGlass
                    : hovered
                        ? context.cardGlassHover
                        : context.tonalSurface,
                borderRadius: BorderRadius.circular(AppRadius.pill),
                border: Border.all(
                  width: selected || focused ? 1.5 : 1.0,
                  color: focused
                      ? Theme.of(context).colorScheme.primary
                      : selected
                          ? context.accentText.withValues(alpha: 0.68)
                          : hovered
                              ? context.glassBorderStrong
                              : context.glassBorder,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    option.icon,
                    size: 15,
                    color: selected ? context.accentText : context.sequenceLine,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    option.label,
                    style: TextStyle(
                      fontSize: AppTypography.body,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                      color: active ? context.onSurface : context.mutedText,
                    ),
                  ),
                  if (countText != null) ...[
                    const SizedBox(width: 6),
                    Text(
                      countText,
                      style: TextStyle(
                        fontFamily: AppTypography.monoFont,
                        fontSize: AppTypography.label,
                        fontWeight: FontWeight.w600,
                        fontFeatures: const [FontFeature.tabularFigures()],
                        color:
                            selected ? context.accentText : context.mutedText,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
