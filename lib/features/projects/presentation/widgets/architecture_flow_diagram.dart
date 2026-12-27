import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/widgets/directional_icon.dart';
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
    final line = isDark ? AppColors.tealLight : AppColors.tealDeep;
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
            child: excludeInnerSemantics ? ExcludeSemantics(child: body) : body,
          ),
        ),
      ),
    );
  }
}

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
    final line = isDark ? AppColors.tealLight : AppColors.tealDeep;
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

class _ForkArrows extends StatelessWidget {
  const _ForkArrows({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final paint = SizedBox(
      width: 24,
      height: 82,
      child: CustomPaint(painter: _ForkPainter(color)),
    );
    return rtl
        ? Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()..scaleByDouble(-1.0, 1.0, 1.0, 1.0),
            child: paint,
          )
        : paint;
  }
}

class _ForkPainter extends CustomPainter {
  _ForkPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = color
      ..strokeWidth = 1.6
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final midY = size.height / 2;
    final stemX = size.width * 0.42;
    final topY = size.height * 0.24;
    final botY = size.height * 0.76;
    final endX = size.width - 2;

    final path = Path()
      ..moveTo(0, midY)
      ..lineTo(stemX, midY)
      ..moveTo(stemX, topY)
      ..lineTo(stemX, botY)
      ..moveTo(stemX, topY)
      ..lineTo(endX, topY)
      ..moveTo(stemX, botY)
      ..lineTo(endX, botY);
    canvas.drawPath(path, p);

    for (final y in [topY, botY]) {
      final tip = Path()
        ..moveTo(endX - 4, y - 3.5)
        ..lineTo(endX, y)
        ..lineTo(endX - 4, y + 3.5);
      canvas.drawPath(tip, p);
    }
  }

  @override
  bool shouldRepaint(_ForkPainter old) => old.color != color;
}
