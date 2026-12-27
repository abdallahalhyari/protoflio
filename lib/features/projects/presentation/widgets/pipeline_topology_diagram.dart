import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/projects/domain/entities/project.dart';
import 'package:profile/features/projects/presentation/widgets/architecture_flow_diagram.dart';
import 'package:profile/shared/widgets/directional_icon.dart';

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

  static const double _rowMinWidth = 480;

  @override
  Widget build(BuildContext context) {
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

    return ArchitectureDiagramCard(
      semanticsLabel:
          'Pipeline architecture for ${project.name}: stages: ${pipeline.join(" to ")}',
      title: 'Production pipeline topology',
      isDesktop: isDesktop,
      isDark: isDark,
      showTitle: showTitle,
      excludeInnerSemantics: false,
      crossAxisAlignment: CrossAxisAlignment.start,
      child: LayoutBuilder(
        builder: (context, c) {
          if (c.maxWidth < _rowMinWidth) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (int i = 0; i < pipeline.length; i++) ...[
                  stage(i, pipeline[i]),
                  if (i < pipeline.length - 1)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Icon(
                        Icons.arrow_downward_rounded,
                        size: 16,
                        color: line,
                      ),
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
                    child: DirIcon(
                      Icons.arrow_forward_rounded,
                      size: 15,
                      color: line,
                    ),
                  ),
              ],
            ],
          );
        },
      ),
    );
  }
}
