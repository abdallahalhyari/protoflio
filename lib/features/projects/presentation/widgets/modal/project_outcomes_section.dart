import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/projects/domain/entities/project.dart';
import 'package:profile/features/projects/presentation/widgets/project_dossier_card.dart';

class ProjectOutcomesSection extends StatelessWidget {
  const ProjectOutcomesSection({
    super.key,
    required this.project,
    required this.isDesktop,
    required this.isDark,
  });

  final Project project;
  final bool isDesktop;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final accent = context.sequenceLine;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (int i = 0; i < project.highlights.length; i++)
          ProjectHighlightRow(
            highlight: project.highlights[i],
            isDesktop: isDesktop,
            isDark: isDark,
          ),
        if (project.results != null && project.results!.isNotEmpty) ...[
          const SizedBox(height: 6),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 18,
                height: 18,
                margin: const EdgeInsetsDirectional.only(top: 1, end: 8),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: isDark ? 0.14 : 0.10),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: accent.withValues(alpha: isDark ? 0.30 : 0.24),
                  ),
                ),
                alignment: Alignment.center,
                child: Icon(Icons.check_rounded, color: accent, size: 11),
              ),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Measurable outcome: ',
                        style: TextStyle(
                          color: accent,
                          fontSize: AppTypography.label,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      TextSpan(
                        text: project.results!.first,
                        style: TextStyle(
                          color: context.onSurface,
                          fontSize: AppTypography.label,
                        ),
                      ),
                    ],
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}
