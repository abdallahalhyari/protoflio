import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profile/core/theme/app_theme.dart';
import 'package:profile/features/projects/presentation/widgets/architecture_flow_diagram.dart';

Widget _wrapDiagram(
  Widget child, {
  double width = 900,
  bool dark = true,
  TextDirection textDirection = TextDirection.ltr,
}) {
  return MaterialApp(
    theme: dark ? AppTheme.dark() : AppTheme.light(),
    home: Directionality(
      textDirection: textDirection,
      child: Scaffold(
        body: Center(
          child: SizedBox(width: width, child: child),
        ),
      ),
    ),
  );
}

final _stages = [
  const FlowDiagramStage.single(
    FlowDiagramNode('Client Request', Icons.phone_android_rounded),
  ),
  const FlowDiagramStage.branch(
    FlowDiagramNode('Encrypted Cache', Icons.storage_rounded),
    FlowDiagramNode('Remote API', Icons.cloud_done_rounded),
    forkIncomingArrow: true,
  ),
  const FlowDiagramStage.single(
    FlowDiagramNode('Audit Trail', Icons.verified_user_rounded),
  ),
];

void main() {
  group('ArchitectureFlowDiagram', () {
    testWidgets('renders stages horizontally with fork arrows on wide desktop',
        (tester) async {
      await tester.pumpWidget(_wrapDiagram(
        ArchitectureFlowDiagram(
          semanticsLabel: 'Sample pipeline diagram',
          title: 'PIPELINE TOPOLOGY',
          stages: _stages,
          isDesktop: true,
          isDark: true,
        ),
        width: 800,
      ));
      await tester.pumpAndSettle();

      expect(find.text('PIPELINE TOPOLOGY'), findsOneWidget);
      expect(find.text('Client Request'), findsOneWidget);
      expect(find.text('Encrypted Cache'), findsOneWidget);
      expect(find.text('Remote API'), findsOneWidget);
      expect(find.text('Audit Trail'), findsOneWidget);
      expect(find.byIcon(Icons.arrow_downward_rounded), findsNothing);
      expect(find.bySemanticsLabel('Sample pipeline diagram'), findsOneWidget);
    });

    testWidgets('switches to stacked column layout on narrow widths',
        (tester) async {
      await tester.pumpWidget(_wrapDiagram(
        ArchitectureFlowDiagram(
          semanticsLabel: 'Mobile stacked diagram',
          title: 'MOBILE PIPELINE',
          stages: _stages,
          isDesktop: false,
          isDark: false,
          showTitle: false,
        ),
        width: 420,
        dark: false,
      ));
      await tester.pumpAndSettle();

      expect(find.text('MOBILE PIPELINE'), findsNothing);
      expect(find.byIcon(Icons.arrow_downward_rounded), findsNWidgets(2));
      expect(find.text('Encrypted Cache'), findsOneWidget);
      expect(find.text('Remote API'), findsOneWidget);
    });

    testWidgets('renders fork arrows cleanly in RTL layouts', (tester) async {
      await tester.pumpWidget(_wrapDiagram(
        ArchitectureFlowDiagram(
          semanticsLabel: 'RTL pipeline diagram',
          title: 'RTL FLOW',
          stages: _stages,
          isDesktop: true,
          isDark: true,
        ),
        width: 800,
        textDirection: TextDirection.rtl,
      ));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text('Audit Trail'), findsOneWidget);
    });
  });
}
