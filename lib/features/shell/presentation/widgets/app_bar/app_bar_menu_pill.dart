import 'package:flutter/material.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/tactile_interaction.dart';

class AppBarMenuPill extends StatelessWidget {
  final bool tight;
  final bool isDark;
  final VoidCallback onMenuPressed;

  const AppBarMenuPill({
    super.key,
    required this.tight,
    required this.isDark,
    required this.onMenuPressed,
  });

  void _activate() {
    SoundService.instance.playClick();
    onMenuPressed();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final reduce = AppMedia.reduceMotion(context);
    final scheme = Theme.of(context).colorScheme;

    return Semantics(
      button: true,
      label: l10n.openNavigationMenu,
      child: TactileInkWell(
        onTap: _activate,
        pressedScale: 0.95,
        borderRadius: BorderRadius.circular(AppRadius.control),
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        builder: (context, hovered, focused) {
          final active = hovered || focused;
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: ExcludeSemantics(
              child: AnimatedContainer(
                duration: reduce ? Duration.zero : AppMotion.snap,
                curve: AppMotion.easeOutSnappy,
                padding: EdgeInsets.symmetric(
                  horizontal: tight ? 8 : 11,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: active ? context.cardGlass : context.glassRaised,
                  borderRadius: BorderRadius.circular(AppRadius.control),
                  border: Border.all(
                    color: focused
                        ? scheme.primary
                        : (active
                            ? scheme.primary.withValues(alpha: 0.45)
                            : context.glassBorderStrong),
                  ),
                  boxShadow: AppElevation.floating(isDark),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.menu_rounded,
                      size: 14,
                      color: context.accentText,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      l10n.menuLabel,
                      style: TextStyle(
                        color: context.onSurface,
                        fontSize: AppTypography.label,
                        fontWeight: FontWeight.w700,
                        letterSpacing:
                            Directionality.of(context) == TextDirection.rtl
                                ? 0
                                : 0.6,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
