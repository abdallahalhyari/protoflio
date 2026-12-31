import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/shell/presentation/widgets/mobile_nav_sheet.dart';
import 'package:profile/shared/widgets/directional_icon.dart';
import 'package:profile/shared/widgets/tactile_interaction.dart';

/// One section in the menu: its number, title and what's in it. The
/// section on screen is marked in platinum/graphite, the site's colour for position.
class NavSectionRow extends StatelessWidget {
  const NavSectionRow({
    super.key,
    required this.item,
    required this.isActive,
    required this.onSelect,
  });

  final NavSectionItem item;
  final bool isActive;
  final VoidCallback onSelect;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final here = context.sequenceLine;

    return Semantics(
      selected: isActive,
      child: TactilePressWrapper(
        pressedScale: 0.985,
        releaseDuration: AppMotion.snap,
        child: InkWell(
          onTap: onSelect,
          borderRadius: BorderRadius.circular(AppRadius.control),
          child: Container(
            constraints: const BoxConstraints(minHeight: 56),
            decoration: isActive
                ? BoxDecoration(
                    color: here.withValues(alpha: isDark ? 0.10 : 0.08),
                    borderRadius: BorderRadius.circular(AppRadius.control),
                    border: Border.all(
                      color: here.withValues(alpha: isDark ? 0.30 : 0.24),
                    ),
                  )
                : null,
            clipBehavior: isActive ? Clip.antiAlias : Clip.none,
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (isActive) Container(width: 2.5, color: here),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.smd,
                        vertical: AppSpacing.smd,
                      ),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 32,
                            child: Text(
                              item.number,
                              style: TextStyle(
                                fontFamily: AppTypography.monoFont,
                                fontSize: AppTypography.body,
                                fontWeight: isActive
                                    ? FontWeight.w700
                                    : FontWeight.w600,
                                height: 1.45,
                                fontFeatures: const [
                                  FontFeature.tabularFigures(),
                                ],
                                color: isActive ? here : context.mutedText,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  item.title,
                                  style: TextStyle(
                                    fontSize: AppTypography.lead,
                                    fontWeight: FontWeight.w700,
                                    height: 1.3,
                                    color: isActive ? here : context.onSurface,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  item.subtitle,
                                  style: TextStyle(
                                    fontSize: AppTypography.label + 1,
                                    height: 1.4,
                                    color: context.mutedText,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          if (isActive)
                            Container(
                              width: 14,
                              height: 14,
                              decoration: BoxDecoration(
                                color: here.withValues(alpha: 0.18),
                                shape: BoxShape.circle,
                              ),
                              alignment: Alignment.center,
                              child: Container(
                                width: 6,
                                height: 6,
                                decoration: BoxDecoration(
                                  color: here,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            )
                          else
                            DirIcon(
                              Icons.chevron_right_rounded,
                              size: 16,
                              color: context.mutedText.withValues(alpha: 0.5),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
