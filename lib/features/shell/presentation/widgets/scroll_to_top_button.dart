import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';

import 'package:profile/core/services/sound_service.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';

/// Arrow-up button anchored bottom-right on the mobile continuous scroll
/// layout. Parent owns the scroll controller and wires it via [onPressed].
class ScrollToTopButton extends StatefulWidget {
  const ScrollToTopButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  State<ScrollToTopButton> createState() => _ScrollToTopButtonState();
}

class _ScrollToTopButtonState extends State<ScrollToTopButton> {
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final reduceMotion = AppMedia.reduceMotion(context);
    final label = AppLocalizations.of(context)!.scrollToTop;
    return Semantics(
      button: true,
      label: label,
      child: Tooltip(
        message: label,
        child: MouseRegion(
          onEnter: (e) {
            if (e.kind == PointerDeviceKind.mouse) {
              setState(() => _hovered = true);
            }
          },
          onExit: (_) {
            if (_hovered) setState(() => _hovered = false);
          },
          child: AnimatedScale(
            scale: _pressed && !reduceMotion ? 0.94 : 1.0,
            duration: reduceMotion
                ? Duration.zero
                : (_pressed ? AppMotion.micro : AppMotion.xs),
            curve: AppMotion.easeOutSnappy,
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTapDown: (_) => setState(() => _pressed = true),
                onTapUp: (_) => setState(() => _pressed = false),
                onTapCancel: () => setState(() => _pressed = false),
                onTap: () {
                  SoundService.instance.playClick();
                  widget.onPressed();
                },
                customBorder: const CircleBorder(),
                child: AnimatedContainer(
                  duration: reduceMotion ? Duration.zero : AppMotion.snap,
                  curve: AppMotion.easeOutSnappy,
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: context.cardGlass
                        .withValues(alpha: isDark ? 0.90 : 0.95),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: _hovered
                          ? context.sequenceLine.withValues(alpha: 0.75)
                          : context.glassBorder,
                    ),
                    boxShadow: AppElevation.floating(isDark),
                  ),
                  child: Icon(
                    Icons.keyboard_arrow_up_rounded,
                    color: _hovered ? context.sequenceLine : context.onSurface,
                    size: 22,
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
