import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter_test/flutter_test.dart';
import 'package:profile/core/theme/app_theme.dart';
import 'package:profile/features/intro/presentation/widgets/intro_cta_row.dart';
import 'package:profile/l10n/app_localizations.dart';

void main() {
  testWidgets('the cover offers only work and contact', (tester) async {
    var work = 0, contact = 0;
    await tester.pumpWidget(MaterialApp(
      theme: AppTheme.dark(),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: Center(
          child: IntroCtaRow(
            onViewWork: () => work++,
            onContact: () => contact++,
          ),
        ),
      ),
    ));
    final l10n = lookupAppLocalizations(const Locale('en'));

    expect(find.text(l10n.viewMyWork), findsOneWidget);
    expect(find.text(l10n.introEmailMe), findsOneWidget);
    expect(find.text(l10n.introDownloadResume), findsNothing);
    for (final gone in [
      l10n.quickProfileTitle,
      l10n.quickProfileVcard,
      'Copy email',
      'LinkedIn',
      'GitHub',
    ]) {
      expect(find.text(gone), findsNothing, reason: gone);
    }
    expect(find.byIcon(Icons.arrow_forward_rounded), findsOneWidget);

    await tester.tap(find.text(l10n.viewMyWork));
    await tester.tap(find.text(l10n.introEmailMe));
    expect(work, 1);
    expect(contact, 1);
  });

  for (final locale in ['en', 'ar', 'cs']) {
    for (final reduced in [false, true]) {
      testWidgets(
          'Work arrow follows $locale direction and keeps target still, reduced=$reduced',
          (tester) async {
        await tester.pumpWidget(MaterialApp(
          locale: Locale(locale),
          theme: AppTheme.light(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
              body: MediaQuery(
            data: MediaQueryData(disableAnimations: reduced),
            child:
                Center(child: IntroCtaRow(onViewWork: () {}, onContact: () {})),
          )),
        ));
        await tester.pumpAndSettle();
        final label =
            find.text(lookupAppLocalizations(Locale(locale)).viewMyWork);
        final arrow = find.byIcon(Icons.arrow_forward_rounded);
        final from = tester.getCenter(arrow);
        final target = tester.getCenter(label);
        final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
        await mouse.addPointer(location: Offset.zero);
        addTearDown(mouse.removePointer);
        await mouse.moveTo(target);
        await tester.pumpAndSettle();
        expect(tester.getCenter(label), target);
        expect(
            tester.getCenter(arrow).dx - from.dx,
            reduced
                ? isZero
                : locale == 'ar'
                    ? lessThan(0)
                    : greaterThan(0));
        final mail = find.byIcon(Icons.mail_outline_rounded);
        final contact =
            find.text(lookupAppLocalizations(Locale(locale)).introEmailMe);
        final iconPosition = tester.getCenter(mail);
        final contactPosition = tester.getCenter(contact);
        await mouse.moveTo(contactPosition);
        await tester.pumpAndSettle();
        expect(tester.getCenter(contact), contactPosition);
        expect(tester.getCenter(mail).dy,
            reduced ? equals(iconPosition.dy) : lessThan(iconPosition.dy));
      });
    }
  }
}
