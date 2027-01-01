import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profile/main.dart';
import 'package:profile/features/shell/presentation/controllers/home_controller.dart';
import 'package:profile/features/shell/presentation/widgets/desktop_home_layout.dart';
import 'helpers/test_data.dart';

int _activeSection(WidgetTester tester) =>
    HomeController.of(tester.element(find.byType(DesktopHomeLayout)))
        .pageIndex
        .value;

void main() {
  // The page-turn transformer drops its effects under reduced motion, but
  // the page itself used to slide a full screen height on every turn.
  testWidgets('desktop section jumps respect reduced motion', (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1.0;
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);

    await tester.pumpWidget(PortfolioApp(
      projectRepo: TestProjectRepository(),
      experienceRepo: TestExperienceRepository(),
      skillRepo: TestSkillRepository(),
    ));
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }

    await tester.sendKeyEvent(LogicalKeyboardKey.digit3);
    await tester.pump(); // one frame, no animation time
    expect(_activeSection(tester), 2);

    await tester.sendKeyEvent(LogicalKeyboardKey.digit6);
    await tester.pump();
    expect(_activeSection(tester), 5);
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
  });
}
