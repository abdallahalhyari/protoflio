import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/directional_icon.dart';

import 'package:profile/features/shell/presentation/controllers/home_controller.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/shell/presentation/widgets/portfolio_nav.dart'
    show TopNav;

/// Desktop bottom-left "Next: Skills" control: the journey's next step,
/// one click away. The top nav already says where you are, so this only
/// says where you go next; on the last section it offers the way back.
class FolioBar extends StatelessWidget {
  const FolioBar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = HomeController.of(context);
    final labels = TopNav.getLabels(context);

    return ValueListenableBuilder<int>(
      valueListenable: controller.pageIndex,
      // Its own semantics node: without the boundary the "Next" button
      // absorbed the page beneath it into one control.
      builder: (context, page, _) => Semantics(
        container: true,
        child: _NextStep(
          page: page,
          pageCount: controller.pageCount,
          labels: labels,
          onGoTo: controller.goTo,
        ),
      ),
    );
  }
}

/// The next section's name and a directional arrow icon, so the reader
/// never has to guess what follows or discover the wheel and arrow keys.
class _NextStep extends StatefulWidget {
  const _NextStep({
    required this.page,
    required this.pageCount,
    required this.labels,
    required this.onGoTo,
  });

  final int page;
  final int pageCount;
  final List<String> labels;
  final void Function(int index, {bool syncUrl}) onGoTo;

  @override
  State<_NextStep> createState() => _NextStepState();
}

class _NextStepState extends State<_NextStep> {
  bool _hovered = false;
  bool _focused = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isLast = widget.page >= widget.pageCount - 1;
    final target = isLast ? 0 : widget.page + 1;
    final label = isLast
        ? l10n.folioBackToStart
        : '${l10n.folioNext}: ${widget.labels[target]}';
    final accent =
        context.adaptiveAccentText(Theme.of(context).colorScheme.primary);
    final reduce = AppMedia.reduceMotion(context);

    return Semantics(
      button: true,
      label: label,
      focusable: true,
      focused: _focused,
      onTap: () => widget.onGoTo(target),
      excludeSemantics: true,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (event) {
          if (event.kind == PointerDeviceKind.mouse) {
            setState(() => _hovered = true);
          }
        },
        onExit: (_) {
          if (_hovered) setState(() => _hovered = false);
        },
        child: Listener(
          behavior: HitTestBehavior.translucent,
          onPointerDown: (e) {
            if (e.kind == PointerDeviceKind.mouse ||
                e.kind == PointerDeviceKind.touch) {
              setState(() => _pressed = true);
            }
          },
          onPointerUp: (_) {
            if (_pressed) setState(() => _pressed = false);
          },
          onPointerCancel: (_) {
            if (_pressed) setState(() => _pressed = false);
          },
          child: AnimatedScale(
            scale: !reduce && _pressed ? 0.97 : 1.0,
            duration: reduce
                ? Duration.zero
                : (_pressed ? AppMotion.micro : AppMotion.snap),
            curve: AppMotion.easeOutSnappy,
            child: AnimatedContainer(
              constraints: const BoxConstraints(minHeight: 44),
              duration: reduce ? Duration.zero : AppMotion.xs,
              curve: AppMotion.easeOutSnappy,
              decoration: BoxDecoration(
                color: _hovered
                    ? Theme.of(context)
                        .colorScheme
                        .primary
                        .withValues(alpha: context.isDarkMode ? 0.16 : 0.10)
                    : context.cardGlass
                        .withValues(alpha: context.isDarkMode ? 0.84 : 0.92),
                borderRadius: BorderRadius.circular(AppRadius.control),
                border: Border.all(
                  color: _focused
                      ? Theme.of(context).colorScheme.primary
                      : (_hovered
                          ? Theme.of(context)
                              .colorScheme
                              .primary
                              .withValues(alpha: 0.40)
                          : context.glassBorder),
                ),
                boxShadow: AppElevation.floating(context.isDarkMode),
              ),
              child: InkWell(
                onFocusChange: (value) => setState(() => _focused = value),
                onTap: () => widget.onGoTo(target),
                borderRadius: BorderRadius.circular(AppRadius.control),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Publish only the next destination, even during a fast turn.
                      Text(
                        label,
                        style: TextStyle(
                          color: (_hovered || _focused)
                              ? accent
                              : context.onSurface,
                          fontSize: AppTypography.body,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(width: 8),
                      AnimatedSlide(
                        offset: _hovered && !reduce
                            ? Offset(
                                isLast
                                    ? 0
                                    : (Directionality.of(context) ==
                                            TextDirection.rtl
                                        ? -0.22
                                        : 0.22),
                                isLast ? -0.22 : 0)
                            : Offset.zero,
                        duration: reduce
                            ? Duration.zero
                            : (_hovered
                                ? AppMotion.chipHover
                                : AppMotion.micro),
                        curve: AppMotion.easeOutSnappy,
                        child: isLast
                            ? Icon(Icons.arrow_upward_rounded,
                                size: 16, color: accent)
                            : DirIcon(Icons.arrow_forward_rounded,
                                size: 16, color: accent),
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
