import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profile/shared/widgets/detail_disclosure.dart';

void main() {
  testWidgets('Keyboard toggles details immediately with reduced motion',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: MediaQuery(
        data: MediaQueryData(disableAnimations: true),
        child: Scaffold(
          body: DetailDisclosure(
            label: 'Implementation',
            children: [Text('Offline sync')],
          ),
        ),
      ),
    ));
    final detail = find.text('Offline sync');
    expect(detail, findsNothing);
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    expect(detail, findsOneWidget);
    final fade =
        find.ancestor(of: detail, matching: find.byType(FadeTransition)).first;
    expect(tester.widget<FadeTransition>(fade).opacity.value, 1);
    expect(
        tester.widget<AnimatedRotation>(find.byType(AnimatedRotation)).duration,
        Duration.zero);
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.pump();
    expect(detail, findsNothing);
  });

  testWidgets('Details reverse mid-transition without remounting content',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: DetailDisclosure(
            label: 'Read more',
            children: [SizedBox(height: 150, child: Text('More'))]),
      ),
    ));
    final button = find.text('Read more');
    final detail = find.text('More');
    final row = find.byType(DetailDisclosure);
    final start = tester.getSize(row).height;
    await tester.tap(button);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 60));
    final mid = tester.getSize(row).height;
    expect(mid, inExclusiveRange(start, start + 150));
    final body = tester.element(detail);
    await tester.tap(button);
    await tester.pump();
    expect(tester.getSize(row).height, closeTo(mid, 0.1));
    await tester.pump(const Duration(milliseconds: 20));
    expect(tester.getSize(row).height, lessThan(mid));
    await tester.tap(button);
    await tester.pumpAndSettle();
    expect(tester.element(detail), same(body));
    await tester.tap(button);
    await tester.pumpAndSettle();
    expect(detail, findsNothing);
    expect(tester.getSize(row).height, start);
  });
}
