import 'package:flutter/material.dart';
import 'package:profile/shared/widgets/editorial_chip.dart';

class ProjectTechStackSection extends StatelessWidget {
  const ProjectTechStackSection({
    super.key,
    required this.stack,
    required this.isDesktop,
    required this.isDark,
    required this.scheme,
  });

  final List<String> stack;
  final bool isDesktop;
  final bool isDark;
  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        for (final tech in stack)
          EditorialChip(
            label: tech,
            tone: ChipTone.neutral,
            variant: ChipVariant.outline,
            dense: true,
          ),
      ],
    );
  }
}
