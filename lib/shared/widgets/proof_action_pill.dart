import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/widgets/directional_icon.dart';
import 'package:profile/shared/widgets/tactile_interaction.dart';

/// Visual emphasis for [ProofActionPill].
enum ProofActionTone { accent, neutral }

/// Compact tactile action pill linking a portfolio item (Skill, Work, or
/// Experience card) to a production case study or engineering blueprint.
class ProofActionPill extends StatelessWidget {
  const ProofActionPill({
    super.key,
    required this.icon,
    required this.label,
    required this.semanticsLabel,
    required this.tooltip,
    required this.onPressed,
    this.tone = ProofActionTone.accent,
  });

  final IconData icon;
  final String label;
  final String semanticsLabel;
  final String tooltip;
  final VoidCallback onPressed;
  final ProofActionTone tone;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final reduce = AppMedia.reduceMotion(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final accent = context.accentText;
    final isAccent = tone == ProofActionTone.accent;
    final iconColor = isAccent ? accent : context.sequenceLine;

    return Semantics(
      button: true,
      label: semanticsLabel,
      child: Tooltip(
        message: tooltip,
        excludeFromSemantics: true,
        waitDuration: AppMotion.tooltipWait,
        child: TactileInkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(AppRadius.control),
          builder: (context, hovered, focused) {
            final active = hovered || focused;
            final Color bg;
            final Color border;
            final Color textColor;
            if (isAccent) {
              bg = accent.withValues(
                alpha: active ? (isDark ? 0.16 : 0.11) : (isDark ? 0.08 : 0.06),
              );
              border = focused
                  ? Theme.of(context).colorScheme.primary
                  : accent.withValues(
                      alpha: active
                          ? (isDark ? 0.62 : 0.52)
                          : (isDark ? 0.30 : 0.24),
                    );
              textColor = active ? accent : context.onSurface;
            } else {
              bg = active ? context.cardGlassHover : context.tonalSurface;
              border = focused
                  ? Theme.of(context).colorScheme.primary
                  : active
                      ? context.glassBorderStrong
                      : context.glassBorder;
              textColor = active ? context.onSurface : context.sequenceLine;
            }

            return ExcludeSemantics(
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 44),
                child: Center(
                  widthFactor: 1,
                  heightFactor: 1,
                  child: AnimatedContainer(
                    duration: reduce ? Duration.zero : AppMotion.snap,
                    curve: AppMotion.easeOutSnappy,
                    constraints: const BoxConstraints(minHeight: 36),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 11,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: bg,
                      borderRadius: BorderRadius.circular(AppRadius.control),
                      border: Border.all(
                        color: border,
                        width: focused ? 1.5 : 1.0,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(icon, size: 14, color: iconColor),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            label,
                            style: TextStyle(
                              fontSize: AppTypography.label,
                              fontWeight: FontWeight.w700,
                              color: textColor,
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        AnimatedSlide(
                          offset: active && !reduce
                              ? Offset(isRtl ? -0.16 : 0.16, 0)
                              : Offset.zero,
                          duration: reduce ? Duration.zero : AppMotion.snap,
                          curve: AppMotion.easeOutSnappy,
                          child: DirIcon(
                            Icons.arrow_forward_rounded,
                            size: 14,
                            color: iconColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
