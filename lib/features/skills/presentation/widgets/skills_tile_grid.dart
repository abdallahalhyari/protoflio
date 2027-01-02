import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/skills/domain/entities/skill.dart';
import 'package:profile/features/skills/presentation/utils/skill_category_labels.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/utils/bidi.dart';
import 'package:profile/shared/widgets/directional_icon.dart';
import 'package:profile/shared/widgets/tactile_interaction.dart';

/// Responsive Bento tile grid (3 columns on desktop, 2 on compact/tablet)
/// grouped cleanly by capability domain.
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

  int _columnCount(double maxWidth, bool compact) {
    if (isDesktop) {
      if (maxWidth >= 880) return 3;
      if (maxWidth >= 540) return 2;
      return 1;
    }
    return compact ? 2 : 1;
  }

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
      final columns = _columnCount(box.maxWidth, compact);
      final bentoCards = isDesktop && columns > 1;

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
                constraints: BoxConstraints(minHeight: bentoCards ? 54 : 50),
                padding: EdgeInsets.symmetric(
                    horizontal: compact ? AppSpacing.smd : AppSpacing.md,
                    vertical: AppSpacing.sm),
                decoration: BoxDecoration(
                  color: active
                      ? context.cardGlass
                      : hover
                          ? context.cardGlassHover
                          : (bentoCards || compact
                              ? context.tonalSurface
                              : Colors.transparent),
                  borderRadius: BorderRadius.circular(AppRadius.control),
                  border: Border.all(
                      width: 1.5,
                      color: focus
                          ? context.accentText
                          : active
                              ? context.accentText.withValues(alpha: 0.62)
                              : (bentoCards || compact
                                  ? context.glassBorder
                                  : Colors.transparent)),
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
                    maxLines: 2,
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
              padding: const EdgeInsets.only(
                  top: AppSpacing.smd, bottom: AppSpacing.xs + 2),
              child: Semantics(
                header: true,
                headingLevel: 3,
                child: Text(skillCategoryLabel(l10n, group.key),
                    style: TextStyle(
                        color: context.mutedText, fontWeight: FontWeight.w600)),
              ),
            ),
          for (int i = 0; i < group.value.length; i += columns) ...[
            if (i > 0)
              SizedBox(height: bentoCards || compact ? AppSpacing.sm : 2),
            if (columns == 1)
              tile(group.value[i])
            else
              IntrinsicHeight(
                child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (int c = 0; c < columns; c++) ...[
                        if (c > 0) const SizedBox(width: AppSpacing.sm),
                        Expanded(
                            child: i + c < group.value.length
                                ? tile(group.value[i + c])
                                : const SizedBox.shrink()),
                      ],
                    ]),
              ),
          ],
        ],
      ]);
    });
  }
}
