import 'package:flutter/material.dart';
import 'package:profile/shared/widgets/editorial_chip.dart';

class ProjectTechStackSection extends StatelessWidget {
  const ProjectTechStackSection({
    super.key,
    required this.stack,
  });

  final List<String> stack;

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
