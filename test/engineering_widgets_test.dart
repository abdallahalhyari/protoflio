import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/features/engineering/data/datasources/architecture_data.dart';
import 'package:profile/features/engineering/presentation/engineering_navigation.dart';
import 'package:profile/features/engineering/presentation/pages/engineering_page.dart';
import 'package:profile/features/engineering/presentation/widgets/architecture_details.dart';
import 'package:profile/features/engineering/presentation/widgets/layer_stack.dart';
import 'package:profile/features/engineering/presentation/widgets/architecture_topic_tabs.dart';
import 'package:profile/features/engineering/presentation/widgets/engineering_header.dart';
import 'package:profile/core/theme/app_theme.dart';

Widget _wrap(Widget child, [Size size = const Size(1200, 900)]) {
  return MaterialApp(
    theme: AppTheme.dark(),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: MediaQuery(
      data: MediaQueryData(size: size),
      child: Scaffold(body: SingleChildScrollView(child: child)),
    ),
  );
}

void main() {
  group('Engineering Widgets Test Suite', () {
    testWidgets('EngineeringHeader leads with the section name',
        (tester) async {
      await tester.pumpWidget(_wrap(const EngineeringHeader(isDesktop: true)));
      await tester.pumpAndSettle();

      expect(find.text('Engineering'), findsOneWidget);
    });

    testWidgets('Narrow topic menu and stepper share selection and wrap around',
        (tester) async {
      int selected = 0;
      await tester.pumpWidget(_wrap(
        StatefulBuilder(
          builder: (context, setState) {
            return ArchitectureTopicTabs(
              topics: kArchitectureTopics,
              selectedIndex: selected,
              onSelectTopic: (i) => setState(() => selected = i),
            );
          },
        ),
      ));
      await tester.pumpAndSettle();

      expect(find.textContaining('Offline-first sync'), findsNothing);
      expect(find.textContaining('01 / 10'), findsOneWidget);
      expect(find.textContaining('Clean architecture'), findsOneWidget);
      await tester.tap(find.text('Topic'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Clean architecture'), findsNWidgets(2));
      expect(find.textContaining('Offline-first sync'), findsOneWidget);

      await tester.tap(find.textContaining('Offline-first sync'));
      await tester.pumpAndSettle();

      expect(selected, 1);
      expect(find.textContaining('02 / 10'), findsOneWidget);
      expect(find.textContaining('Offline-first sync'), findsOneWidget);
      for (var i = 0; i < 2; i++) {
        await tester.tap(find.byTooltip('Previous topic'));
        await tester.pumpAndSettle();
      }
      expect(selected, kArchitectureTopics.length - 1);
      await tester.tap(find.byTooltip('Next topic'));
      await tester.pumpAndSettle();
      expect(selected, 0);
    });

    for (final code in ['ar', 'cs']) {
      testWidgets('Topic menu works at 320px with larger text in $code',
          (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = const Size(320, 568);
        tester.platformDispatcher.textScaleFactorTestValue = 1.5;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        final locale = Locale(code);
        final l10n = await AppLocalizations.delegate.load(locale);
        await tester.pumpWidget(MaterialApp(
          theme: AppTheme.light(),
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Padding(
              padding: const EdgeInsets.all(20),
              child: ArchitectureTopicTabs(
                topics: kArchitectureTopics,
                selectedIndex: 0,
                onSelectTopic: (_) {},
              ),
            ),
          ),
        ));
        await tester.pumpAndSettle();
        expect(find.text(l10n.engineeringTopic), findsOneWidget);
        await tester.sendKeyEvent(LogicalKeyboardKey.tab);
        await tester.pumpAndSettle();
        await tester.sendKeyEvent(LogicalKeyboardKey.enter);
        await tester.pumpAndSettle();
        expect(find.text(l10n.archTopicKeystore), findsOneWidget);
        expect(tester.takeException(), isNull);
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await tester.pumpAndSettle();
        expect(find.text(l10n.archTopicKeystore), findsNothing);
      });
    }

    testWidgets('LayerStack lists each layer in order and reveals its details',
        (tester) async {
      final topic = kArchitectureTopics.first;
      await tester.pumpWidget(_wrap(LayerStack(topic: topic)));
      await tester.pumpAndSettle();

      final tops = [
        for (final step in topic.diagramSteps)
          tester.getTopLeft(find.text(step.title)).dy,
      ];
      expect(tops, orderedEquals([...tops]..sort()));
      // No per-layer timing figures: they weren't measurements.
      expect(find.text('Latency target'), findsNothing);
      final step = topic.diagramSteps.first;
      expect(find.text(step.details), findsNothing);
      await tester.tap(find.text(step.title));
      await tester.pumpAndSettle();
      expect(find.text(step.details), findsOneWidget);
      expect(find.text(topic.diagramSteps.last.details), findsNothing);
    });

    testWidgets('ArchitectureDetails states why, the cost and where it ran',
        (tester) async {
      final topic = kArchitectureTopics[1]; // Offline-first sync
      await tester.pumpWidget(_wrap(ArchitectureDetails(topic: topic)));
      await tester.pumpAndSettle();

      // The heading is the topic's display name.
      expect(find.text('Offline-first sync'), findsOneWidget);
      expect(find.text(topic.category), findsOneWidget);
      expect(
        find.text(
          '${topic.diagramSteps.length} layers: ${topic.diagramSteps.first.layer} / ${topic.diagramSteps.last.layer}',
        ),
        findsOneWidget,
      );
      expect(
        find.text('Safeguards · ${topic.technicalHighlights.length}'),
        findsOneWidget,
      );
      expect(
          find.text(
              lookupAppLocalizations(const Locale('en')).archBriefOffline),
          findsOneWidget);
      expect(find.byType(LayerStack), findsNothing);
      expect(find.text(topic.summary), findsNothing);
      expect(find.text(topic.cost), findsNothing);
      await tester.tap(find.text('Technical details'));
      await tester.pumpAndSettle();
      expect(find.text(topic.summary), findsOneWidget);
      expect(find.text('Why this choice'), findsOneWidget);
      expect(find.text('What it costs'), findsOneWidget);
      expect(find.text(topic.cost), findsOneWidget);
      expect(find.text('Safeguards'), findsOneWidget);
      expect(find.text('Used at'), findsOneWidget);
      expect(find.text(topic.usedAt), findsOneWidget);
      expect(find.text('GitHub sample · Caching currencies in SQLite'),
          findsOneWidget);
    });

    test('every topic separates its cost from why it was chosen', () {
      for (final topic in kArchitectureTopics) {
        expect(topic.cost, isNotEmpty, reason: topic.id);
        expect(topic.whyChosen, isNot(contains('The cost')), reason: topic.id);
      }
    });

    testWidgets(
        'LayerStack trace control runs a finite signal trace and interrupts on tap',
        (tester) async {
      final topic = kArchitectureTopics.first;
      await tester.pumpWidget(_wrap(LayerStack(topic: topic)));
      await tester.pumpAndSettle();

      final traceButton = find.bySemanticsLabel(
        'Trace layers L1 to L${topic.diagramSteps.length}',
      );
      expect(traceButton, findsOneWidget);

      await tester.tap(traceButton);
      await tester.pump(const Duration(milliseconds: 250));
      // Finite trace settles cleanly without lingering tickers.
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      // Re-trigger trace and interrupt mid-flight by expanding a layer.
      await tester.tap(traceButton);
      await tester.pump(const Duration(milliseconds: 200));
      await tester.tap(find.text(topic.diagramSteps[1].title));
      await tester.pumpAndSettle();
      expect(find.text(topic.diagramSteps[1].details), findsOneWidget);
    });

    testWidgets(
        'Desktop topic list supports ArrowRight, ArrowLeft, End, and Home keys',
        (tester) async {
      int selected = 0;
      await tester.pumpWidget(_wrap(
        StatefulBuilder(
          builder: (context, setState) {
            return ArchitectureTopicTabs(
              topics: kArchitectureTopics,
              selectedIndex: selected,
              vertical: true,
              onSelectTopic: (i) => setState(() => selected = i),
            );
          },
        ),
      ));
      await tester.pumpAndSettle();

      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      expect(selected, 1);

      await tester.sendKeyEvent(LogicalKeyboardKey.end);
      await tester.pumpAndSettle();
      expect(selected, kArchitectureTopics.length - 1);

      await tester.sendKeyEvent(LogicalKeyboardKey.home);
      await tester.pumpAndSettle();
      expect(selected, 0);

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await tester.pumpAndSettle();
      expect(selected, kArchitectureTopics.length - 1);
    });

    testWidgets('EngineeringPage switches instantly on keyboard navigation',
        (tester) async {
      tester.view.devicePixelRatio = 1.0;
      tester.view.physicalSize = const Size(1280, 900);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(MaterialApp(
        theme: AppTheme.dark(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: EngineeringPage()),
      ));
      await tester.pumpAndSettle();

      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      await tester.pump();

      expect(find.byKey(const ValueKey('arch_topic_offline_first')),
          findsOneWidget);
      expect(find.byType(LayerStack), findsNothing);
      final switcher = tester.widget<AnimatedSwitcher>(
        find.byType(AnimatedSwitcher),
      );
      expect(switcher.duration, Duration.zero);
    });

    testWidgets(
        'LayerStack recovery mode and Expand all / Collapse all controls work',
        (tester) async {
      final topic = kArchitectureTopics.first;
      await tester.pumpWidget(_wrap(LayerStack(topic: topic)));
      await tester.pumpAndSettle();

      // Recovery mode flips trace direction LN -> L1 and runs a finite trace.
      await tester.tap(find.bySemanticsLabel('Recovery'));
      await tester.pump(const Duration(milliseconds: 200));
      expect(
        find.bySemanticsLabel(
            'Trace recovery L${topic.diagramSteps.length} to L1'),
        findsOneWidget,
      );
      await tester.pumpAndSettle();

      // Expand all reveals every tier's implementation notes.
      await tester.tap(find.bySemanticsLabel('Expand all'));
      await tester.pumpAndSettle();
      for (final step in topic.diagramSteps) {
        expect(find.text(step.details), findsOneWidget);
      }

      // Collapse all closes every tier again.
      await tester.tap(find.bySemanticsLabel('Collapse all'));
      await tester.pumpAndSettle();
      for (final step in topic.diagramSteps) {
        expect(find.text(step.details), findsNothing);
      }
    });

    testWidgets('EngineeringPage consumes engineeringTopicRequest deep links',
        (tester) async {
      tester.view.devicePixelRatio = 1.0;
      tester.view.physicalSize = const Size(1280, 900);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      engineeringTopicRequest.value = 2; // NFC smart cards (ISO 7816)
      addTearDown(() => engineeringTopicRequest.value = null);

      await tester.pumpWidget(MaterialApp(
        theme: AppTheme.dark(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: EngineeringPage()),
      ));
      await tester.pumpAndSettle();

      expect(engineeringTopicRequest.value, isNull);
      expect(find.text('NFC smart cards'), findsWidgets);
      await tester.tap(find.text('Interactive diagram'));
      await tester.pumpAndSettle();
      expect(find.byType(LayerStack), findsOneWidget);

      engineeringTopicRequest.value = 1; // Offline-first sync
      await tester.pumpAndSettle();
      expect(engineeringTopicRequest.value, isNull);
      expect(find.byKey(const ValueKey('arch_topic_offline_first')),
          findsOneWidget);
      expect(find.byType(LayerStack), findsNothing);
    });

    testWidgets(
        'EngineeringPage keeps the diagram collapsed until opened on wide desktop',
        (tester) async {
      tester.view.devicePixelRatio = 1.0;
      tester.view.physicalSize = const Size(1440, 900);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(MaterialApp(
        theme: AppTheme.dark(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: EngineeringPage()),
      ));
      await tester.pumpAndSettle();

      expect(find.byType(LayerStack), findsNothing);

      await tester.tap(find.text('Interactive diagram'));
      await tester.pumpAndSettle();
      expect(find.byType(LayerStack), findsOneWidget);
      await tester.tap(find.text('Interactive diagram'));
      await tester.pumpAndSettle();
      expect(find.byType(LayerStack), findsNothing);
    });

    test('engineering topics cover every portfolio company and RaqibJo', () {
      final combinedUsedAt =
          kArchitectureTopics.map((t) => t.usedAt).join(' | ');
      expect(combinedUsedAt, contains('NatHealth'));
      expect(combinedUsedAt, contains('ESKADENIA Software'));
      expect(combinedUsedAt, contains('Solutions Now IT'));
      expect(combinedUsedAt, contains('Future Advanced Internet Solutions'));
      expect(combinedUsedAt, contains('RaqibJo'));
    });
  });
}
