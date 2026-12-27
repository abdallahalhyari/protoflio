import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/engineering/domain/entities/architecture_topic.dart';
import 'package:profile/features/engineering/presentation/utils/architecture_labels.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/directional_icon.dart';

/// Compact numbered pill inside the horizontal desktop topic strip.
class BlueprintStripPill extends StatefulWidget {
  const BlueprintStripPill({
    super.key,
    required this.index,
    required this.topic,
    required this.isSelected,
    required this.focusNode,
    required this.onTap,
  });

  final int index;
  final ArchitectureTopic topic;
  final bool isSelected;
  final FocusNode focusNode;
  final ValueChanged<bool> onTap;

  @override
  State<BlueprintStripPill> createState() => _BlueprintStripPillState();
}

class _BlueprintStripPillState extends State<BlueprintStripPill> {
  bool _hovered = false;
  bool _focused = false;
  bool _pressed = false;
  bool _sawPointerDown = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final reduce = AppMedia.reduceMotion(context);
    final isDark = context.isDarkMode;
    final active = widget.isSelected;
    final numLabel = (widget.index + 1).toString().padLeft(2, '0');
    final label = architectureTopicLabel(l10n, widget.topic.title);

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
          scale: !reduce && _pressed ? 0.97 : 1.0,
          duration: reduce
              ? Duration.zero
              : (_pressed ? AppMotion.micro : AppMotion.xs),
          curve: AppMotion.easeOutSnappy,
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              focusNode: widget.focusNode,
              onTap: () {
                final keyboard = !_sawPointerDown;
                _sawPointerDown = false;
                widget.onTap(keyboard);
              },
              onFocusChange: (f) => setState(() => _focused = f),
              onTapDown: (_) {
                _sawPointerDown = true;
                setState(() => _pressed = true);
              },
              onTapUp: (_) => setState(() => _pressed = false),
              onTapCancel: () {
                _sawPointerDown = false;
                setState(() => _pressed = false);
              },
              borderRadius: BorderRadius.circular(AppRadius.control),
              hoverColor: Colors.transparent,
              child: ExcludeSemantics(
                child: AnimatedContainer(
                  duration: reduce ? Duration.zero : AppMotion.chipHover,
                  curve: AppMotion.easeOutSnappy,
                  constraints: const BoxConstraints(minHeight: 44),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: active
                        ? (isDark
                            ? AppColors.darkCardHover
                            : context.tonalSurface)
                        : (_hovered
                            ? context.tonalSurface
                            : Colors.transparent),
                    borderRadius: BorderRadius.circular(AppRadius.control),
                    border: Border.all(
                      color: _focused
                          ? scheme.primary
                          : (active
                              ? context.accentText
                                  .withValues(alpha: isDark ? 0.44 : 0.34)
                              : Colors.transparent),
                      width: _focused ? 1.5 : 1.0,
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            numLabel,
                            style: TextStyle(
                              fontSize: AppTypography.label,
                              fontWeight: FontWeight.w700,
                              color: active
                                  ? context.accentText
                                  : context.mutedText,
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Text(
                            label,
                            style: TextStyle(
                              fontSize: AppTypography.body,
                              fontWeight:
                                  active ? FontWeight.w700 : FontWeight.w500,
                              color: active
                                  ? context.onSurface
                                  : (_hovered
                                      ? context.onSurface
                                      : context.mutedText),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 3),
                      AnimatedOpacity(
                        opacity: active ? 1.0 : 0.0,
                        duration: reduce ? Duration.zero : AppMotion.chipHover,
                        curve: AppMotion.easeOutSnappy,
                        child: AnimatedScale(
                          scale: active ? 1.0 : 0.9,
                          duration:
                              reduce ? Duration.zero : AppMotion.chipHover,
                          curve: AppMotion.easeOutSnappy,
                          child: Container(
                            width: 18,
                            height: 2,
                            decoration: BoxDecoration(
                              color: context.accentText,
                              borderRadius:
                                  BorderRadius.circular(AppRadius.hairline),
                            ),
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

/// Numbered vertical rail row used when [ArchitectureTopicTabs.vertical] is
/// enabled.
class ArchitectureRailRow extends StatefulWidget {
  const ArchitectureRailRow({
    super.key,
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
  State<ArchitectureRailRow> createState() => _ArchitectureRailRowState();
}

class _ArchitectureRailRowState extends State<ArchitectureRailRow> {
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
            ? scheme.primary.withValues(alpha: context.isDarkMode ? 0.36 : 0.28)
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
                  duration: reduce ? Duration.zero : AppMotion.chipHover,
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
                          duration:
                              reduce ? Duration.zero : AppMotion.chipHover,
                          width: 2.5,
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
                                if (active || _hovered) ...[
                                  const SizedBox(width: AppSpacing.xs),
                                  DirIcon(
                                    Icons.arrow_forward_rounded,
                                    size: 14,
                                    color: active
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
