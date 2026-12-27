import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profile/core/theme/app_theme.dart';
import 'package:profile/shared/widgets/tactile_interaction.dart';
import 'package:profile/shared/widgets/tactile_step_button.dart';

Widget _wrap(
  Widget child, {
  TextDirection textDirection = TextDirection.ltr,
  bool disableAnimations = false,
}) {
  return MaterialApp(
    theme: AppTheme.dark(),
    home: Directionality(
      textDirection: textDirection,
      child: MediaQuery(
        data: MediaQueryData(
          size: const Size(800, 600),
          disableAnimations: disableAnimations,
        ),
        child: Scaffold(body: Center(child: child)),
      ),
    ),
  );
}

void main() {
  group('Tactile interaction primitives', () {
    testWidgets('TactileInkWell tracks mouse hover, focus, and pointer tap',
        (tester) async {
      bool? lastHovered;
      bool? lastFocused;
      bool? stepWasKeyboard;

      await tester.pumpWidget(_wrap(
        TactileInkWell(
          hoveredScale: 1.04,
          onStepTap: (kb) => stepWasKeyboard = kb,
          builder: (context, hovered, focused) {
            lastHovered = hovered;
            lastFocused = focused;
            return const SizedBox(width: 80, height: 44, child: Text('Tap'));
          },
        ),
      ));
      await tester.pumpAndSettle();
      expect(lastHovered, isFalse);
      expect(lastFocused, isFalse);

      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: Offset.zero);
      addTearDown(mouse.removePointer);

      await mouse.moveTo(tester.getCenter(find.text('Tap')));
      await tester.pumpAndSettle();
      expect(lastHovered, isTrue);

      await mouse.moveTo(Offset.zero);
      await tester.pumpAndSettle();
      expect(lastHovered, isFalse);

      await tester.tap(find.text('Tap'));
      await tester.pumpAndSettle();
      expect(stepWasKeyboard, isFalse);
    });

    testWidgets('TactileInkWell reports keyboard activation as isKeyboard=true',
        (tester) async {
      final focusNode = FocusNode();
      addTearDown(focusNode.dispose);
      bool? stepWasKeyboard;

      await tester.pumpWidget(_wrap(
        TactileInkWell(
          focusNode: focusNode,
          onStepTap: (kb) => stepWasKeyboard = kb,
          builder: (context, hovered, focused) =>
              const SizedBox(width: 80, height: 44, child: Text('Step')),
        ),
      ));

      focusNode.requestFocus();
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();

      expect(stepWasKeyboard, isTrue);
    });

    testWidgets('TactileStepButton invokes tooltip, callback, and RTL nudge',
        (tester) async {
      var tapped = 0;

      await tester.pumpWidget(_wrap(
        TactileStepButton(
          tooltip: 'Next topic',
          icon: Icons.arrow_forward_rounded,
          nudgeDirection: true,
          onPressed: () => tapped++,
        ),
        textDirection: TextDirection.rtl,
      ));
      await tester.pumpAndSettle();

      expect(find.byTooltip('Next topic'), findsOneWidget);

      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: Offset.zero);
      addTearDown(mouse.removePointer);
      await mouse.moveTo(tester.getCenter(find.byType(TactileStepButton)));
      await tester.pumpAndSettle();

      final slide = tester.widget<AnimatedSlide>(find.byType(AnimatedSlide));
      expect(slide.offset.dx, lessThan(0));

      await tester.tap(find.byType(TactileStepButton));
      await tester.pumpAndSettle();
      expect(tapped, 1);
    });

    testWidgets(
        'HoverNudgeIcon & TactilePressWrapper handle hover & red-motion',
        (tester) async {
      bool? hoveredState;

      await tester.pumpWidget(_wrap(
        HoverNudgeIcon(
          builder: (context, wrapIcon) => Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Go'),
              wrapIcon(const Icon(Icons.open_in_new_rounded)),
            ],
          ),
        ),
        disableAnimations: true,
      ));

      await tester.pumpWidget(_wrap(
        TactilePressWrapper(
          onHoverChanged: (v) => hoveredState = v,
          child: const Text('PressMe'),
        ),
        disableAnimations: true,
      ));

      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: Offset.zero);
      addTearDown(mouse.removePointer);
      await mouse.moveTo(tester.getCenter(find.text('PressMe')));
      await tester.pumpAndSettle();
      expect(hoveredState, isTrue);

      final scale = tester.widget<AnimatedScale>(find.byType(AnimatedScale));
      expect(scale.duration, Duration.zero);
    });
  });
}
