import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/projects/presentation/widgets/architecture_diagram_card.dart';
import 'package:profile/shared/widgets/directional_icon.dart';

export 'package:profile/features/projects/presentation/widgets/architecture_diagram_card.dart';

part 'architecture_flow_fork_painter.dart';

/// Shared responsive node-and-arrow architecture diagram supporting linear
/// chains and side-by-side parallel branches.
class ArchitectureFlowDiagram extends StatelessWidget {
  const ArchitectureFlowDiagram({
    super.key,
    required this.semanticsLabel,
    required this.title,
    required this.stages,
    required this.isDesktop,
    required this.isDark,
    this.showTitle = true,
    this.rowMinWidth = 640,
  });

  final String semanticsLabel;
  final String title;
  final List<FlowDiagramStage> stages;
  final bool isDesktop;
  final bool isDark;
  final bool showTitle;
  final double rowMinWidth;

  @override
  Widget build(BuildContext context) {
    final line = context.sequenceLine;
    return ArchitectureDiagramCard(
      semanticsLabel: semanticsLabel,
      title: title,
      isDesktop: isDesktop,
      isDark: isDark,
      showTitle: showTitle,
      child: LayoutBuilder(
        builder: (context, c) => c.maxWidth >= rowMinWidth
            ? _buildRow(context, line)
            : _buildColumn(context, line),
      ),
    );
  }

  Widget _buildRow(BuildContext context, Color line) {
    Widget arrow() => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: DirIcon(Icons.arrow_forward_rounded, size: 16, color: line),
        );
    final hasFork = stages.any((s) => s.forkIncomingArrow);
    final row = Row(
      children: [
        for (var i = 0; i < stages.length; i++) ...[
          if (i > 0)
            stages[i].forkIncomingArrow
                ? Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: _ForkArrows(color: line),
                  )
                : arrow(),
          Expanded(
            child: stages[i].isBranch
                ? Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _nodeCard(context, stages[i].primary, line),
                      const SizedBox(height: 6),
                      _nodeCard(context, stages[i].secondary!, line),
                    ],
                  )
                : _nodeCard(context, stages[i].primary, line),
          ),
        ],
      ],
    );
    return hasFork ? IntrinsicHeight(child: row) : row;
  }

  Widget _buildColumn(BuildContext context, Color line) {
    Widget arrow() => Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Icon(Icons.arrow_downward_rounded, size: 16, color: line),
        );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < stages.length; i++) ...[
          if (i > 0) arrow(),
          if (stages[i].isBranch)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: _nodeCard(
                      context,
                      stages[i].primary,
                      line,
                      inline: true,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: _nodeCard(
                      context,
                      stages[i].secondary!,
                      line,
                      inline: true,
                    ),
                  ),
                ],
              ),
            )
          else
            _nodeCard(context, stages[i].primary, line, inline: true),
        ],
      ],
    );
  }

  Widget _nodeCard(
    BuildContext context,
    FlowDiagramNode node,
    Color line, {
    bool inline = false,
  }) {
    final text = Text(
      node.label,
      textAlign: inline ? TextAlign.start : TextAlign.center,
      style: TextStyle(
        fontSize: AppTypography.label,
        fontWeight: FontWeight.w600,
        color: context.onSurface.withValues(alpha: 0.85),
        height: 1.3,
      ),
    );
    final iconWell = Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        color: line.withValues(alpha: isDark ? 0.14 : 0.10),
        shape: BoxShape.circle,
        border: Border.all(
          color: line.withValues(alpha: isDark ? 0.28 : 0.22),
        ),
      ),
      alignment: Alignment.center,
      child: Icon(node.icon, size: 15, color: line),
    );
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withValues(alpha: 0.035)
            : AppColors.paper.withValues(alpha: 0.75),
        borderRadius: BorderRadius.circular(AppRadius.smd),
        border: Border.all(color: context.glassBorder),
      ),
      child: inline
          ? Row(
              children: [
                iconWell,
                const SizedBox(width: AppSpacing.sm),
                Expanded(child: text),
              ],
            )
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                iconWell,
                const SizedBox(height: 6),
                text,
              ],
            ),
    );
  }
}
