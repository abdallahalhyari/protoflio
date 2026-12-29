import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/widgets/conditional_blur.dart';

import 'package:profile/features/shell/presentation/widgets/nav_sheet/nav_sheet_header.dart';
import 'package:profile/features/shell/presentation/widgets/nav_sheet/nav_sheet_section_row.dart';
import 'package:profile/features/shell/presentation/widgets/nav_sheet/nav_sheet_bottom_actions.dart';

/// One row of the menu: a section of the page, in page order.
class NavSectionItem {
  final int index;
  final String title;
  final String subtitle;

  const NavSectionItem({
    required this.index,
    required this.title,
    required this.subtitle,
  });

  /// Matches the pager's "02 / 07".
  String get number => (index + 1).toString().padLeft(2, '0');
}

/// The phone menu: the page's sections as a numbered list (the same
/// numbers the pager shows), then the CV and profiles.
class MobileNavSheet extends StatelessWidget {
  final int activeIndex;
  final ValueChanged<int> onSelectSection;
  final VoidCallback onDownloadResume;

  const MobileNavSheet({
    super.key,
    required this.activeIndex,
    required this.onSelectSection,
    required this.onDownloadResume,
  });

  static List<NavSectionItem> getSections(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final rows = [
      (l.navSectionCover, l.navSubCover),
      (l.navSectionWork, l.navSubWork),
      (l.navSectionExperience, l.navSubExperience),
      (l.navSectionStack, l.navSubStack),
      (l.navSectionEngineering, l.navSubEngineering),
      (l.navSectionAbout, l.navSubAbout),
      (l.navSectionContact, l.navSubContact),
    ];
    return [
      for (var i = 0; i < rows.length; i++)
        NavSectionItem(index: i, title: rows[i].$1, subtitle: rows[i].$2),
    ];
  }

  static void show(
    BuildContext context, {
    required int activeIndex,
    required ValueChanged<int> onSelectSection,
    required VoidCallback onDownloadResume,
  }) {
    SoundService.instance.playClick();
    final reduceMotion = AppMedia.reduceMotion(context);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.75),
      sheetAnimationStyle: reduceMotion
          ? AnimationStyle.noAnimation
          : const AnimationStyle(
              duration: AppMotion.entry,
              reverseDuration: AppMotion.snap,
              curve: AppMotion.drawer,
              reverseCurve: AppMotion.easeOutSnappy,
            ),
      builder: (_) => MobileNavSheet(
        activeIndex: activeIndex,
        onSelectSection: onSelectSection,
        onDownloadResume: onDownloadResume,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final navItems = getSections(context);

    return RepaintBoundary(
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: context.modalSurface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          border: Border.all(color: context.glassBorder),
          boxShadow: AppElevation.sheet(isDark),
        ),
        child: ConditionalBlur(
          sigma: 20,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 10),
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: isDark ? Colors.white24 : Colors.black26,
                      borderRadius: BorderRadius.circular(AppRadius.xxs),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                SheetHeader(isDark: isDark),
                const SizedBox(height: 14),
                Container(height: 1, color: context.divider),
                Flexible(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.md,
                              vertical: AppSpacing.sm),
                          child: Column(
                            children: [
                              for (final item in navItems) ...[
                                if (item.index != 0)
                                  Divider(height: 1, color: context.divider),
                                NavSectionRow(
                                  item: item,
                                  isActive: activeIndex == item.index,
                                  onSelect: () {
                                    HapticFeedback.selectionClick();
                                    SoundService.instance.playClick();
                                    Navigator.of(context).pop();
                                    onSelectSection(item.index);
                                  },
                                ),
                              ],
                            ],
                          ),
                        ),
                        Divider(height: 1, color: context.divider),
                        const SizedBox(height: AppSpacing.smd),
                        BottomActions(onDownloadResume: onDownloadResume),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
