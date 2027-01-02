import 'package:flutter/material.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/projects/domain/entities/project.dart';
import 'package:profile/features/projects/presentation/widgets/featured_demo_card.dart';
import 'package:profile/features/projects/presentation/widgets/interactive_project_card.dart';
import 'package:profile/features/projects/presentation/widgets/raqibjo_showcase_card.dart';
import 'package:profile/features/projects/presentation/widgets/work_section_band.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/staggered_entrance.dart';

/// Desktop Editorial Gallery Showcase: renders all four production case studies
/// immediately in an equal-height 2×2 visual gallery grid, followed by a
/// paired independent & graduation showcase row (`Mizan ERP` + `RaqibJo`).
class WorkGallery extends StatelessWidget {
  const WorkGallery({
    super.key,
    required this.projects,
    this.compact = false,
    this.revealVisible = true,
  });

  final List<Project> projects;
  final bool compact;
  final bool revealVisible;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final gap = compact ? AppSpacing.md : AppSpacing.lg;
    Widget card(int index) => InteractiveProjectCard(
          key: ValueKey('work_gallery_card_$index'),
          project: projects[index],
          index: index,
          scheme: scheme,
          isDesktop: true,
          fillHeight: true,
        );
    final rows = <Widget>[];
    for (var i = 0; i < projects.length; i += 2) {
      if (i > 0) rows.add(SizedBox(height: gap));
      final hasSecond = i + 1 < projects.length;
      final rowIndex = i ~/ 2;
      // Asymmetric editorial split on wide desktop breaks uniform 2×2 grid
      // monotony while keeping each row side-by-side and equal-height.
      final firstFlex = compact ? 1 : (rowIndex.isEven ? 7 : 5);
      final secondFlex = compact ? 1 : (rowIndex.isEven ? 5 : 7);
      rows.add(
        StaggeredEntrance(
          isVisible: revealVisible,
          delayMs: rowIndex * 45,
          slideOffset: 8.0,
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(flex: firstFlex, child: card(i)),
                SizedBox(width: gap),
                Expanded(
                  flex: secondFlex,
                  child: hasSecond ? card(i + 1) : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Column(
      key: const Key('work_gallery'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        WorkSectionBand(label: loc.workBandClientEyebrow),
        ...rows,
        SizedBox(height: compact ? AppSpacing.xl : AppSpacing.xxl),
        WorkSectionBand(label: loc.workBandIndependentEyebrow),
        StaggeredEntrance(
          isVisible: revealVisible,
          delayMs: 90,
          slideOffset: 8.0,
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: FeaturedDemoCard(isDesktop: !compact),
                ),
                SizedBox(width: gap),
                Expanded(
                  child: RaqibJoShowcaseCard(isDesktop: !compact),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
