import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profile/core/theme/app_theme.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/utils/external_url.dart';
import 'package:profile/shared/widgets/portfolio_dialog.dart';

Widget _wrap(Widget child) => MaterialApp(
      theme: AppTheme.dark(),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: child),
    );

void main() {
  testWidgets('openExternalUrl rejects invalid scheme and surfaces warn toast',
      (tester) async {
    bool? result;
    await tester.pumpWidget(_wrap(Builder(
      builder: (context) => ElevatedButton(
        onPressed: () async {
          result = await openExternalUrl(context, 'not a valid url ::');
        },
        child: const Text('open'),
      ),
    )));

    await tester.tap(find.text('open'));
    await tester.pump();

    expect(result, isFalse);
    expect(
      find.textContaining('not a valid url ::'),
      findsOneWidget,
    );
  });

  testWidgets('openExternalUrl launches valid https URL cleanly',
      (tester) async {
    final launched = <String>[];
    final messenger = tester.binding.defaultBinaryMessenger;
    const channel = MethodChannel('plugins.flutter.io/url_launcher');
    messenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'launch' || call.method == 'launchUrl') {
        launched.add((call.arguments as Map)['url'] as String);
        return true;
      }
      return true;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

    bool? result;
    await tester.pumpWidget(_wrap(Builder(
      builder: (context) => ElevatedButton(
        onPressed: () async {
          result = await openExternalUrl(context, 'https://alhyari.web.app/');
        },
        child: const Text('launch'),
      ),
    )));

    await tester.tap(find.text('launch'));
    await tester.pump();

    expect(result, isTrue);
    expect(launched, ['https://alhyari.web.app/']);
  });

  testWidgets('PortfolioCloseButton pops the active route on tap',
      (tester) async {
    await tester.pumpWidget(_wrap(Builder(
      builder: (context) => ElevatedButton(
        onPressed: () => showPortfolioDialog<void>(
          context: context,
          builder: (_) => const Dialog(child: PortfolioCloseButton()),
        ),
        child: const Text('show'),
      ),
    )));

    await tester.tap(find.text('show'));
    await tester.pumpAndSettle();
    expect(find.byType(PortfolioCloseButton), findsOneWidget);

    await tester.tap(find.byType(PortfolioCloseButton));
    await tester.pumpAndSettle();
    expect(find.byType(PortfolioCloseButton), findsNothing);
  });
}
