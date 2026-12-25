import 'package:flutter/material.dart';

import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/shell/presentation/controllers/home_controller.dart';
import 'package:profile/features/shell/presentation/widgets/portfolio_nav.dart'
    show TopNav;

/// Vertical dot column pinned to the trailing edge on mobile. Each dot
/// jumps to its section.
class MobileProgressRail extends StatelessWidget {
  const MobileProgressRail({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = HomeController.of(context);
    final pageCount = controller.pageCount;
    final step = (MediaQuery.sizeOf(context).height / 16).clamp(24.0, 44.0);
    final accent = Theme.of(context).colorScheme.primary;
    final labels = TopNav.getLabels(context);

    return ValueListenableBuilder<int>(
      valueListenable: controller.pageIndex,
      builder: (context, page, _) {
        // Each dot gets a 24×24 tap target (WCAG 2.2 target-size minimum;
        // it was 5×11) while the drawn rail stays a slim pill behind them.
        // The pill hugs the screen edge rather than the target's centre so
        // it sits in the 16px page gutter instead of over the card borders.
        return SizedBox(
          width: _kTarget,
          child: Stack(
            alignment: Alignment.center,
            children: [
              PositionedDirectional(
                top: 0,
                bottom: 0,
                end: _kEdgeInset,
                child: Container(
                  width: _kPill,
                  decoration: BoxDecoration(
                    color: context.glassSurface,
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                    border: Border.all(color: context.glassBorder),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (int i = 0; i < pageCount; i++)
                      Semantics(
                        button: true,
                        selected: i == page,
                        label: i < labels.length ? labels[i] : '${i + 1}',
                        child: InkResponse(
                          radius: 14,
                          onTap: i == page
                              ? null
                              : () {
                                  SoundService.instance.playSelection();
                                  controller.scrollToMobileSection(i);
                                },
                          child: SizedBox(
                            width: _kTarget,
                            height: step,
                            child: Align(
                              alignment: _kDotAlignment,
                              child: _HoverScale(
                                child: Container(
                                  width: 5,
                                  height: 5,
                                  decoration: BoxDecoration(
                                    color: context.railDot(accent),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              // Slide the marker over stationary targets. A rapid section
              // jump retargets from the current painted position.
              PositionedDirectional(
                top: 2,
                end: _kEdgeInset,
                width: _kPill,
                height: step,
                child: IgnorePointer(
                  child: AnimatedSlide(
                    offset: Offset(0, page.toDouble()),
                    duration: AppMedia.reduceMotion(context)
                        ? Duration.zero
                        : AppMotion.cardHover,
                    curve: AppMotion.emphasized,
                    child: Center(
                      child: Container(
                        key: const Key('section-marker'),
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                            color: accent, shape: BoxShape.circle),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

const double _kTarget = 24;
const double _kPill = 13;
const double _kEdgeInset = 2;

/// Centres each dot on the edge-hugging pill rather than the tap target.
const AlignmentDirectional _kDotAlignment = AlignmentDirectional(
    (_kTarget - _kEdgeInset - _kPill / 2) / _kTarget * 2 - 1, 0);

class _HoverScale extends StatefulWidget {
  final Widget child;
  const _HoverScale({required this.child});

  @override
  State<_HoverScale> createState() => _HoverScaleState();
}

class _HoverScaleState extends State<_HoverScale> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: AnimatedScale(
        scale: _hovering && !AppMedia.reduceMotion(context) ? 1.3 : 1.0,
        duration: AppMedia.reduceMotion(context) ? Duration.zero : AppMotion.sm,
        curve: _hovering ? AppMotion.spring : AppMotion.emphasized,
        child: widget.child,
      ),
    );
  }
}
