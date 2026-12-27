import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_proof_links.dart';
import 'package:profile/features/skills/domain/entities/skill.dart';
import 'package:profile/features/skills/presentation/utils/skill_category_labels.dart';
import 'package:profile/features/skills/presentation/widgets/skill_stack_index.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/utils/bidi.dart';
import 'package:profile/shared/utils/grid_math.dart';
import 'package:profile/shared/widgets/directional_icon.dart';
import 'package:profile/shared/widgets/edge_fade_scroller.dart';
import 'package:profile/shared/widgets/editorial_chip.dart';
import 'package:profile/shared/widgets/specular_spotlight.dart';

/// Interactive Capability Spotlight for the Skills page:
///   - Top: horizontal domain filter pills (`All` + 6 engineering domains)
///   - Left (desktop): scannable 2-column clickable skill tiles (zero accordions)
///   - Right (desktop): pinned Evidence Dossier displaying the selected skill's
///     `Proven in` proof plate, narrative description, and stack tags.
///   - Mobile/compact: domain filter strip, active Evidence Dossier on top,
///     and compact tappable skill chips right below.
class SkillsSpotlightStudio extends StatefulWidget {
  const SkillsSpotlightStudio({
    super.key,
    required this.skills,
    required this.selectedCategory,
    required this.categoryCounts,
    required this.totalCount,
    required this.onSelectCategory,
    required this.isDesktop,
    required this.isContinuousMobile,
  });

  final List<Skill> skills;
  final String selectedCategory;
  final Map<String, int> categoryCounts;
  final int totalCount;
  final ValueChanged<String> onSelectCategory;
  final bool isDesktop;
  final bool isContinuousMobile;

  @override
  State<SkillsSpotlightStudio> createState() => _SkillsSpotlightStudioState();
}

class _SkillsSpotlightStudioState extends State<SkillsSpotlightStudio> {
  String? _selectedSkillName;
  bool _instantSwitch = false;

  List<Skill> get _orderedSkills {
    final unordered = <String, List<Skill>>{};
    for (final s in widget.skills) {
      unordered.putIfAbsent(s.category, () => []).add(s);
    }
    return [
      for (final c in kSkillStackOrder)
        if (unordered.containsKey(c)) ...unordered[c]!,
      for (final e in unordered.entries)
        if (!kSkillStackOrder.contains(e.key)) ...e.value,
    ];
  }

  void _selectSkill(Skill skill, {bool keyboard = false}) {
    if (_selectedSkillName == skill.name) return;
    final isKeyboard =
        keyboard || HardwareKeyboard.instance.logicalKeysPressed.isNotEmpty;
    SoundService.instance.playSelection();
    setState(() {
      _instantSwitch = isKeyboard;
      _selectedSkillName = skill.name;
    });
  }

  @override
  Widget build(BuildContext context) {
    final ordered = _orderedSkills;
    if (ordered.isEmpty) return const SizedBox.shrink();

    final selectedIndex =
        ordered.indexWhere((s) => s.name == _selectedSkillName);
    final activeIndex = selectedIndex >= 0 ? selectedIndex : 0;
    final activeSkill = ordered[activeIndex];
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    void stepSkill(int delta, {bool keyboard = false}) {
      final next = (activeIndex + delta + ordered.length) % ordered.length;
      _selectSkill(ordered[next], keyboard: keyboard);
    }

    final categories = [
      'ALL',
      for (final c in kSkillStackOrder)
        if ((widget.categoryCounts[c] ?? 0) > 0) c,
    ];

    final filterBar = _DomainFilterBar(
      categories: categories,
      selectedCategory: widget.selectedCategory,
      counts: widget.categoryCounts,
      totalCount: widget.totalCount,
      onSelect: (category) {
        SoundService.instance.playSelection();
        widget.onSelectCategory(category);
      },
    );

    final dossier = _SkillEvidenceDossier(
      skill: activeSkill,
      index: activeIndex,
      total: ordered.length,
      isDesktop: widget.isDesktop,
      instantSwitch: _instantSwitch,
      onPrevious: ordered.length > 1 ? () => stepSkill(-1) : null,
      onNext: ordered.length > 1 ? () => stepSkill(1) : null,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 60) return const SizedBox.shrink();
        final useSplit = widget.isDesktop &&
            !widget.isContinuousMobile &&
            constraints.maxWidth >= 820 &&
            MediaQuery.textScalerOf(context).scale(16) <= 22;

        final Widget body;
        if (!useSplit) {
          body = Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              filterBar,
              const SizedBox(height: AppSpacing.md),
              dossier,
              const SizedBox(height: AppSpacing.md),
              _CapabilityTileGrid(
                skills: ordered,
                activeSkillName: activeSkill.name,
                showGroupHeaders: widget.selectedCategory == 'ALL',
                isDesktop: false,
                onSelect: _selectSkill,
              ),
              if (!widget.isContinuousMobile)
                const SizedBox(height: AppSpacing.lg),
            ],
          );
        } else {
          // Desktop: filter bar above, full-height 2-column capability grid on
          // the left beside the Evidence Dossier on the right — letting the
          // outer AppScreenShell scroll the entire viewport smoothly.
          body = Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              filterBar,
              const SizedBox(height: AppSpacing.lg),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 7,
                    child: _CapabilityTileGrid(
                      skills: ordered,
                      activeSkillName: activeSkill.name,
                      showGroupHeaders: widget.selectedCategory == 'ALL',
                      isDesktop: true,
                      onSelect: _selectSkill,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xl),
                  Expanded(
                    flex: 5,
                    child: dossier,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
            ],
          );
        }

        return Focus(
          canRequestFocus: false,
          onKeyEvent: (_, event) {
            if (event is! KeyDownEvent) return KeyEventResult.ignored;
            if (ordered.length <= 1) return KeyEventResult.ignored;
            final primaryFocus = FocusManager.instance.primaryFocus;
            if (primaryFocus?.context?.widget is EditableText) {
              return KeyEventResult.ignored;
            }
            final k = event.logicalKey;
            if (k == LogicalKeyboardKey.arrowRight) {
              stepSkill(isRtl ? -1 : 1, keyboard: true);
              return KeyEventResult.handled;
            }
            if (k == LogicalKeyboardKey.arrowLeft) {
              stepSkill(isRtl ? 1 : -1, keyboard: true);
              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
          child: body,
        );
      },
    );
  }
}

class _DomainFilterBar extends StatelessWidget {
  const _DomainFilterBar({
    required this.categories,
    required this.selectedCategory,
    required this.counts,
    required this.totalCount,
    required this.onSelect,
  });

  final List<String> categories;
  final String selectedCategory;
  final Map<String, int> counts;
  final int totalCount;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: context.cardGlass,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(color: context.glassBorder),
        boxShadow: AppElevation.subtle(context.isDarkMode),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final pills = [
            for (final category in categories)
              _DomainFilterPill(
                label: category == 'ALL'
                    ? l10n.skillCatAll
                    : skillCategoryLabel(l10n, category),
                icon: category == 'ALL'
                    ? Icons.grid_view_rounded
                    : SkillStackIndex.iconForCategory(category),
                count: category == 'ALL' ? totalCount : (counts[category] ?? 0),
                active: selectedCategory == category,
                onTap: () => onSelect(category),
              ),
          ];
          if (constraints.maxWidth >= 560) {
            return Wrap(
              spacing: 2,
              runSpacing: 4,
              children: pills,
            );
          }
          return EdgeFadeScroller(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (var i = 0; i < pills.length; i++) ...[
                  if (i > 0) const SizedBox(width: 4),
                  pills[i],
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}

class _DomainFilterPill extends StatefulWidget {
  const _DomainFilterPill({
    required this.label,
    required this.icon,
    required this.count,
    required this.active,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final int count;
  final bool active;
  final VoidCallback onTap;

  @override
  State<_DomainFilterPill> createState() => _DomainFilterPillState();
}

class _DomainFilterPillState extends State<_DomainFilterPill> {
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final reduce = AppMedia.reduceMotion(context);
    final active = widget.active;

    return Semantics(
      button: true,
      selected: active,
      label: '${widget.label}, ${widget.count}',
      excludeSemantics: true,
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
          scale: !reduce && _pressed ? 0.97 : 1.0,
          duration: reduce
              ? Duration.zero
              : (_pressed ? AppMotion.micro : AppMotion.xs),
          curve: AppMotion.easeOutSnappy,
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              borderRadius: BorderRadius.circular(AppRadius.control),
              hoverColor: Colors.transparent,
              onTapDown: (_) => setState(() => _pressed = true),
              onTapUp: (_) => setState(() => _pressed = false),
              onTapCancel: () => setState(() => _pressed = false),
              onTap: widget.onTap,
              child: AnimatedContainer(
                duration: reduce ? Duration.zero : AppMotion.snap,
                curve: AppMotion.easeOutSnappy,
                constraints: const BoxConstraints(minHeight: 44),
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: active
                      ? (isDark
                          ? AppColors.darkCardHover
                          : context.tonalSurface)
                      : (_hovered ? context.tonalSurface : Colors.transparent),
                  borderRadius: BorderRadius.circular(AppRadius.control),
                  border: Border.all(
                    color: active
                        ? context.accentText
                            .withValues(alpha: isDark ? 0.45 : 0.36)
                        : Colors.transparent,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      widget.icon,
                      size: 13,
                      color: active
                          ? context.accentText
                          : (_hovered
                              ? context.onSurface
                              : context.sequenceLine),
                    ),
                    const SizedBox(width: 5),
                    Flexible(
                      child: Text(
                        widget.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: AppTypography.caption,
                          fontWeight:
                              active ? FontWeight.w700 : FontWeight.w500,
                          color: active
                              ? context.onSurface
                              : (_hovered
                                  ? context.onSurface
                                  : context.mutedText),
                        ),
                      ),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      '${widget.count}',
                      style: TextStyle(
                        fontFamily: AppTypography.monoFont,
                        fontSize: AppTypography.label,
                        fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                        color: active ? context.accentText : context.subtleText,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CapabilityTileGrid extends StatelessWidget {
  const _CapabilityTileGrid({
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

class _SkillEvidenceDossier extends StatelessWidget {
  const _SkillEvidenceDossier({
    required this.skill,
    required this.index,
    required this.total,
    required this.isDesktop,
    this.instantSwitch = false,
    this.onPrevious,
    this.onNext,
  });

  final Skill skill;
  final int index;
  final int total;
  final bool isDesktop;
  final bool instantSwitch;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = context.isDarkMode;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final reduce = AppMedia.reduceMotion(context);
    final counter = ltrAlways(
      context,
      '${(index + 1).toString().padLeft(2, '0')} / '
      '${total.toString().padLeft(2, '0')}',
    );

    return SpecularSpotlight(
      child: Container(
        key: const Key('skill_evidence_dossier'),
        padding: EdgeInsets.all(isDesktop ? AppSpacing.lg : AppSpacing.md),
        decoration: BoxDecoration(
          color: context.cardGlass,
          gradient: isDark
              ? const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [AppColors.darkCardHover, AppColors.darkCard],
                  stops: [0.0, 0.5],
                )
              : null,
          borderRadius: BorderRadius.circular(AppRadius.container),
          border: Border.all(color: context.glassBorder),
          boxShadow:
              isDark ? AppElevation.floating(true) : AppElevation.subtle(false),
        ),
        child: AnimatedSwitcher(
          duration: instantSwitch
              ? Duration.zero
              : (reduce ? AppMotion.reducedFade : AppMotion.snap),
          switchInCurve: AppMotion.easeOutSnappy,
          switchOutCurve: AppMotion.easeOutSnappy,
          child: Column(
            key: ValueKey(skill.name),
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: double.infinity,
                child: Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: context.accentText
                                .withValues(alpha: isDark ? 0.14 : 0.10),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: context.accentText
                                  .withValues(alpha: isDark ? 0.40 : 0.30),
                            ),
                          ),
                          alignment: Alignment.center,
                          child: Icon(
                            skill.icon,
                            size: 20,
                            color: context.accentText,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.smd),
                        Flexible(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: context.sequenceLine
                                  .withValues(alpha: isDark ? 0.12 : 0.08),
                              borderRadius:
                                  BorderRadius.circular(AppRadius.control - 2),
                              border: Border.all(
                                color: context.sequenceLine
                                    .withValues(alpha: isDark ? 0.28 : 0.20),
                              ),
                            ),
                            child: Text(
                              skillCategoryLabel(l10n, skill.category),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontFamily: AppTypography.monoFont,
                                fontSize: AppTypography.label,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.4,
                                color: context.sequenceLine,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Wrap(
                      spacing: AppSpacing.xs + 2,
                      runSpacing: AppSpacing.xs,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsetsDirectional.only(end: 2),
                          child: Text(
                            counter,
                            style: TextStyle(
                              fontFamily: AppTypography.monoFont,
                              fontSize: AppTypography.label,
                              fontWeight: FontWeight.w600,
                              color: context.mutedText,
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                            ),
                          ),
                        ),
                        if (onPrevious != null && onNext != null) ...[
                          _DossierStepButton(
                            tooltip: l10n.previousSection,
                            icon: Icons.arrow_back_rounded,
                            onPressed: onPrevious!,
                          ),
                          _DossierStepButton(
                            tooltip: l10n.nextSection,
                            icon: Icons.arrow_forward_rounded,
                            onPressed: onNext!,
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Semantics(
                header: true,
                child: Text(
                  skill.name,
                  textDirection: textDirectionFor(context, skill.name),
                  textAlign: rtlAlignedStart(context, skill.name),
                  style: TextStyle(
                    fontFamily: AppTypography.headingFamily(rtl: rtl),
                    fontSize: rtl
                        ? AppTypography.heading
                        : (isDesktop
                            ? AppTypography.heading + 4
                            : AppTypography.title + 6),
                    fontWeight: rtl ? FontWeight.w600 : FontWeight.w400,
                    letterSpacing: 0,
                    height: 1.15,
                    color: context.onSurface,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.smd),
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.darkSurface.withValues(alpha: 0.72)
                      : AppColors.paper.withValues(alpha: 0.85),
                  borderRadius: BorderRadius.circular(AppRadius.control),
                  border: Border.all(color: context.divider),
                ),
                child: IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        width: 2.5,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(AppRadius.xxs),
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              context.sequenceLine,
                              context.sequenceLine.withValues(alpha: 0.25),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm + 2),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              l10n.skillProvenInLabel,
                              style: TextStyle(
                                fontFamily: AppTypography.monoFont,
                                fontSize: AppTypography.label,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.6,
                                color: context.sequenceLine,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              skill.provenIn,
                              textDirection:
                                  textDirectionFor(context, skill.provenIn),
                              textAlign:
                                  rtlAlignedStart(context, skill.provenIn),
                              style: TextStyle(
                                color: context.onSurface,
                                fontSize: AppTypography.body,
                                fontWeight: FontWeight.w600,
                                height: 1.48,
                              ),
                            ),
                            if (resolveCaseStudyProofs(skill.provenIn)
                                .isNotEmpty) ...[
                              const SizedBox(height: AppSpacing.sm),
                              CaseStudyProofLinks(
                                source: skill.provenIn,
                                origin: 'skills_dossier',
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                skill.description,
                textDirection: textDirectionFor(context, skill.description),
                textAlign: rtlAlignedStart(context, skill.description),
                style: TextStyle(
                  fontSize: AppTypography.lead,
                  height: 1.62,
                  color: context.onSurface.withValues(
                    alpha: isDark ? 0.90 : 0.86,
                  ),
                ),
              ),
              if (skill.tags.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.md),
                Divider(height: 1, color: context.divider),
                const SizedBox(height: AppSpacing.md),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final tag in skill.tags)
                      EditorialChip(
                        label: tag,
                        tone: ChipTone.neutral,
                        variant: ChipVariant.outline,
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _DossierStepButton extends StatefulWidget {
  const _DossierStepButton({
    required this.tooltip,
    required this.icon,
    required this.onPressed,
  });

  final String tooltip;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  State<_DossierStepButton> createState() => _DossierStepButtonState();
}

class _DossierStepButtonState extends State<_DossierStepButton> {
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final reduce = AppMedia.reduceMotion(context);
    return Tooltip(
      message: widget.tooltip,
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
          scale: !reduce && _pressed ? 0.96 : 1.0,
          duration: reduce
              ? Duration.zero
              : (_pressed ? AppMotion.micro : AppMotion.xs),
          curve: AppMotion.easeOutSnappy,
          child: Material(
            color: _hovered ? context.tonalSurfaceHover : context.tonalSurface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.control),
              side: BorderSide(
                color: _hovered
                    ? context.accentText.withValues(alpha: 0.45)
                    : context.glassBorderStrong,
              ),
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: widget.onPressed,
              onTapDown: (_) => setState(() => _pressed = true),
              onTapUp: (_) => setState(() => _pressed = false),
              onTapCancel: () => setState(() => _pressed = false),
              hoverColor: Colors.transparent,
              child: SizedBox(
                width: 44,
                height: 44,
                child: Center(
                  child: DirIcon(
                    widget.icon,
                    size: 17,
                    color: _hovered ? context.accentText : context.onSurface,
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
