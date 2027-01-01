import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/skills/domain/entities/skill.dart';
import 'package:profile/features/skills/presentation/utils/skill_category_labels.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/utils/bidi.dart';
import 'package:profile/shared/widgets/directional_icon.dart';
import 'package:profile/shared/widgets/tactile_interaction.dart';

/// Responsive 1- or 2-column capability tile grid grouped by skill category.
class SkillsTileGrid extends StatelessWidget {
  const SkillsTileGrid({
    super.key,
    required this.skills,
    required this.activeSkillName,
    required this.showGroupHeaders,
    required this.isDesktop,
    required this.onSelect,
  });

  final List<Skill> skills;
  final String activeSkillName;
  final bool showGroupHeaders;
  final bool isDesktop;
  final ValueChanged<Skill> onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final grouped = <String, List<Skill>>{};
    for (final skill in skills) {
      grouped
          .putIfAbsent(showGroupHeaders ? skill.category : '', () => [])
          .add(skill);
    }
    return LayoutBuilder(builder: (context, box) {
      final compact = !isDesktop &&
          box.maxWidth >= 280 &&
          MediaQuery.textScalerOf(context).scale(16) <= 18;
      final paired = compact || (showGroupHeaders && box.maxWidth >= 420);
      Widget tile(Skill skill) {
        final active = skill.name == activeSkillName;
        final name = skillDisplayName(l10n, skill.name);
        return Semantics(
          key: ValueKey('skill_tile_${skill.name}'),
          button: true,
          selected: active,
          label: name,
          child: TactileInkWell(
            onTap: () => onSelect(skill),
            borderRadius: BorderRadius.circular(AppRadius.control),
            builder: (context, hover, focus) => ExcludeSemantics(
              child: AnimatedContainer(
                duration: AppMedia.reduceMotion(context)
                    ? Duration.zero
                    : AppMotion.snap,
                constraints: const BoxConstraints(minHeight: 50),
                padding: EdgeInsets.symmetric(
                    horizontal: compact ? AppSpacing.smd : AppSpacing.md,
                    vertical: AppSpacing.sm),
                decoration: BoxDecoration(
                  color: active
                      ? context.cardGlass
                      : hover
                          ? context.tonalSurface
                          : Colors.transparent,
                  borderRadius: BorderRadius.circular(AppRadius.control),
                  border: Border.all(
                      width: 1.5,
                      color: focus
                          ? context.accentText
                          : active
                              ? context.accentText.withValues(alpha: 0.56)
                              : compact
                                  ? context.glassBorder
                                  : Colors.transparent),
                ),
                child: Row(children: [
                  Icon(
                    skill.icon,
                    size: compact ? 16 : 19,
                    color: active ? context.accentText : context.sequenceLine,
                  ),
                  SizedBox(width: compact ? AppSpacing.sm : AppSpacing.smd),
                  Expanded(
                      child: Text(
                    name,
                    textDirection: textDirectionFor(context, name),
                    textAlign: rtlAlignedStart(context, name),
                    maxLines: compact ? 2 : 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        fontSize: compact
                            ? AppTypography.caption
                            : AppTypography.listTitle,
                        fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                        color: active ? context.accentText : context.onSurface,
                        height: 1.3),
                  )),
                  if (!compact && (active || hover))
                    DirIcon(Icons.chevron_right_rounded,
                        size: 18, color: context.accentText),
                ]),
              ),
            ),
          ),
        );
      }

      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (final group in grouped.entries) ...[
          if (showGroupHeaders)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.smd),
              child: Text(skillCategoryLabel(l10n, group.key),
                  style: TextStyle(
                      color: context.mutedText, fontWeight: FontWeight.w600)),
            ),
          for (int i = 0; i < group.value.length; i += paired ? 2 : 1) ...[
            if (i > 0)
              Divider(
                  height: AppSpacing.xs,
                  color: compact ? Colors.transparent : context.divider),
            if (!paired)
              tile(group.value[i])
            else
              IntrinsicHeight(
                child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(child: tile(group.value[i])),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                          child: i + 1 < group.value.length
                              ? tile(group.value[i + 1])
                              : const SizedBox.shrink()),
                    ]),
              ),
          ],
        ],
      ]);
    });
  }
}
