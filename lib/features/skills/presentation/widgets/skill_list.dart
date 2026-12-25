import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/skills/domain/entities/skill.dart';
import 'package:profile/features/skills/presentation/utils/skill_category_labels.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/utils/bidi.dart';
import 'package:profile/shared/widgets/detail_disclosure.dart';
import 'package:profile/shared/widgets/editorial_chip.dart';
import 'package:profile/shared/widgets/specular_spotlight.dart';

/// Skill names grouped by domain, with scannable inline tag previews and
/// full project evidence on demand.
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

  /// Keys placed on each group's heading so an index can scroll to it.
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

    final isDark = context.isDarkMode;
    final entries = groups.entries.toList(growable: false);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var idx = 0; idx < entries.length; idx++) ...[
          if (idx > 0) const SizedBox(height: AppSpacing.lg),
          SpecularSpotlight(
            tint: context.sequenceLine,
            child: Container(
              key: groupKeys[entries[idx].key],
              padding: EdgeInsets.all(
                isDesktop ? AppSpacing.lg : AppSpacing.md,
              ),
              decoration: BoxDecoration(
                color: context.cardGlass,
                gradient: isDark
                    ? const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [AppColors.darkCardHover, AppColors.darkCard],
                        stops: [0.0, 0.45],
                      )
                    : null,
                borderRadius: BorderRadius.circular(AppRadius.container),
                border: Border.all(color: context.glassBorder),
                boxShadow: isDark
                    ? AppElevation.floating(true)
                    : AppElevation.subtle(false),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (showHeadings)
                    Container(
                      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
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
                            Container(
                              width: 2.5,
                              height: 20,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    context.accentText,
                                    context.accentText.withValues(alpha: 0.25),
                                  ],
                                ),
                                borderRadius:
                                    BorderRadius.circular(AppRadius.xxs),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Expanded(
                              child: Text(
                                skillCategoryLabel(l10n, entries[idx].key),
                                style: TextStyle(
                                  fontFamily: AppTypography.headingFamily(
                                    rtl: Directionality.of(context) ==
                                        TextDirection.rtl,
                                  ),
                                  fontSize: Directionality.of(context) ==
                                          TextDirection.rtl
                                      ? AppTypography.title
                                      : 26,
                                  fontWeight: Directionality.of(context) ==
                                          TextDirection.rtl
                                      ? FontWeight.w500
                                      : FontWeight.w400,
                                  letterSpacing: Directionality.of(context) ==
                                          TextDirection.rtl
                                      ? 0
                                      : -0.35,
                                  height: 1.15,
                                  color: context.onSurface,
                                ),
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
                                  border:
                                      Border.all(color: context.glassBorder),
                                ),
                                child: Text(
                                  '${entries[idx].value.length}',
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
                  LayoutBuilder(builder: (context, c) {
                    if (c.maxWidth < 60) return const SizedBox.shrink();
                    final split = isDesktop &&
                        c.maxWidth >= 640 &&
                        MediaQuery.textScalerOf(context).scale(16) <= 22;
                    final width =
                        split ? (c.maxWidth - AppSpacing.xl) / 2 : c.maxWidth;
                    final groupSkills = entries[idx].value;
                    final lastRowStart = split
                        ? (groupSkills.length - 1) -
                            ((groupSkills.length - 1) % 2)
                        : groupSkills.length - 1;
                    return Wrap(
                      spacing: AppSpacing.xl,
                      runSpacing: 0,
                      children: [
                        for (var i = 0; i < groupSkills.length; i++)
                          SizedBox(
                            key: ValueKey(groupSkills[i].name),
                            width: width,
                            child: _SkillRow(
                              skill: groupSkills[i],
                              showDivider: i < lastRowStart,
                            ),
                          ),
                      ],
                    );
                  }),
                ],
              ),
            ),
          ),
        ],
      ],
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
                      child: Text(
                        ltrContent(context, skill.provenIn),
                        style: TextStyle(
                          color: context.onSurface,
                          fontSize: AppTypography.body,
                          fontWeight: FontWeight.w600,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                ltrContent(context, skill.description),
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
