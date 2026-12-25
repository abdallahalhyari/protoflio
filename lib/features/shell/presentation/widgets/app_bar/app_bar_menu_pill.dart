import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/l10n/app_localizations.dart';

class AppBarMenuPill extends StatefulWidget {
  final bool tight;
  final bool isDark;
  final VoidCallback onMenuPressed;

  const AppBarMenuPill({
    super.key,
    required this.tight,
    required this.isDark,
    required this.onMenuPressed,
  });

  @override
  State<AppBarMenuPill> createState() => _AppBarMenuPillState();
}

class _AppBarMenuPillState extends State<AppBarMenuPill> {
  bool _hovered = false;
  bool _focused = false;
  bool _pressed = false;

  void _activate() {
    SoundService.instance.playClick();
    widget.onMenuPressed();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final reduce = AppMedia.reduceMotion(context);
    final scheme = Theme.of(context).colorScheme;
    final active = _hovered || _focused;

    return Semantics(
      button: true,
      label: l10n.openNavigationMenu,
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
          child: InkWell(
            onTap: _activate,
            onFocusChange: (focused) => setState(() => _focused = focused),
            borderRadius: BorderRadius.circular(AppRadius.control),
            hoverColor: Colors.transparent,
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: AnimatedScale(
                scale: !reduce && _pressed ? 0.95 : 1.0,
                duration: reduce
                    ? Duration.zero
                    : (_pressed ? AppMotion.micro : AppMotion.snap),
                curve: AppMotion.easeOutSnappy,
                child: ExcludeSemantics(
                  child: AnimatedContainer(
                    duration: reduce ? Duration.zero : AppMotion.snap,
                    curve: AppMotion.easeOutSnappy,
                    padding: EdgeInsets.symmetric(
                      horizontal: widget.tight ? 8 : 11,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: active ? context.cardGlass : context.glassRaised,
                      borderRadius: BorderRadius.circular(AppRadius.control),
                      border: Border.all(
                        color: _focused
                            ? scheme.primary
                            : (active
                                ? scheme.primary.withValues(alpha: 0.45)
                                : context.glassBorderStrong),
                      ),
                      boxShadow: AppElevation.floating(widget.isDark),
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
              ),
            ),
          ),
        ),
      ),
    );
  }
}
