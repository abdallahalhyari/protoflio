import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/skills/presentation/utils/skill_category_labels.dart';
import 'package:profile/l10n/app_localizations.dart';

/// Order of the skill groups, core platforms first: the mobile & wearable
/// platforms, how the apps are structured, the security and protocol layer,
/// the backend services behind them, then the domains and languages around them.
const List<String> kSkillStackOrder = [
  'Mobile Systems',
  'Architecture & State',
  'Security & Protocols',
  'Cloud & Infrastructure',
  'Domain Expertise',
  'Languages & Comm',
];

/// The skill groups as one vertical path, the hero trace's vocabulary: the
/// line warms to gold going down, the current group is lit. Tapping a
/// group scrolls the list to it.
class SkillStackIndex extends StatelessWidget {
  const SkillStackIndex({
    super.key,
    required this.groups,
    required this.counts,
    required this.active,
    required this.onSelect,
    this.horizontal = false,
  });

  final List<String> groups;
  final Map<String, int> counts;
  final String? active;
  final ValueChanged<String> onSelect;

  /// Phones and tablets: a single scrolling row instead of the rail.
  final bool horizontal;

  static IconData iconForCategory(String category) {
    switch (category) {
      case 'Architecture & State':
        return Icons.layers_rounded;
      case 'Mobile Systems':
        return Icons.phone_android_rounded;
      case 'Security & Protocols':
        return Icons.security_rounded;
      case 'Cloud & Infrastructure':
        return Icons.cloud_queue_rounded;
      case 'Domain Expertise':
        return Icons.business_center_rounded;
      case 'Languages & Comm':
        return Icons.terminal_rounded;
      default:
        return Icons.category_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    void tap(String g) {
      SoundService.instance.playSelection();
      onSelect(g);
    }

    if (horizontal) {
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        child: Row(
          children: [
            for (final g in groups)
              _HorizontalSkillChip(
                label: skillCategoryLabel(l10n, g),
                icon: iconForCategory(g),
                count: counts[g] ?? 0,
                active: g == active,
                onTap: () => tap(g),
              ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < groups.length; i++) ...[
          if (i > 0 && groups[i] != active && groups[i - 1] != active)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Divider(height: 1, thickness: 1, color: context.divider),
            )
          else if (i > 0)
            const SizedBox(height: AppSpacing.xs),
          _VerticalSkillRailItem(
            indexLabel: (i + 1).toString().padLeft(2, '0'),
            label: skillCategoryLabel(l10n, groups[i]),
            icon: iconForCategory(groups[i]),
            count: counts[groups[i]] ?? 0,
            active: groups[i] == active,
            onTap: () => tap(groups[i]),
          ),
        ],
      ],
    );
  }
}

class _HorizontalSkillChip extends StatefulWidget {
  const _HorizontalSkillChip({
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
  State<_HorizontalSkillChip> createState() => _HorizontalSkillChipState();
}

class _HorizontalSkillChipState extends State<_HorizontalSkillChip> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final scheme = Theme.of(context).colorScheme;
    final reduceMotion = AppMedia.reduceMotion(context);
    final active = widget.active;

    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 8),
      child: Semantics(
        container: true,
        button: true,
        selected: active,
        label: '${widget.label}, ${widget.count}',
        excludeSemantics: true,
        child: AnimatedScale(
          scale: _pressed && !reduceMotion ? 0.96 : 1.0,
          duration: reduceMotion
              ? Duration.zero
              : (_pressed ? AppMotion.micro : AppMotion.xs),
          curve: AppMotion.easeOutSnappy,
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(AppRadius.control),
              onTapDown: (_) => setState(() => _pressed = true),
              onTapUp: (_) => setState(() => _pressed = false),
              onTapCancel: () => setState(() => _pressed = false),
              onTap: widget.onTap,
              child: AnimatedContainer(
                duration: reduceMotion ? Duration.zero : AppMotion.snap,
                curve: AppMotion.easeOutSnappy,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: active ? scheme.primary : context.tonalSurface,
                  borderRadius: BorderRadius.circular(AppRadius.control),
                  border: Border.all(
                    color: active ? scheme.primary : context.glassBorder,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      widget.icon,
                      size: 14,
                      color: active ? scheme.onPrimary : context.mutedText,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      widget.label,
                      style: TextStyle(
                        fontSize: AppTypography.label,
                        fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                        color: active ? scheme.onPrimary : context.onSurface,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 1),
                      decoration: BoxDecoration(
                        color: active
                            ? scheme.onPrimary.withValues(alpha: 0.16)
                            : (isDark
                                ? Colors.white.withValues(alpha: 0.08)
                                : AppColors.ink200),
                        borderRadius: BorderRadius.circular(AppRadius.chip),
                      ),
                      child: Text(
                        '${widget.count}',
                        style: TextStyle(
                          fontSize: AppTypography.label - 1,
                          fontWeight: FontWeight.w700,
                          color: active ? scheme.onPrimary : context.mutedText,
                          fontFeatures: const [FontFeature.tabularFigures()],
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
    );
  }
}

class _VerticalSkillRailItem extends StatefulWidget {
  const _VerticalSkillRailItem({
    required this.indexLabel,
    required this.label,
    required this.icon,
    required this.count,
    required this.active,
    required this.onTap,
  });

  final String indexLabel;
  final String label;
  final IconData icon;
  final int count;
  final bool active;
  final VoidCallback onTap;

  @override
  State<_VerticalSkillRailItem> createState() => _VerticalSkillRailItemState();
}

class _VerticalSkillRailItemState extends State<_VerticalSkillRailItem> {
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = context.isDarkMode;
    final gold = context.accentText;
    final reduceMotion = AppMedia.reduceMotion(context);
    final active = widget.active;

    final bgColor = active
        ? context.cardGlass
        : (_hovered ? context.tonalSurface : Colors.transparent);
    final borderColor = active
        ? scheme.primary.withValues(alpha: isDark ? 0.34 : 0.28)
        : Colors.transparent;

    return Semantics(
      container: true,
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
          scale: _pressed && !reduceMotion ? 0.98 : 1.0,
          duration: reduceMotion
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
                duration: reduceMotion ? Duration.zero : AppMotion.snap,
                curve: AppMotion.easeOutSnappy,
                constraints: const BoxConstraints(minHeight: 52),
                decoration: BoxDecoration(
                  color: bgColor,
                  gradient: active && isDark
                      ? const LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [AppColors.darkCardHover, AppColors.darkCard],
                        )
                      : null,
                  borderRadius: BorderRadius.circular(AppRadius.control),
                  border: Border.all(color: borderColor, width: 1.5),
                  boxShadow: active ? AppElevation.subtle(isDark) : null,
                ),
                clipBehavior: Clip.antiAlias,
                child: IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      AnimatedContainer(
                        duration: reduceMotion ? Duration.zero : AppMotion.snap,
                        width: 2.5,
                        color: active ? scheme.primary : Colors.transparent,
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
                              SizedBox(
                                width: 24,
                                child: Text(
                                  widget.indexLabel,
                                  style: TextStyle(
                                    fontFamily: AppTypography.monoFont,
                                    fontSize: AppTypography.label,
                                    fontWeight: FontWeight.w700,
                                    color: active ? gold : context.mutedText,
                                    fontFeatures: const [
                                      FontFeature.tabularFigures(),
                                    ],
                                  ),
                                ),
                              ),
                              Icon(
                                widget.icon,
                                size: 15,
                                color: active ? gold : context.sequenceLine,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  widget.label,
                                  style: TextStyle(
                                    fontSize: AppTypography.body,
                                    height: 1.3,
                                    fontWeight: active
                                        ? FontWeight.w700
                                        : FontWeight.w600,
                                    color: active
                                        ? context.onSurface
                                        : context.mutedText,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '${widget.count}',
                                style: TextStyle(
                                  fontFamily: AppTypography.monoFont,
                                  fontSize: AppTypography.label,
                                  fontWeight: active
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                  color: active ? gold : context.mutedText,
                                  fontFeatures: const [
                                    FontFeature.tabularFigures(),
                                  ],
                                ),
                              ),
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
    );
  }
}
