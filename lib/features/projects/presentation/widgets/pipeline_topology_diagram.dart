import 'package:flutter/material.dart';

import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/projects/domain/entities/project.dart';
import 'package:profile/shared/widgets/directional_icon.dart';
import 'package:profile/shared/widgets/specular_spotlight.dart';

/// A project's pipeline as its stages in order, joined by arrows: a row
/// where they fit, a column on narrow screens.
class PipelineTopologyDiagram extends StatelessWidget {
  final Project project;
  final bool isDesktop;
  final bool isDark;

  const PipelineTopologyDiagram({
    super.key,
    required this.project,
    required this.isDesktop,
    required this.isDark,
    this.showTitle = true,
  });

  /// Off where a heading above already names the diagram (case studies).
  final bool showTitle;

  /// Below this width the stages stack.
  static const double _rowMinWidth = 480;

  @override
  Widget build(BuildContext context) {
    // Keyed on the company, which is stable; project names get rewritten.
    // Only projects with a hand-drawn pipeline are listed — the rest show
    // their own stack, which comes from the project data and so can't drift.
    final pipeline = switch (project.company) {
      'NatHealth' => const [
          'NFC APDU',
          'Keystore JWT',
          'SQLCipher DB',
          'WorkManager',
          'HTTPS TPA',
        ],
      'ESKADENIA Software' => const [
          'Feature PKG',
          'MVVM Models',
          'Service Locator',
          'Cache Store',
          'Hospital REST',
        ],
      _ => project.stack.take(5).toList(),
    };

    final line = isDark ? AppColors.tealLight : AppColors.tealDeep;

    Widget stage(int index, String label) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
          decoration: BoxDecoration(
            color: isDark
                ? Colors.white.withValues(alpha: 0.035)
                : AppColors.paper.withValues(alpha: 0.75),
            borderRadius: BorderRadius.circular(AppRadius.smd),
            border: Border.all(color: context.glassBorder),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                (index + 1).toString().padLeft(2, '0'),
                style: TextStyle(
                  fontFamily: AppTypography.monoFont,
                  color: context.accentText,
                  fontSize: AppTypography.label,
                  fontWeight: FontWeight.w700,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              const SizedBox(width: 7),
              Flexible(
                child: Text(
                  label,
                  style: TextStyle(
                    color: context.onSurface.withValues(alpha: 0.9),
                    fontSize: AppTypography.label,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        );

    return Semantics(
      container: true,
      label:
          'Pipeline architecture for ${project.name}: stages: ${pipeline.join(" to ")}',
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: SpecularSpotlight(
          borderRadius: AppRadius.card,
          tint: line,
          child: Container(
            padding:
                EdgeInsets.all(isDesktop ? AppSpacing.md + 2 : AppSpacing.smd),
            decoration: BoxDecoration(
              color: context.cardGlass,
              gradient: isDark
                  ? const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [AppColors.darkCardHover, AppColors.darkCard],
                      stops: [0.0, 0.5],
                    )
                  : null,
              borderRadius: BorderRadius.circular(AppRadius.card),
              border: Border.all(color: context.glassBorder),
              boxShadow: isDark
                  ? AppElevation.floating(true)
                  : AppElevation.subtle(false),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (showTitle) ...[
                  Row(
                    children: [
                      Container(
                        width: 3,
                        height: 13,
                        decoration: BoxDecoration(
                          color: context.accentText,
                          borderRadius: BorderRadius.circular(AppRadius.xxs),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Production pipeline topology',
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: AppTypography.monoFont,
                            color: context.accentText,
                            fontSize: AppTypography.label,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.6,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
                LayoutBuilder(builder: (context, c) {
                  // A row while every stage fits; a column on narrow screens
                  // rather than a row that hides stages off the edge.
                  if (c.maxWidth < _rowMinWidth) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (int i = 0; i < pipeline.length; i++) ...[
                          stage(i, pipeline[i]),
                          if (i < pipeline.length - 1)
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: Icon(Icons.arrow_downward_rounded,
                                  size: 16, color: line),
                            ),
                        ],
                      ],
                    );
                  }
                  return Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 4,
                    runSpacing: 8,
                    children: [
                      for (int i = 0; i < pipeline.length; i++) ...[
                        stage(i, pipeline[i]),
                        if (i < pipeline.length - 1)
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: DirIcon(Icons.arrow_forward_rounded,
                                size: 15, color: line),
                          ),
                      ],
                    ],
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
