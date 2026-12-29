import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/shell/presentation/widgets/command_palette_entries.dart';
import 'package:profile/shared/widgets/directional_icon.dart';

/// Single selectable action/route row rendered inside the Command Palette list.
class PaletteRow extends StatelessWidget {
  const PaletteRow({
    super.key,
    required this.entry,
    required this.selected,
    required this.onHover,
    required this.onTap,
  });

  final PaletteEntry entry;
  final bool selected;
  final VoidCallback onHover;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    return Semantics(
      button: true,
      selected: selected,
      label: '${entry.title}, ${entry.subtitle}',
      excludeSemantics: true,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (e) {
          if (e.kind == PointerDeviceKind.mouse) onHover();
        },
        child: Material(
          color: selected
              ? context.accentText.withValues(alpha: isDark ? 0.14 : 0.09)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(AppRadius.control),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(AppRadius.control),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.smd,
                  vertical: AppSpacing.xs + 2,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: selected
                            ? context.accentText
                                .withValues(alpha: isDark ? 0.18 : 0.12)
                            : context.tonalSurface,
                        borderRadius: BorderRadius.circular(AppRadius.sm),
                        border: Border.all(
                          color: selected
                              ? context.accentText.withValues(alpha: 0.40)
                              : context.glassBorder,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Icon(
                        entry.icon,
                        size: 16,
                        color:
                            selected ? context.accentText : context.mutedText,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm + 2),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            entry.title,
                            style: TextStyle(
                              fontSize: AppTypography.body,
                              fontWeight:
                                  selected ? FontWeight.w700 : FontWeight.w600,
                              color: context.onSurface,
                            ),
                          ),
                          Text(
                            entry.subtitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: AppTypography.caption,
                              color: context.mutedText,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (entry.badge != null) ...[
                      const SizedBox(width: AppSpacing.sm),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: context.tonalSurface,
                          borderRadius: BorderRadius.circular(AppRadius.xs),
                          border: Border.all(color: context.glassBorder),
                        ),
                        child: Text(
                          entry.badge!,
                          style: TextStyle(
                            fontFamily: AppTypography.monoFont,
                            fontSize: AppTypography.label,
                            fontWeight: FontWeight.w700,
                            color: selected
                                ? context.accentText
                                : context.mutedText,
                          ),
                        ),
                      ),
                    ] else if (selected) ...[
                      const SizedBox(width: AppSpacing.sm),
                      DirIcon(
                        Icons.arrow_forward_rounded,
                        size: 14,
                        color: context.accentText,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
