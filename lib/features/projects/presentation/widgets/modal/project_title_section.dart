import 'package:flutter/material.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/features/projects/presentation/utils/project_copy.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/projects/domain/entities/project.dart';

class ProjectTitleSection extends StatelessWidget {
  const ProjectTitleSection({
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
    final loc = AppLocalizations.of(context)!;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: Text(
            localizedProjectName(loc, project),
            style: TextStyle(
              fontFamily: AppTypography.headingFamily(rtl: rtl),
              color: context.onSurface,
              fontSize: isDesktop
                  ? (rtl ? AppTypography.projectTitle : AppTypography.display)
                  : (rtl ? AppTypography.heading : AppTypography.projectTitle),
              fontWeight: rtl ? FontWeight.w600 : FontWeight.w400,
              letterSpacing: rtl ? 0 : -0.6,
              height: rtl ? 1.18 : 1.06,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          localizedProjectTagline(loc, project),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: context.onSurface,
            fontSize: isDesktop ? AppTypography.body : AppTypography.label,
            height: 1.4,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
