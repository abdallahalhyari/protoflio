import 'package:flutter/material.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/tactile_interaction.dart';

/// Arrow-up button anchored bottom-right on the mobile continuous scroll
/// layout. Parent owns the scroll controller and wires it via [onPressed].
class ScrollToTopButton extends StatelessWidget {
  const ScrollToTopButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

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
        excludeFromSemantics: true,
        child: TactileInkWell(
          onTap: () {
            SoundService.instance.playClick();
            onPressed();
          },
          pressedScale: 0.94,
          customBorder: const CircleBorder(),
          builder: (context, hovered, focused) {
            final active = hovered || focused;
            return ExcludeSemantics(
              child: AnimatedContainer(
                duration: reduceMotion ? Duration.zero : AppMotion.snap,
                curve: AppMotion.easeOutSnappy,
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color:
                      context.cardGlass.withValues(alpha: isDark ? 0.90 : 0.95),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: active
                        ? context.sequenceLine.withValues(alpha: 0.75)
                        : context.glassBorder,
                  ),
                  boxShadow: AppElevation.floating(isDark),
                ),
                child: Icon(
                  Icons.keyboard_arrow_up_rounded,
                  color: active ? context.sequenceLine : context.onSurface,
                  size: 22,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
