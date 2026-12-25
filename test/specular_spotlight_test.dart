import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profile/core/theme/app_theme.dart';
import 'package:profile/shared/widgets/specular_spotlight.dart';

void main() {
  group('SpecularSpotlight', () {
    testWidgets('tracks mouse hover and exits cleanly in dark and light mode',
        (tester) async {
      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await gesture.addPointer(location: Offset.zero);
      addTearDown(gesture.removePointer);

      for (final theme in [AppTheme.dark(), AppTheme.light()]) {
        await tester.pumpWidget(
          MaterialApp(
            theme: theme,
            home: const Scaffold(
              body: Center(
                child: SizedBox(
                  width: 240,
                  height: 160,
                  child: SpecularSpotlight(
                    child: ColoredBox(color: Colors.black),
                  ),
                ),
              ),
            ),
          ),
        );

        final center = tester.getCenter(find.byType(SpecularSpotlight));
        await gesture.moveTo(center);
        await tester.pump();
        await gesture.moveTo(center + const Offset(20, 12));
        await tester.pump();
        await gesture.moveTo(Offset.zero);
        await tester.pump();

        expect(tester.takeException(), isNull);
      }
    });

    testWidgets('bypasses hover paint cleanly when reduceMotion is active',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.dark(),
          home: const MediaQuery(
            data: MediaQueryData(disableAnimations: true),
            child: Scaffold(
              body: Center(
                child: SizedBox(
                  width: 200,
                  height: 120,
                  child: SpecularSpotlight(
                    child: Text('Reduced'),
                  ),
                ),
              ),
            ),
          ),
        ),
      );

      expect(find.text('Reduced'), findsOneWidget);
      expect(
        find.descendant(
          of: find.byType(SpecularSpotlight),
          matching: find.byType(MouseRegion),
        ),
        findsNothing,
      );
    });
  });
}
