import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/l10n/app_localizations.dart';

/// Persistent desktop folio-row button opening the Command Palette (`Cmd+K` /
/// `Ctrl+K`), with hover/focus states and reduced-motion padding transitions.
class QuickJumpDockChip extends StatefulWidget {
  const QuickJumpDockChip({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  State<QuickJumpDockChip> createState() => _QuickJumpDockChipState();
}

class _QuickJumpDockChipState extends State<QuickJumpDockChip> {
  bool _hovered = false;
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final accent =
        context.adaptiveAccentText(Theme.of(context).colorScheme.primary);
    final isMac = defaultTargetPlatform == TargetPlatform.macOS;
    final reduce = AppMedia.reduceMotion(context);
    final radius = BorderRadius.circular(AppRadius.control);

    return MergeSemantics(
      child: Semantics(
        button: true,
        label: l10n.commandPaletteShortcut,
        child: ExcludeSemantics(
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            onEnter: (_) => setState(() => _hovered = true),
            onExit: (_) => setState(() => _hovered = false),
            child: Material(
              color: context.dockSurface,
              shape: RoundedRectangleBorder(
                borderRadius: radius,
                side: BorderSide(
                  color: _focused
                      ? accent
                      : (_hovered
                          ? accent.withValues(alpha: 0.45)
                          : context.dockBorder),
                  width: _focused ? 1.5 : 1.0,
                ),
              ),
              child: InkWell(
                onTap: () {
                  SoundService.instance.playClick();
                  widget.onTap();
                },
                onFocusChange: (f) => setState(() => _focused = f),
                borderRadius: radius,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 44),
                  child: AnimatedPadding(
                    duration: reduce ? Duration.zero : AppMotion.xs,
                    curve: AppMotion.easeOutSnappy,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.search_rounded,
                          size: 15,
                          color:
                              _hovered || _focused ? accent : context.mutedText,
                        ),
                        const SizedBox(width: 7),
                        Text(
                          l10n.commandPaletteTrigger,
                          style: TextStyle(
                            fontSize: AppTypography.body,
                            fontWeight: FontWeight.w600,
                            color: _hovered || _focused
                                ? context.onSurface
                                : context.mutedText,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: context.tonalSurface,
                            borderRadius: BorderRadius.circular(AppRadius.xs),
                            border: Border.all(color: context.glassBorder),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (isMac) ...[
                                Icon(
                                  Icons.keyboard_command_key_rounded,
                                  size: 11,
                                  color: context.mutedText,
                                ),
                                const SizedBox(width: 2),
                              ],
                              Text(
                                isMac ? 'K' : 'Ctrl+K',
                                style: TextStyle(
                                  fontFamily: AppTypography.monoFont,
                                  fontSize: AppTypography.label,
                                  fontWeight: FontWeight.w700,
                                  color: context.mutedText,
                                ),
                              ),
                            ],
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
