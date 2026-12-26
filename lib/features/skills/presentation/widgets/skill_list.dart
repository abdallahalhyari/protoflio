import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_proof_links.dart';
import 'package:profile/features/skills/domain/entities/skill.dart';
import 'package:profile/features/skills/presentation/utils/skill_category_labels.dart';
import 'package:profile/features/skills/presentation/widgets/skill_stack_index.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/utils/bidi.dart';
import 'package:profile/shared/widgets/detail_disclosure.dart';
import 'package:profile/shared/widgets/editorial_chip.dart';
import 'package:profile/shared/widgets/specular_spotlight.dart';

/// Skill domains rendered as a 2-column Bento Capability Matrix on desktop
/// (so every domain plate is immediately scannable without a redundant left
/// rail) and a single-column stack on mobile/compact screens.
class SkillList extends StatelessWidget {
  const SkillList({
    super.key,
    required this.skills,
    required this.isDesktop,
    this.order = const [],
    this.groupKeys = const {},
  });

  final List<Skill> skills;
  final bool isDesktop;

  /// Group order (categories); groups not listed follow in data order.
  final List<String> order;

  /// Keys placed on each group's card so a jump bar can scroll to it.
  final Map<String, GlobalKey> groupKeys;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    // Group by category, keeping the order skills first appear in.
    final unordered = <String, List<Skill>>{};
    for (final s in skills) {
      unordered.putIfAbsent(s.category, () => []).add(s);
    }
    final groups = <String, List<Skill>>{
      for (final c in order)
        if (unordered.containsKey(c)) c: unordered[c]!,
      for (final e in unordered.entries)
        if (!order.contains(e.key)) e.key: e.value,
    };
    final showHeadings = groups.length > 1;
    final entries = groups.entries.toList(growable: false);

    Widget buildBentoPlate(int idx) {
      final entry = entries[idx];
      return _DomainBentoPlate(
        key: groupKeys[entry.key],
        index: idx,
        category: entry.key,
        title: skillCategoryLabel(l10n, entry.key),
        skills: entry.value,
        showHeading: showHeadings,
        isDesktop: isDesktop,
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final useBentoGrid = isDesktop &&
            entries.length > 1 &&
            constraints.maxWidth >= 760 &&
            MediaQuery.textScalerOf(context).scale(16) <= 22;

        if (!useBentoGrid) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var idx = 0; idx < entries.length; idx++) ...[
                if (idx > 0) const SizedBox(height: AppSpacing.lg),
                buildBentoPlate(idx),
              ],
            ],
          );
        }

        // Pair domains into balanced 2-column Bento rows:
        // Row 1: Mobile (6) | Architecture (5)
        // Row 2: Security (3) | Cloud (3)
        // Row 3: Domain (2) | Languages (1)
        final rows = <Widget>[];
        for (var i = 0; i < entries.length; i += 2) {
          if (i > 0) rows.add(const SizedBox(height: AppSpacing.lg));
          final hasSecond = i + 1 < entries.length;
          rows.add(
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: buildBentoPlate(i)),
                  const SizedBox(width: AppSpacing.lg),
                  Expanded(
                    child: hasSecond
                        ? buildBentoPlate(i + 1)
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: rows,
        );
      },
    );
  }
}

class _DomainBentoPlate extends StatelessWidget {
  const _DomainBentoPlate({
    super.key,
    required this.index,
    required this.category,
    required this.title,
    required this.skills,
    required this.showHeading,
    required this.isDesktop,
  });

  final int index;
  final String category;
  final String title;
  final List<Skill> skills;
  final bool showHeading;
  final bool isDesktop;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final isPrimaryPair = index < 2;
    final domainIcon = SkillStackIndex.iconForCategory(category);
    final medallionColor =
        isPrimaryPair ? context.accentText : context.sequenceLine;
    final numLabel = (index + 1).toString().padLeft(2, '0');

    return SpecularSpotlight(
      tint: isPrimaryPair ? context.accentText : context.sequenceLine,
      child: Container(
        padding: EdgeInsets.all(isDesktop ? AppSpacing.lg : AppSpacing.md),
        decoration: BoxDecoration(
          color: context.cardGlass,
          gradient: isDark
              ? const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [AppColors.darkCardHover, AppColors.darkCard],
                  stops: [0.0, 0.48],
                )
              : null,
          borderRadius: BorderRadius.circular(AppRadius.container),
          border: Border.all(color: context.glassBorder),
          boxShadow:
              isDark ? AppElevation.floating(true) : AppElevation.subtle(false),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (showHeading)
              Container(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                margin: const EdgeInsets.only(bottom: AppSpacing.xs),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: context.divider),
                  ),
                ),
                child: Semantics(
                  header: true,
                  child: Row(
                    children: [
                      ExcludeSemantics(
                        child: Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            color: medallionColor.withValues(
                              alpha: isDark ? 0.14 : 0.10,
                            ),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: medallionColor.withValues(
                                alpha: isDark ? 0.34 : 0.24,
                              ),
                            ),
                          ),
                          alignment: Alignment.center,
                          child: Icon(
                            domainIcon,
                            size: 16,
                            color: medallionColor,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.smd),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ExcludeSemantics(
                              child: Text(
                                numLabel,
                                style: TextStyle(
                                  fontFamily: AppTypography.monoFont,
                                  fontSize: AppTypography.label - 1,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1.0,
                                  color: context.accentText,
                                  fontFeatures: const [
                                    FontFeature.tabularFigures(),
                                  ],
                                ),
                              ),
                            ),
                            Text(
                              title,
                              style: TextStyle(
                                fontFamily:
                                    AppTypography.headingFamily(rtl: rtl),
                                fontSize: rtl ? AppTypography.title : 26,
                                fontWeight:
                                    rtl ? FontWeight.w500 : FontWeight.w400,
                                letterSpacing: rtl ? 0 : -0.35,
                                height: 1.12,
                                color: context.onSurface,
                              ),
                            ),
                          ],
                        ),
                      ),
                      ExcludeSemantics(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: context.tonalSurface,
                            borderRadius: BorderRadius.circular(
                              AppRadius.control - 2,
                            ),
                            border: Border.all(color: context.glassBorder),
                          ),
                          child: Text(
                            '${skills.length}',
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
                      ),
                    ],
                  ),
                ),
              ),
            for (var i = 0; i < skills.length; i++)
              KeyedSubtree(
                key: ValueKey(skills[i].name),
                child: _SkillRow(
                  skill: skills[i],
                  showDivider: i < skills.length - 1,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _SkillRow extends StatefulWidget {
  const _SkillRow({required this.skill, this.showDivider = true});

  final Skill skill;
  final bool showDivider;

  @override
  State<_SkillRow> createState() => _SkillRowState();
}

class _SkillRowState extends State<_SkillRow> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final skill = widget.skill;
    final reduce = AppMedia.reduceMotion(context);
    final isDark = context.isDarkMode;
    final tagPreview =
        skill.tags.isNotEmpty ? skill.tags.take(2).join(' · ') : null;

    return MouseRegion(
      onEnter: (e) {
        if (e.kind == PointerDeviceKind.mouse) {
          setState(() => _hovered = true);
        }
      },
      onExit: (_) {
        if (_hovered) setState(() => _hovered = false);
      },
      child: Container(
        decoration: widget.showDivider
            ? BoxDecoration(
                border: Border(bottom: BorderSide(color: context.divider)),
              )
            : null,
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: AnimatedContainer(
          duration: reduce ? Duration.zero : AppMotion.snap,
          curve: AppMotion.easeOutSnappy,
          decoration: BoxDecoration(
            color: _hovered ? context.tonalSurface : Colors.transparent,
            borderRadius: BorderRadius.circular(AppRadius.control),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: 2,
          ),
          child: DetailDisclosure(
            primary: true,
            label: skill.name,
            subtitle: tagPreview,
            leading: ExcludeSemantics(
              child: AnimatedContainer(
                duration: reduce ? Duration.zero : AppMotion.snap,
                curve: AppMotion.easeOutSnappy,
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: _hovered
                      ? context.accentText
                          .withValues(alpha: isDark ? 0.14 : 0.10)
                      : context.tonalSurface,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: _hovered
                        ? context.accentText
                            .withValues(alpha: isDark ? 0.38 : 0.30)
                        : context.divider,
                  ),
                ),
                alignment: Alignment.center,
                child: Icon(
                  skill.icon,
                  size: 16,
                  color: _hovered ? context.accentText : context.sequenceLine,
                ),
              ),
            ),
            children: [
              const SizedBox(height: AppSpacing.xs),
              IntrinsicHeight(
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
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            skill.provenIn,
                            textDirection:
                                textDirectionFor(context, skill.provenIn),
                            textAlign: rtlAlignedStart(context, skill.provenIn),
                            style: TextStyle(
                              color: context.onSurface,
                              fontSize: AppTypography.body,
                              fontWeight: FontWeight.w600,
                              height: 1.4,
                            ),
                          ),
                          if (resolveCaseStudyProofs(skill.provenIn)
                              .isNotEmpty) ...[
                            const SizedBox(height: AppSpacing.sm),
                            CaseStudyProofLinks(
                              source: skill.provenIn,
                              origin: 'skills_list',
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                skill.description,
                textDirection: textDirectionFor(context, skill.description),
                textAlign: rtlAlignedStart(context, skill.description),
                style: TextStyle(
                  fontSize: AppTypography.body,
                  height: 1.55,
                  color: context.mutedText,
                ),
              ),
              const SizedBox(height: AppSpacing.smd),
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
          ),
        ),
      ),
    );
  }
}
