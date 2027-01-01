import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profile/features/shell/presentation/controllers/section_scroll_coordinator.dart';

void main() {
  testWidgets('tracking resumes when an interrupted target is unavailable',
      (tester) async {
    final first = GlobalKey();
    final second = GlobalKey();
    final missing = GlobalKey();
    final active = ValueNotifier<int>(0);
    final showTop = ValueNotifier<bool>(false);
    late BuildContext pageContext;

    final coordinator = SectionScrollCoordinator(
      pageIndex: active,
      sectionKeys: [first, second, missing],
      showScrollToTop: showTop,
      sectionCount: 3,
      contextOf: () => pageContext,
      isMounted: () => true,
      focusKeyboardNav: () {},
      onScheduleSettle: (page, {pushHistory = false}) {},
      onCancelSettle: () {},
      onRememberSection: (page) async {},
    );
    addTearDown(() {
      coordinator.dispose();
      active.dispose();
      showTop.dispose();
    });

    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Builder(builder: (context) {
          pageContext = context;
          return SingleChildScrollView(
            controller: coordinator.controller,
            child: Column(children: [
              SizedBox(key: first, height: 800),
              SizedBox(key: second, height: 800),
            ]),
          );
        }),
      ),
    ));

    coordinator.scrollTo(1);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(coordinator.controller.offset, greaterThan(0));

    coordinator.scrollTo(2);
    await tester.pump();
    await tester.pump();
    coordinator.controller.jumpTo(0);
    await tester.pump();
    await tester.pump();

    expect(active.value, 0);
  });
}
