import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/engineering/domain/entities/architecture_topic.dart';
import 'package:profile/features/engineering/presentation/utils/architecture_labels.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/utils/bidi.dart';
import 'package:profile/shared/widgets/directional_icon.dart';

/// Architecture topic selector: renders as a numbered Master-Detail vertical
/// index rail on desktop (matching the Work showcase template) and compact
/// wrapping pills on mobile / narrow screens.
class ArchitectureTopicTabs extends StatelessWidget {
  final List<ArchitectureTopic> topics;
  final int selectedIndex;
  final ValueChanged<int> onSelectTopic;

  /// When true (desktop Master-Detail template), renders a numbered vertical
  /// index rail with prev/next stepper matching the Work showcase rail.
  final bool vertical;

  const ArchitectureTopicTabs({
    super.key,
    required this.topics,
    required this.selectedIndex,
    required this.onSelectTopic,
    this.vertical = false,
  });

  @override
  Widget build(BuildContext context) {
    if (vertical) {
      final total = topics.length;
      final safe = selectedIndex.clamp(0, total - 1);
      final pos = ltrAlways(
        context,
        '${(safe + 1).toString().padLeft(2, '0')} / '
        '${total.toString().padLeft(2, '0')}',
      );
      final l10n = AppLocalizations.of(context)!;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (int i = 0; i < topics.length; i++) ...[
            if (i > 0) const SizedBox(height: AppSpacing.xs + 2),
            _ArchitectureRailRow(
              index: i,
              topic: topics[i],
              isSelected: safe == i,
              onTap: () => onSelectTopic(i),
            ),
          ],
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                child: Text(
                  pos,
                  style: TextStyle(
                    fontFamily: AppTypography.monoFont,
                    fontSize: AppTypography.caption,
                    fontWeight: FontWeight.w600,
                    color: context.mutedText,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ),
              _RailStepBtn(
                tooltip: l10n.previousSection,
                icon: Icons.arrow_back_rounded,
                onPressed: () => onSelectTopic((safe - 1 + total) % total),
              ),
              const SizedBox(width: AppSpacing.xs + 2),
              _RailStepBtn(
                tooltip: l10n.nextSection,
                icon: Icons.arrow_forward_rounded,
                onPressed: () => onSelectTopic((safe + 1) % total),
              ),
            ],
          ),
        ],
      );
    }

    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        for (int i = 0; i < topics.length; i++)
          _ArchitectureTabPill(
            index: i,
            topic: topics[i],
            isSelected: selectedIndex == i,
            onTap: () => onSelectTopic(i),
          ),
      ],
    );
  }
}

class _ArchitectureRailRow extends StatefulWidget {
  const _ArchitectureRailRow({
    required this.index,
    required this.topic,
    required this.isSelected,
    required this.onTap,
  });

  final int index;
  final ArchitectureTopic topic;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  State<_ArchitectureRailRow> createState() => _ArchitectureRailRowState();
}

class _ArchitectureRailRowState extends State<_ArchitectureRailRow> {
  bool _hovered = false;
  bool _focused = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final reduce = AppMedia.reduceMotion(context);
    final active = widget.isSelected;
    final label = architectureTopicLabel(
      AppLocalizations.of(context)!,
      widget.topic.title,
    );
    final numLabel = (widget.index + 1).toString().padLeft(2, '0');

    final bgColor = active
        ? context.cardGlass
        : (_hovered ? context.tonalSurface : Colors.transparent);
    final borderColor = _focused
        ? scheme.primary
        : (active
            ? scheme.primary.withValues(alpha: context.isDarkMode ? 0.34 : 0.28)
            : Colors.transparent);

    return Semantics(
      button: true,
      selected: active,
      label: label,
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
              onFocusChange: (f) => setState(() => _focused = f),
              onTapDown: (_) => setState(() => _pressed = true),
              onTapUp: (_) => setState(() => _pressed = false),
              onTapCancel: () => setState(() => _pressed = false),
              borderRadius: BorderRadius.circular(AppRadius.control),
              hoverColor: Colors.transparent,
              child: ExcludeSemantics(
                child: AnimatedContainer(
                  duration: reduce ? Duration.zero : AppMotion.snap,
                  curve: AppMotion.easeOutSnappy,
                  constraints: const BoxConstraints(minHeight: 54),
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(AppRadius.control),
                    border: Border.all(color: borderColor, width: 1.5),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AnimatedContainer(
                          duration: reduce ? Duration.zero : AppMotion.snap,
                          width: 3,
                          color: active ? scheme.primary : Colors.transparent,
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsetsDirectional.fromSTEB(
                              12,
                              9,
                              12,
                              9,
                            ),
                            child: Row(
                              children: [
                                SizedBox(
                                  width: 26,
                                  child: Text(
                                    numLabel,
                                    style: TextStyle(
                                      fontFamily: AppTypography.monoFont,
                                      fontSize: AppTypography.caption,
                                      fontWeight: FontWeight.w700,
                                      color: active
                                          ? context.accentText
                                          : context.mutedText,
                                      fontFeatures: const [
                                        FontFeature.tabularFigures(),
                                      ],
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        widget.topic.category,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontFamily: AppTypography.monoFont,
                                          fontSize: AppTypography.label,
                                          fontWeight: FontWeight.w600,
                                          color: active
                                              ? context.sequenceLine
                                              : context.mutedText,
                                          height: 1.2,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        label,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: AppTypography.body,
                                          fontWeight: active
                                              ? FontWeight.w700
                                              : FontWeight.w600,
                                          color: active
                                              ? context.onSurface
                                              : context.onSurface
                                                  .withValues(alpha: 0.86),
                                          height: 1.25,
                                        ),
                                      ),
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
      ),
    );
  }
}

class _RailStepBtn extends StatefulWidget {
  const _RailStepBtn({
    required this.tooltip,
    required this.icon,
    required this.onPressed,
  });

  final String tooltip;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  State<_RailStepBtn> createState() => _RailStepBtnState();
}

class _RailStepBtnState extends State<_RailStepBtn> {
  bool _focused = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final reduce = AppMedia.reduceMotion(context);
    return Tooltip(
      message: widget.tooltip,
      child: AnimatedScale(
        scale: !reduce && _pressed ? 0.96 : 1.0,
        duration: reduce
            ? Duration.zero
            : (_pressed ? AppMotion.xs : AppMotion.micro),
        curve: AppMotion.easeOutSnappy,
        child: Material(
          color: context.tonalSurface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.control),
            side: BorderSide(
              color: _focused ? scheme.primary : context.glassBorderStrong,
              width: 1.5,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: widget.onPressed,
            onFocusChange: (f) => setState(() => _focused = f),
            onTapDown: (_) => setState(() => _pressed = true),
            onTapUp: (_) => setState(() => _pressed = false),
            onTapCancel: () => setState(() => _pressed = false),
            child: SizedBox(
              width: 44,
              height: 44,
              child: Center(
                child: DirIcon(
                  widget.icon,
                  size: 18,
                  color: context.onSurface,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ArchitectureTabPill extends StatefulWidget {
  const _ArchitectureTabPill({
    required this.index,
    required this.topic,
    required this.isSelected,
    required this.onTap,
  });

  final int index;
  final ArchitectureTopic topic;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  State<_ArchitectureTabPill> createState() => _ArchitectureTabPillState();
}

class _ArchitectureTabPillState extends State<_ArchitectureTabPill> {
  bool _hovered = false;
  bool _focused = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final reduceMotion = AppMedia.reduceMotion(context);
    final label = architectureTopicLabel(
      AppLocalizations.of(context)!,
      widget.topic.title,
    );
    final numLabel = (widget.index + 1).toString().padLeft(2, '0');
    final isSelected = widget.isSelected;

    return Semantics(
      button: true,
      selected: isSelected,
      label: label,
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
          scale: !reduceMotion && _pressed ? 0.97 : 1.0,
          duration: reduceMotion
              ? Duration.zero
              : (_pressed ? AppMotion.micro : AppMotion.xs),
          curve: AppMotion.easeOutSnappy,
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: widget.onTap,
              onFocusChange: (f) => setState(() => _focused = f),
              onTapDown: (_) => setState(() => _pressed = true),
              onTapUp: (_) => setState(() => _pressed = false),
              onTapCancel: () => setState(() => _pressed = false),
              borderRadius: BorderRadius.circular(AppRadius.pill),
              hoverColor: Colors.transparent,
              child: ExcludeSemantics(
                child: AnimatedContainer(
                  duration: reduceMotion ? Duration.zero : AppMotion.snap,
                  curve: AppMotion.easeOutSnappy,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? scheme.primary.withValues(
                            alpha: context.isDarkMode ? 0.14 : 0.10,
                          )
                        : (_hovered
                            ? context.tonalSurfaceHover
                            : context.tonalSurface),
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                    border: Border.all(
                      color: _focused
                          ? scheme.primary
                          : (isSelected
                              ? scheme.primary.withValues(
                                  alpha: context.isDarkMode ? 0.42 : 0.34,
                                )
                              : context.glassBorder),
                      width: _focused ? 1.5 : 1.0,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        numLabel,
                        style: TextStyle(
                          fontFamily: AppTypography.monoFont,
                          color: isSelected
                              ? context.accentText
                              : context.sequenceLine,
                          fontSize: AppTypography.label,
                          fontWeight: FontWeight.w700,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          label,
                          style: TextStyle(
                            color: isSelected
                                ? context.onSurface
                                : context.mutedText,
                            fontSize: AppTypography.caption,
                            fontWeight:
                                isSelected ? FontWeight.w700 : FontWeight.w500,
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
