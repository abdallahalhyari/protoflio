import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/engineering/domain/entities/architecture_topic.dart';
import 'package:profile/features/engineering/presentation/utils/architecture_labels.dart';
import 'package:profile/l10n/app_localizations.dart';

/// The architectures to choose from. Numbered tabular pills that wrap cleanly
/// rather than scrolling, with visible focus rings and tactile press feedback.
class ArchitectureTopicTabs extends StatelessWidget {
  final List<ArchitectureTopic> topics;
  final int selectedIndex;
  final ValueChanged<int> onSelectTopic;

  const ArchitectureTopicTabs({
    super.key,
    required this.topics,
    required this.selectedIndex,
    required this.onSelectTopic,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: context.divider)),
      ),
      child: Wrap(
        spacing: 4,
        runSpacing: 4,
        children: [
          for (int i = 0; i < topics.length; i++)
            _ArchitectureTabPill(
              index: i,
              topic: topics[i],
              isSelected: selectedIndex == i,
              onTap: () => onSelectTopic(i),
            ),
        ],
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
              borderRadius: BorderRadius.circular(AppRadius.sm),
              hoverColor: Colors.transparent,
              child: ExcludeSemantics(
                child: AnimatedContainer(
                  duration: reduceMotion ? Duration.zero : AppMotion.snap,
                  curve: AppMotion.easeOutSnappy,
                  padding: const EdgeInsets.fromLTRB(10, 8, 10, 4),
                  decoration: BoxDecoration(
                    color: _hovered && !isSelected
                        ? context.tonalSurface
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                    border: Border.all(
                      color: _focused ? scheme.primary : Colors.transparent,
                      width: 1.5,
                    ),
                  ),
                  child: Stack(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(bottom: 7),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              numLabel,
                              style: TextStyle(
                                color: isSelected
                                    ? context.accentText
                                    : context.mutedText,
                                fontSize: AppTypography.label,
                                fontWeight: FontWeight.w700,
                                fontFeatures: const [
                                  FontFeature.tabularFigures()
                                ],
                              ),
                            ),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                label,
                                style: TextStyle(
                                  color: isSelected
                                      ? context.accentText
                                      : context.mutedText,
                                  fontSize: AppTypography.label + 1,
                                  fontWeight: isSelected
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        child: AnimatedContainer(
                          duration:
                              reduceMotion ? Duration.zero : AppMotion.snap,
                          curve: AppMotion.easeOutSnappy,
                          height: 2,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? scheme.primary
                                : Colors.transparent,
                            borderRadius:
                                BorderRadius.circular(AppRadius.hairline),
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
