import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';

/// Semantic tone → color slot mapping for EditorialChip.
enum ChipTone { primary, amber, green, sky, indigo, neutral }

/// Fill treatment.
enum ChipVariant { filled, outline, glass }

/// Shared pill-shaped chip used across the portfolio (status pills,
/// meta labels, tag chips, kicker badges). Replaces the ~40+ hand-rolled
/// `Container(padding, decoration, Row(icon, text))` clones that used to
/// live in projects / contact / hats / engineering pages.
class EditorialChip extends StatelessWidget {
  const EditorialChip({
    super.key,
    required this.label,
    this.icon,
    this.trailing,
    this.tone = ChipTone.primary,
    this.variant = ChipVariant.filled,
    this.dense = false,
    this.onTap,
  });

  final String label;
  final IconData? icon;
  final Widget? trailing;
  final ChipTone tone;
  final ChipVariant variant;

  /// Slightly tighter padding and font size — useful in dense meta rows.
  final bool dense;

  final VoidCallback? onTap;

  Color _toneColor(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = context.isDarkMode;
    switch (tone) {
      case ChipTone.primary:
        return scheme.primary;
      case ChipTone.amber:
        return isDark ? AppColors.goldSoft : AppColors.goldDeep;
      case ChipTone.green:
        return isDark ? AppColors.tealLight : AppColors.tealDeep;
      case ChipTone.sky:
        return isDark ? AppColors.tealLight : AppColors.tealDeep;
      case ChipTone.indigo:
        return isDark ? AppColors.tealLight : AppColors.tealDeep;
      case ChipTone.neutral:
        return isDark
            ? scheme.onSurface.withValues(alpha: 0.7)
            : AppColors.ink700;
    }
  }

  @override
  Widget build(BuildContext context) {
    final tint = _toneColor(context);
    final isDark = context.isDarkMode;

    Color bg;
    Color border;
    Color fg;
    switch (variant) {
      case ChipVariant.filled:
        bg = tint.withValues(alpha: isDark ? 0.18 : 0.14);
        border = tint.withValues(alpha: isDark ? 0.5 : 0.4);
        fg = tint;
      case ChipVariant.outline:
        if (tone == ChipTone.neutral && onTap == null) {
          bg = context.tonalSurface;
          border = context.glassBorder;
          fg = context.mutedText;
        } else {
          bg = Colors.transparent;
          border = tint.withValues(alpha: isDark ? 0.6 : 0.5);
          fg = tint;
        }
      case ChipVariant.glass:
        bg = context.cardGlass;
        border = context.divider;
        fg = context.onSurface;
    }

    final hPad = dense ? 8.0 : 10.0;
    final vPad = dense ? 3.0 : 5.0;
    final fontSize = dense ? AppTypography.label : AppTypography.label;

    final row = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[
          Icon(icon, size: fontSize + 2, color: fg),
          const SizedBox(width: 6),
        ],
        Flexible(
          child: Text(
            label,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: fg,
              fontSize: fontSize,
              letterSpacing: tone == ChipTone.neutral ? 0.15 : 0,
              fontWeight:
                  tone == ChipTone.neutral ? FontWeight.w500 : FontWeight.w700,
            ),
          ),
        ),
        if (trailing != null) ...[
          const SizedBox(width: 6),
          trailing!,
        ],
      ],
    );

    final radius = BorderRadius.circular(
      tone == ChipTone.neutral && variant == ChipVariant.outline
          ? AppRadius.control - 2
          : AppRadius.chip,
    );
    final decorated = Container(
      padding: EdgeInsets.symmetric(horizontal: hPad, vertical: vPad),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: radius,
        border: border == Colors.transparent ? null : Border.all(color: border),
      ),
      child: row,
    );

    if (onTap == null) return decorated;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: decorated,
      ),
    );
  }
}
