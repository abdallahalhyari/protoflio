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

  static IconData _iconForCategory(String category) {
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
                icon: _iconForCategory(g),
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
        for (var i = 0; i < groups.length; i++)
          _VerticalSkillRailItem(
            label: skillCategoryLabel(l10n, groups[i]),
            icon: _iconForCategory(groups[i]),
            count: counts[groups[i]] ?? 0,
            active: groups[i] == active,
            depth: groups.length < 2 ? 1 : i / (groups.length - 1),
            first: i == 0,
            last: i == groups.length - 1,
            onTap: () => tap(groups[i]),
          ),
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
              borderRadius: BorderRadius.circular(AppRadius.smd),
              onTapDown: (_) => setState(() => _pressed = true),
              onTapUp: (_) => setState(() => _pressed = false),
              onTapCancel: () => setState(() => _pressed = false),
              onTap: widget.onTap,
              child: AnimatedContainer(
                duration: reduceMotion ? Duration.zero : AppMotion.snap,
                curve: AppMotion.easeOutSnappy,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                decoration: BoxDecoration(
                  color: active ? scheme.primary : context.tonalSurface,
                  borderRadius: BorderRadius.circular(AppRadius.smd),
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
    required this.label,
    required this.icon,
    required this.count,
    required this.active,
    required this.depth,
    required this.first,
    required this.last,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final int count;
  final bool active;
  final double depth;
  final bool first;
  final bool last;
  final VoidCallback onTap;

  @override
  State<_VerticalSkillRailItem> createState() => _VerticalSkillRailItemState();
}

class _VerticalSkillRailItemState extends State<_VerticalSkillRailItem> {
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final gold = context.accentText;
    final rule = context.glassBorderStrong;
    final reduceMotion = AppMedia.reduceMotion(context);
    final active = widget.active;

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
          child: InkWell(
            borderRadius: BorderRadius.circular(AppRadius.sm),
            onTapDown: (_) => setState(() => _pressed = true),
            onTapUp: (_) => setState(() => _pressed = false),
            onTapCancel: () => setState(() => _pressed = false),
            onTap: widget.onTap,
            child: AnimatedContainer(
              duration: reduceMotion ? Duration.zero : AppMotion.snap,
              curve: AppMotion.easeOutSnappy,
              decoration: BoxDecoration(
                color: active
                    ? gold.withValues(alpha: isDark ? 0.08 : 0.05)
                    : (_hovered ? context.tonalSurface : Colors.transparent),
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      width: 22,
                      child: CustomPaint(
                        painter: _RailPainter(
                          depth: widget.depth,
                          first: widget.first,
                          last: widget.last,
                          on: active,
                          rule: rule,
                          gold: gold,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 4),
                        child: Row(
                          children: [
                            Expanded(
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    widget.icon,
                                    size: 15,
                                    color: active ? gold : context.mutedText,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      widget.label,
                                      style: TextStyle(
                                        fontSize: AppTypography.body,
                                        height: 1.3,
                                        fontWeight: active
                                            ? FontWeight.w800
                                            : FontWeight.w600,
                                        color: active
                                            ? context.onSurface
                                            : context.mutedText,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '${widget.count}',
                              style: TextStyle(
                                fontSize: AppTypography.label,
                                fontWeight:
                                    active ? FontWeight.w700 : FontWeight.w500,
                                color: active ? gold : context.mutedText,
                                fontFeatures: const [
                                  FontFeature.tabularFigures()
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
    );
  }
}

class _RailPainter extends CustomPainter {
  _RailPainter({
    required this.depth,
    required this.first,
    required this.last,
    required this.on,
    required this.rule,
    required this.gold,
  });

  final double depth;
  final bool first;
  final bool last;
  final bool on;
  final Color rule;
  final Color gold;

  @override
  void paint(Canvas canvas, Size size) {
    const x = 6.0;
    final cy = size.height / 2;
    final tone = Color.lerp(rule, gold, depth)!;
    final line = Paint()
      ..strokeWidth = on ? 2.0 : 1.5
      ..color = on ? gold.withValues(alpha: 0.8) : tone;
    canvas.drawLine(
        Offset(x, first ? cy : 0), Offset(x, last ? cy : size.height), line);
    if (on) {
      // Crisp contact-plate outer ring without blur glow.
      canvas.drawCircle(
        Offset(x, cy),
        8.5,
        Paint()
          ..color = gold.withValues(alpha: 0.35)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
      );
    }
    canvas.drawCircle(
        Offset(x, cy), on ? 4.5 : 3.0, Paint()..color = on ? gold : tone);
  }

  @override
  bool shouldRepaint(_RailPainter old) =>
      old.depth != depth ||
      old.on != on ||
      old.rule != rule ||
      old.gold != gold;
}
