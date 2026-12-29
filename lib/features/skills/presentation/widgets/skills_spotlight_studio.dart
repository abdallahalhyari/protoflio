import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/skills/domain/entities/skill.dart';
import 'package:profile/features/skills/presentation/widgets/skill_stack_index.dart';
import 'package:profile/features/skills/presentation/utils/skill_category_labels.dart';
import 'package:profile/features/skills/presentation/widgets/skills_domain_filter_bar.dart';
import 'package:profile/features/skills/presentation/widgets/skills_evidence_dossier.dart';
import 'package:profile/features/skills/presentation/widgets/skills_tile_grid.dart';

/// Start with six common tasks. All skills and category links use the full list.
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
  bool _browseAll = false;
  final _example = GlobalKey();

  @override
  void didUpdateWidget(SkillsSpotlightStudio oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedCategory != oldWidget.selectedCategory) {
      _selectedSkillName = null;
      if (widget.selectedCategory != 'ALL') _browseAll = false;
    }
  }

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
    final all = _orderedSkills;
    if (all.isEmpty) return const SizedBox.shrink();
    final byName = {for (final skill in all) skill.name: skill};
    final core = [
      for (final name in coreSkillNames)
        if (byName[name] case final skill?) skill
    ];
    final canHighlight = core.isNotEmpty &&
        widget.skills.length == widget.totalCount &&
        core.length < all.length;
    final featured =
        canHighlight && !_browseAll && widget.selectedCategory == 'ALL';
    final ordered = featured ? core : all;
    final selectedIndex =
        ordered.indexWhere((s) => s.name == _selectedSkillName);
    final activeIndex = selectedIndex >= 0 ? selectedIndex : 0;
    final activeSkill = ordered[activeIndex];
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    void stepSkill(int delta, {bool keyboard = false}) {
      final next = (activeIndex + delta + ordered.length) % ordered.length;
      _selectSkill(ordered[next], keyboard: keyboard);
    }

    const primary = SkillsDomainFilterBar.primary;
    final selector = SkillsDomainFilterBar(
      group: featured ? primary : widget.selectedCategory,
      showCore: widget.totalCount > coreSkillNames.length || canHighlight,
      counts: widget.categoryCounts,
      onSelect: (next) {
        SoundService.instance.playSelection();
        setState(() {
          _browseAll = next == 'ALL';
          _selectedSkillName = null;
        });
        widget.onSelectCategory(next == primary ? 'ALL' : next);
      },
    );

    final dossier = SkillsEvidenceDossier(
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

        final list = Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            selector,
            const SizedBox(height: AppSpacing.smd),
            SkillsTileGrid(
              skills: ordered,
              activeSkillName: activeSkill.name,
              showGroupHeaders: !featured && widget.selectedCategory == 'ALL',
              isDesktop: useSplit,
              onSelect: (skill) {
                _selectSkill(skill);
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  final selected = _example.currentContext;
                  if (selected == null || !selected.mounted) return;
                  Scrollable.ensureVisible(selected,
                      alignmentPolicy: useSplit
                          ? ScrollPositionAlignmentPolicy.keepVisibleAtStart
                          : ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
                      duration:
                          AppMedia.reduceMotion(selected) || _instantSwitch
                              ? Duration.zero
                              : AppMotion.snap,
                      curve: AppMotion.easeOutSnappy);
                });
              },
            ),
          ],
        );
        final example = KeyedSubtree(key: _example, child: dossier);
        final Widget body = useSplit
            ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(flex: 4, child: list),
                const SizedBox(width: AppSpacing.xl),
                Expanded(flex: 7, child: example),
              ])
            : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                list,
                const SizedBox(height: AppSpacing.md),
                example,
              ]);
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
