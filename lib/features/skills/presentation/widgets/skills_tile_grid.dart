import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/skills/domain/entities/skill.dart';
import 'package:profile/features/skills/presentation/utils/skill_category_labels.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/utils/bidi.dart';
import 'package:profile/shared/utils/grid_math.dart';
import 'package:profile/shared/widgets/directional_icon.dart';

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
    for (final s in skills) {
      grouped.putIfAbsent(s.category, () => []).add(s);
    }
    final entries = grouped.entries.toList(growable: false);

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 60) return const SizedBox.shrink();
        final twoCols = constraints.maxWidth >= 520 &&
            MediaQuery.textScalerOf(context).scale(16) <= 22;
        const gap = AppSpacing.smd;
        final tileWidth = columnWidth(
          constraints.maxWidth,
          twoCols ? 2 : 1,
          gap,
        );

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var g = 0; g < entries.length; g++) ...[
              if (g > 0) const SizedBox(height: AppSpacing.lg),
              if (showGroupHeaders) ...[
                Container(
                  padding: const EdgeInsets.only(bottom: AppSpacing.xs + 2),
                  margin: const EdgeInsets.only(bottom: AppSpacing.sm + 2),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: context.divider),
                    ),
                  ),
                  child: Row(
                    children: [
                      Text(
                        (g + 1).toString().padLeft(2, '0'),
                        style: TextStyle(
                          fontFamily: AppTypography.monoFont,
                          fontSize: AppTypography.label,
                          fontWeight: FontWeight.w700,
                          color: context.accentText,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          skillCategoryLabel(l10n, entries[g].key),
                          style: TextStyle(
                            fontSize: AppTypography.label + 1,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.4,
                            color: context.mutedText,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              if (twoCols)
                for (var i = 0; i < entries[g].value.length; i += 2) ...[
                  if (i > 0) const SizedBox(height: gap),
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: KeyedSubtree(
                            key: ValueKey(
                                'skill_tile_${entries[g].value[i].name}'),
                            child: _SkillTile(
                              skill: entries[g].value[i],
                              selected:
                                  entries[g].value[i].name == activeSkillName,
                              showTrailingArrow: isDesktop,
                              onTap: () => onSelect(entries[g].value[i]),
                            ),
                          ),
                        ),
                        const SizedBox(width: gap),
                        Expanded(
                          child: i + 1 < entries[g].value.length
                              ? KeyedSubtree(
                                  key: ValueKey(
                                      'skill_tile_${entries[g].value[i + 1].name}'),
                                  child: _SkillTile(
                                    skill: entries[g].value[i + 1],
                                    selected: entries[g].value[i + 1].name ==
                                        activeSkillName,
                                    showTrailingArrow: isDesktop,
                                    onTap: () =>
                                        onSelect(entries[g].value[i + 1]),
                                  ),
                                )
                              : const SizedBox.shrink(),
                        ),
                      ],
                    ),
                  ),
                ]
              else
                Wrap(
                  spacing: gap,
                  runSpacing: gap,
                  children: [
                    for (final skill in entries[g].value)
                      SizedBox(
                        key: ValueKey('skill_tile_${skill.name}'),
                        width: tileWidth,
                        child: _SkillTile(
                          skill: skill,
                          selected: skill.name == activeSkillName,
                          showTrailingArrow: isDesktop,
                          onTap: () => onSelect(skill),
                        ),
                      ),
                  ],
                ),
            ],
          ],
        );
      },
    );
  }
}

class _SkillTile extends StatefulWidget {
  const _SkillTile({
    required this.skill,
    required this.selected,
    required this.showTrailingArrow,
    required this.onTap,
  });

  final Skill skill;
  final bool selected;
  final bool showTrailingArrow;
  final VoidCallback onTap;

  @override
  State<_SkillTile> createState() => _SkillTileState();
}

class _SkillTileState extends State<_SkillTile> {
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final skill = widget.skill;
    final selected = widget.selected;
    final isDark = context.isDarkMode;
    final reduce = AppMedia.reduceMotion(context);
    final preview =
        skill.tags.isNotEmpty ? skill.tags.take(2).join(' · ') : null;

    final tint =
        selected || _hovered ? context.accentText : context.sequenceLine;

    return Semantics(
      button: true,
      selected: selected,
      label: skill.name,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (e) {
          if (e.kind == PointerDeviceKind.mouse) {
            setState(() => _hovered = true);
          }
        },
        onExit: (_) {
          if (_hovered) setState(() => _hovered = false);
        },
        child: AnimatedScale(
          scale: !reduce && _pressed ? 0.98 : 1.0,
          duration: reduce
              ? Duration.zero
              : (_pressed ? AppMotion.micro : AppMotion.xs),
          curve: AppMotion.easeOutSnappy,
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              onTap: widget.onTap,
              onTapDown: (_) => setState(() => _pressed = true),
              onTapUp: (_) => setState(() => _pressed = false),
              onTapCancel: () => setState(() => _pressed = false),
              borderRadius: BorderRadius.circular(AppRadius.control),
              hoverColor: Colors.transparent,
              child: ExcludeSemantics(
                child: AnimatedContainer(
                  duration: reduce ? Duration.zero : AppMotion.snap,
                  curve: AppMotion.easeOutSnappy,
                  constraints: const BoxConstraints(minHeight: 62),
                  decoration: BoxDecoration(
                    color: selected
                        ? context.cardGlass
                        : (_hovered
                            ? context.tonalSurfaceHover
                            : context.cardGlass.withValues(
                                alpha: isDark ? 0.55 : 0.72,
                              )),
                    gradient: selected && isDark
                        ? const LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              AppColors.darkCardHover,
                              AppColors.darkCard,
                            ],
                          )
                        : null,
                    borderRadius: BorderRadius.circular(AppRadius.control),
                    border: Border.all(
                      color: selected
                          ? context.accentText
                              .withValues(alpha: isDark ? 0.48 : 0.38)
                          : (_hovered
                              ? context.glassBorderStrong
                              : context.glassBorder),
                      width: selected ? 1.5 : 1.0,
                    ),
                    boxShadow: selected ? AppElevation.subtle(isDark) : null,
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AnimatedContainer(
                          duration: reduce ? Duration.zero : AppMotion.snap,
                          width: 2.5,
                          color: selected
                              ? context.accentText
                              : Colors.transparent,
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsetsDirectional.fromSTEB(
                              12,
                              10,
                              12,
                              10,
                            ),
                            child: Row(
                              children: [
                                AnimatedContainer(
                                  duration:
                                      reduce ? Duration.zero : AppMotion.snap,
                                  width: 34,
                                  height: 34,
                                  decoration: BoxDecoration(
                                    color: tint.withValues(
                                      alpha: selected
                                          ? (isDark ? 0.18 : 0.12)
                                          : (isDark ? 0.11 : 0.08),
                                    ),
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: tint.withValues(
                                        alpha: selected
                                            ? (isDark ? 0.45 : 0.34)
                                            : (isDark ? 0.24 : 0.18),
                                      ),
                                    ),
                                  ),
                                  alignment: Alignment.center,
                                  child: Icon(
                                    skill.icon,
                                    size: 16,
                                    color: tint,
                                  ),
                                ),
                                const SizedBox(width: 11),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        skill.name,
                                        textDirection: textDirectionFor(
                                            context, skill.name),
                                        textAlign: rtlAlignedStart(
                                            context, skill.name),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: AppTypography.body,
                                          fontWeight: selected
                                              ? FontWeight.w700
                                              : FontWeight.w600,
                                          color: context.onSurface,
                                          height: 1.3,
                                        ),
                                      ),
                                      if (preview != null) ...[
                                        const SizedBox(height: 3),
                                        Text(
                                          preview,
                                          textDirection: textDirectionFor(
                                              context, preview),
                                          textAlign:
                                              rtlAlignedStart(context, preview),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: AppTypography.label,
                                            color: context.mutedText,
                                            height: 1.35,
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                                if (widget.showTrailingArrow &&
                                    (selected || _hovered)) ...[
                                  const SizedBox(width: 6),
                                  DirIcon(
                                    Icons.chevron_right_rounded,
                                    size: 16,
                                    color: selected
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
              ),
            ),
          ),
        ),
      ),
    );
  }
}
