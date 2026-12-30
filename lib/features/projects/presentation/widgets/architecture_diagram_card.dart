import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/widgets/specular_spotlight.dart';

/// Descriptor for a single node inside [ArchitectureFlowDiagram].
@immutable
class FlowDiagramNode {
  const FlowDiagramNode(this.label, this.icon);

  final String label;
  final IconData icon;
}

/// One sequential step inside [ArchitectureFlowDiagram]: either a single node
/// or a vertical pair of parallel nodes (optionally connected with fork lines).
@immutable
class FlowDiagramStage {
  const FlowDiagramStage.single(FlowDiagramNode node)
      : primary = node,
        secondary = null,
        forkIncomingArrow = false;

  const FlowDiagramStage.branch(
    FlowDiagramNode top,
    FlowDiagramNode bottom, {
    this.forkIncomingArrow = false,
  })  : primary = top,
        secondary = bottom;

  final FlowDiagramNode primary;
  final FlowDiagramNode? secondary;
  final bool forkIncomingArrow;

  bool get isBranch => secondary != null;
}

/// Shared surface card shell for architecture topology diagrams across Work and
/// Case Studies, with optional mono header strip and spotlight gradient.
class ArchitectureDiagramCard extends StatelessWidget {
  const ArchitectureDiagramCard({
    super.key,
    required this.semanticsLabel,
    required this.title,
    required this.isDesktop,
    required this.isDark,
    required this.child,
    this.showTitle = true,
    this.excludeInnerSemantics = true,
    this.crossAxisAlignment = CrossAxisAlignment.stretch,
  });

  final String semanticsLabel;
  final String title;
  final bool isDesktop;
  final bool isDark;
  final bool showTitle;
  final bool excludeInnerSemantics;
  final CrossAxisAlignment crossAxisAlignment;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final line = context.sequenceLine;
    final body = Column(
      crossAxisAlignment: crossAxisAlignment,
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
                  title,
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
        child,
      ],
    );

    return Semantics(
      container: true,
      label: semanticsLabel,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: SpecularSpotlight(
          borderRadius: AppRadius.card,
          tint: line,
          child: Container(
            padding:
                EdgeInsets.all(isDesktop ? AppSpacing.md + 2 : AppSpacing.smd),
            decoration: context.elevatedStockDecoration(radius: AppRadius.card),
            child: excludeInnerSemantics ? ExcludeSemantics(child: body) : body,
          ),
        ),
      ),
    );
  }
}
