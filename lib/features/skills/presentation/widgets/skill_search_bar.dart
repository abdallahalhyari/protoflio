import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/l10n/app_localizations.dart';

import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/tokens.dart';

/// Glassmorphic, real-time search and filter bar for the Skills matrix.
/// Includes interactive query input, instant clear action, and live count badge.
class SkillSearchBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;
  final int totalCount;
  final int filteredCount;
  final bool isDesktop;

  const SkillSearchBar({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onClear,
    required this.totalCount,
    required this.filteredCount,
    required this.isDesktop,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    final isFiltered =
        controller.text.trim().isNotEmpty || filteredCount < totalCount;

    return LayoutBuilder(
      builder: (context, constraints) {
        final maxBadgeWidth = constraints.maxWidth.isFinite
            ? constraints.maxWidth * 0.4
            : double.infinity;
        return Container(
          height: 46,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
          decoration: BoxDecoration(
            color: context.cardGlass,
            borderRadius: BorderRadius.circular(AppRadius.control),
            border: Border.all(
              color: isFiltered
                  ? scheme.primary.withValues(alpha: 0.75)
                  : context.glassBorderStrong,
              width: isFiltered ? 1.25 : 1.0,
            ),
          ),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 8, end: 8),
                child: Icon(
                  Icons.search_rounded,
                  size: 18,
                  color: isFiltered ? context.accentText : context.mutedText,
                ),
              ),
              Expanded(
                child: TextField(
                  controller: controller,
                  onChanged: onChanged,
                  style: TextStyle(
                    fontSize: AppTypography.body,
                    fontWeight: FontWeight.w500,
                    color: context.onSurface,
                  ),
                  cursorColor: scheme.primary,
                  decoration: InputDecoration(
                    hintText: l10n.skillsSearchHint,
                    hintStyle: TextStyle(
                      fontSize:
                          isDesktop ? AppTypography.body : AppTypography.label,
                      color: context.mutedText,
                      fontWeight: FontWeight.w400,
                    ),
                    filled: false,
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    disabledBorder: InputBorder.none,
                    errorBorder: InputBorder.none,
                    focusedErrorBorder: InputBorder.none,
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),
              if (controller.text.isNotEmpty)
                IconButton(
                  icon: const Icon(Icons.close_rounded, size: 16),
                  tooltip: l10n.skillsClearSearch,
                  padding: EdgeInsets.zero,
                  constraints:
                      const BoxConstraints(minWidth: 32, minHeight: 32),
                  color: context.mutedText,
                  onPressed: () {
                    SoundService.instance.playClick();
                    onClear();
                  },
                ),
              const SizedBox(width: 4),
              // Live results count badge. Secondary to the field itself, so
              // long translations or large text ellipsize it rather than
              // squeezing the input to nothing.
              ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxBadgeWidth),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: isFiltered
                        ? scheme.primary.withValues(alpha: isDark ? 0.18 : 0.12)
                        : context.tonalSurface,
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (isFiltered) ...[
                        Container(
                          width: 5,
                          height: 5,
                          decoration: BoxDecoration(
                            color: scheme.primary,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                      ],
                      Flexible(
                        // Its own node, announced when it changes; merged
                        // into the field it doubled the field's name.
                        child: Semantics(
                          container: true,
                          liveRegion: true,
                          child: Text(
                            isFiltered
                                ? l10n.skillsCountFiltered(
                                    filteredCount, totalCount)
                                : l10n.skillsCountAll(totalCount),
                            maxLines: 1,
                            softWrap: false,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: AppTypography.label,
                              fontWeight: FontWeight.w700,
                              fontFeatures: const [
                                FontFeature.tabularFigures()
                              ],
                              color: isFiltered
                                  ? scheme.primary
                                  : scheme.onSurface.withValues(alpha: 0.7),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
