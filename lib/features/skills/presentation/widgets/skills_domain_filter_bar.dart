import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/skills/presentation/utils/skill_category_labels.dart';
import 'package:profile/features/skills/presentation/widgets/skill_stack_index.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/edge_fade_scroller.dart';

/// Horizontal engineering domain filter strip (`All` + 6 categories) with
/// tactile pill selection and automatic horizontal scroll fade on narrow screens.
class SkillsDomainFilterBar extends StatelessWidget {
  const SkillsDomainFilterBar({
    super.key,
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
