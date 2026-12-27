import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:profile/l10n/app_localizations.dart';

import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/widgets/portfolio_dialog.dart';

/// Modal listing keyboard shortcuts (digits, arrows, Home/End, W/E/X/S/A/C, T, M, R, ?).
/// Called from the toolbar's shortcuts button and the `?` key handler.
Future<void> showShortcutHelpDialog(BuildContext context) {
  final l10n = AppLocalizations.of(context)!;
  return showPortfolioDialog<void>(
    context: context,
    barrierColor: Colors.black.withValues(alpha: 0.55),
    builder: (ctx) {
      return Dialog(
        backgroundColor: ctx.modalSurface,
        insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.container),
          side: BorderSide(color: ctx.glassBorderStrong),
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          // Scrolls in a short window or at large text sizes instead of
          // overflowing the dialog.
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.keyboard_alt_rounded,
                      size: 20,
                      color: ctx.isDarkMode
                          ? AppColors.goldSoft
                          : AppColors.goldDeep,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        l10n.keyboardHintTitle,
                        style: TextStyle(
                          fontFamily: AppTypography.headingFamily(
                            rtl: Directionality.of(ctx) == TextDirection.rtl,
                          ),
                          fontSize: Directionality.of(ctx) == TextDirection.rtl
                              ? AppTypography.lead + 2
                              : 24,
                          fontWeight:
                              Directionality.of(ctx) == TextDirection.rtl
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                          letterSpacing:
                              Directionality.of(ctx) == TextDirection.rtl
                                  ? 0
                                  : -0.35,
                          height: 1.15,
                          color: ctx.onSurface,
                        ),
                      ),
                    ),
                    IconButton(
                      constraints:
                          const BoxConstraints(minWidth: 44, minHeight: 44),
                      style: IconButton.styleFrom(
                        backgroundColor: ctx.tonalSurface,
                        shape: const CircleBorder(),
                        side: BorderSide(color: ctx.glassBorder),
                      ),
                      icon: Icon(Icons.close_rounded,
                          size: 18, color: ctx.onSurface),
                      tooltip: l10n.closeTooltip,
                      onPressed: () {
                        SoundService.instance.playClick();
                        Navigator.of(ctx).pop();
                      },
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                Divider(height: 1, color: ctx.divider),
                const SizedBox(height: AppSpacing.md),
                _shortcutRow(
                    ctx,
                    defaultTargetPlatform == TargetPlatform.macOS
                        ? _commandCap(ctx)
                        : _keyText(ctx, 'Ctrl+K'),
                    l10n.commandPaletteShortcut),
                _shortcutRow(
                    ctx,
                    _keyText(
                        ctx, AppBreakpoints.isDesktop(ctx) ? '1–6' : '1–7'),
                    _withoutKey(l10n.keyboardHintDigits, '1–7')),
                _shortcutRow(
                    ctx, _keyText(ctx, 'W/X/E'), l10n.shortcutJumpPrimary),
                _shortcutRow(
                    ctx, _keyText(ctx, 'S/A/C'), l10n.shortcutJumpSecondary),
                // Icons, not '↑ ↓': Roboto has no arrow glyphs, so the text pulled
                // a 68 KB Noto Sans Symbols fallback font at runtime.
                _shortcutRow(
                    ctx,
                    _keyIcons(ctx, const [
                      Icons.arrow_upward_rounded,
                      Icons.arrow_downward_rounded,
                    ]),
                    _withoutKey(l10n.keyboardHintArrows, 'Up / Down arrows')),
                _shortcutRow(ctx, _keyText(ctx, 'T'), l10n.shortcutToggleTheme),
                _shortcutRow(ctx, _keyText(ctx, 'M'), l10n.shortcutToggleAudio),
                _shortcutRow(ctx, _keyText(ctx, 'R'), l10n.shortcutViewCv),
                _shortcutRow(ctx, _keyText(ctx, 'Home'),
                    _withoutKey(l10n.keyboardHintHome, 'Home')),
                _shortcutRow(ctx, _keyText(ctx, 'End'),
                    _withoutKey(l10n.keyboardHintEnd, 'End')),
                _shortcutRow(ctx, _keyText(ctx, '?'), l10n.showHelpShortcut,
                    isLast: true),
              ],
            ),
          ),
        ),
      );
    },
  );
}

/// The hint strings are shared with the compact hint chip, which has no
/// key badge and so spells the key out ("End   last page"). Here the badge
/// already shows it; drop the leading key (and any "·") so rows don't read
/// "End  End last page".
String _withoutKey(String hint, String key) {
  var rest = hint.trimLeft();
  if (!rest.startsWith(key)) return hint;
  rest = rest.substring(key.length).trimLeft();
  if (rest.startsWith('·')) rest = rest.substring(1).trimLeft();
  return rest.isEmpty ? hint : rest;
}

Widget _keyText(BuildContext ctx, String key) => Text(
      key,
      style: TextStyle(
        fontFamily: AppTypography.monoFont,
        color: ctx.onSurface,
        fontSize: AppTypography.label,
        fontWeight: FontWeight.w700,
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
    );

Widget _keyIcons(BuildContext ctx, List<IconData> icons) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final icon in icons)
          Icon(icon, size: AppTypography.label + 2, color: ctx.onSurface),
      ],
    );

Widget _commandCap(BuildContext ctx) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          Icons.keyboard_command_key_rounded,
          size: AppTypography.label,
          color: ctx.onSurface,
        ),
        const SizedBox(width: 2),
        _keyText(ctx, 'K'),
      ],
    );

Widget _shortcutRow(
  BuildContext ctx,
  Widget keyCap,
  String label, {
  bool isLast = false,
}) {
  final isDark = ctx.isDarkMode;
  return Padding(
    padding: EdgeInsets.only(bottom: isLast ? 0 : AppSpacing.sm),
    child: Row(
      children: [
        Container(
          width: 60,
          padding: const EdgeInsets.symmetric(vertical: 5),
          decoration: BoxDecoration(
            color: isDark
                ? Colors.white.withValues(alpha: AppAlpha.whisper)
                : AppColors.paper,
            borderRadius: BorderRadius.circular(AppRadius.xs),
            border: Border.all(color: ctx.glassBorder),
            boxShadow: [
              BoxShadow(
                color: ctx.glassBorderStrong,
                offset: const Offset(0, 1.5),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: keyCap,
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              color: ctx.mutedText,
              fontSize: AppTypography.body,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    ),
  );
}
