import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/conditional_blur.dart';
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

    final isDark = context.isDarkMode;
    final radius = BorderRadius.circular(AppRadius.control);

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
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: radius,
                boxShadow: AppElevation.floating(isDark),
              ),
              child: ConditionalBlur(
                sigma: 14,
                borderRadius: radius,
                child: AnimatedContainer(
                  constraints: const BoxConstraints(minHeight: 44),
                  duration: reduce ? Duration.zero : AppMotion.xs,
                  curve: AppMotion.easeOutSnappy,
                  decoration: BoxDecoration(
                    color: _hovered
                        ? Theme.of(context)
                            .colorScheme
                            .primary
                            .withValues(alpha: isDark ? 0.22 : 0.14)
                        : context.cardGlass
                            .withValues(alpha: isDark ? 0.94 : 0.96),
                    borderRadius: radius,
                    border: Border.all(
                      color: _focused
                          ? Theme.of(context).colorScheme.primary
                          : (_hovered
                              ? Theme.of(context)
                                  .colorScheme
                                  .primary
                                  .withValues(alpha: 0.48)
                              : context.glassBorderStrong),
                    ),
                  ),
                  child: InkWell(
                    onFocusChange: (value) => setState(() => _focused = value),
                    onTap: () => widget.onGoTo(target),
                    borderRadius: radius,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 9,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (isLast)
                            Text(
                              label,
                              style: TextStyle(
                                color: (_hovered || _focused)
                                    ? accent
                                    : context.onSurface,
                                fontSize: AppTypography.body,
                                fontWeight: FontWeight.w700,
                              ),
                            )
                          else
                            Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: '${l10n.folioNext}: ',
                                    style: TextStyle(
                                      color: (_hovered || _focused)
                                          ? accent.withValues(alpha: 0.85)
                                          : context.mutedText,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  TextSpan(
                                    text: widget.labels[target],
                                    style: TextStyle(
                                      color: (_hovered || _focused)
                                          ? accent
                                          : context.onSurface,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                              style: const TextStyle(
                                fontSize: AppTypography.body,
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
        ),
      ),
    );
  }
}
