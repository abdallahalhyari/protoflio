import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';

/// Mode toggle bar switching between Quick Summary and the structured CV view.
class QuickProfileModeTabs extends StatelessWidget {
  const QuickProfileModeTabs({
    super.key,
    required this.showCvPreview,
    required this.summaryLabel,
    required this.cvLabel,
    required this.accent,
    required this.onChanged,
  });

  final bool showCvPreview;
  final String summaryLabel;
  final String cvLabel;
  final Color accent;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: context.tonalSurface,
        borderRadius: BorderRadius.circular(AppRadius.control),
        border: Border.all(color: context.glassBorder),
      ),
      child: Row(
        children: [
          Expanded(
            child: _ProfileTabButton(
              key: const Key('quick_profile_tab_summary'),
              label: summaryLabel,
              icon: Icons.fact_check_rounded,
              selected: !showCvPreview,
              accent: accent,
              onTap: () => onChanged(false),
            ),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: _ProfileTabButton(
              key: const Key('quick_profile_tab_cv'),
              label: cvLabel,
              icon: Icons.description_rounded,
              selected: showCvPreview,
              accent: accent,
              onTap: () => onChanged(true),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileTabButton extends StatelessWidget {
  const _ProfileTabButton({
    super.key,
    required this.label,
    required this.icon,
    required this.selected,
    required this.accent,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final Color accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: Material(
        color: selected
            ? accent.withValues(alpha: isDark ? 0.16 : 0.10)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 40),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: AppSpacing.xs,
              ),
              child: ExcludeSemantics(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      icon,
                      size: 15,
                      color: selected ? accent : context.mutedText,
                    ),
                    const SizedBox(width: AppSpacing.xs + 2),
                    Flexible(
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: AppTypography.caption,
                          fontWeight:
                              selected ? FontWeight.w700 : FontWeight.w600,
                          color:
                              selected ? context.onSurface : context.mutedText,
                        ),
                      ),
                    ),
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
