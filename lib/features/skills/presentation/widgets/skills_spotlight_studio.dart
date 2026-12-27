import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/skills/domain/entities/skill.dart';
import 'package:profile/features/skills/presentation/widgets/skill_stack_index.dart';
import 'package:profile/features/skills/presentation/widgets/skills_domain_filter_bar.dart';
import 'package:profile/features/skills/presentation/widgets/skills_evidence_dossier.dart';
import 'package:profile/features/skills/presentation/widgets/skills_tile_grid.dart';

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

    final filterBar = SkillsDomainFilterBar(
      categories: categories,
      selectedCategory: widget.selectedCategory,
      counts: widget.categoryCounts,
      totalCount: widget.totalCount,
      onSelect: (category) {
        SoundService.instance.playSelection();
        widget.onSelectCategory(category);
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

        final Widget body;
        if (!useSplit) {
          body = Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              filterBar,
              const SizedBox(height: AppSpacing.md),
              dossier,
              const SizedBox(height: AppSpacing.md),
              SkillsTileGrid(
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
                    child: SkillsTileGrid(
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
