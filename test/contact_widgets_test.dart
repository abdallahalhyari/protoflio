import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart' show Animate;
import 'package:profile/core/theme/tokens.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profile/core/config/profile_links.dart';
import 'package:profile/core/theme/app_theme.dart';
import 'package:profile/features/about/presentation/pages/about_contact_page.dart';
import 'package:profile/features/about/presentation/widgets/credential_sheet.dart';
import 'package:profile/features/contact/presentation/widgets/contact_dispatch_art.dart';
import 'package:profile/features/contact/presentation/widgets/vcard_qr_dialog.dart';
import 'package:profile/l10n/app_localizations.dart';

Widget _wrap(
  Widget child, [
  Size size = const Size(1200, 900),
  Locale? locale,
]) {
  return MaterialApp(
    theme: AppTheme.dark(),
    locale: locale,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: MediaQuery(
      data: MediaQueryData(size: size),
      child: Scaffold(body: SingleChildScrollView(child: child)),
    ),
  );
}

Future<void> _showMore(WidgetTester tester) async {
  final l10n =
      AppLocalizations.of(tester.element(find.byType(CredentialSheet)))!;
  final button = find.text(l10n.contactMore);
  await tester.ensureVisible(button);
  await tester.tap(button);
  await tester.pumpAndSettle();
}

void main() {
  group('Contact Widgets Test Suite', () {
    for (final locale in const [Locale('en'), Locale('ar'), Locale('cs')]) {
      testWidgets(
          'Copy email confirms in place and resets in ${locale.languageCode}',
          (tester) async {
        const size = Size(320, 720);
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = size;
        addTearDown(tester.view.reset);
        final messenger = tester.binding.defaultBinaryMessenger;
        final values = <String>[];
        messenger.setMockMethodCallHandler(SystemChannels.platform,
            (call) async {
          if (call.method == 'Clipboard.setData') {
            values.add((call.arguments as Map)['text'] as String);
          }
          return null;
        });
        addTearDown(() =>
            messenger.setMockMethodCallHandler(SystemChannels.platform, null));
        final reduced = locale.languageCode == 'ar';
        await tester.pumpWidget(_wrap(
            MediaQuery(
              data: MediaQueryData(size: size, disableAnimations: reduced),
              child: const AboutContactPage(),
            ),
            size,
            locale));
        await tester.pumpAndSettle();
        final l10n = lookupAppLocalizations(locale);
        final copy = find.byTooltip(l10n.contactCopyAddressBtn);
        final confirmed = find.byTooltip(l10n.contactCopied);
        await tester.ensureVisible(copy);
        final before = tester.getRect(copy);
        final address =
            tester.getRect(find.textContaining(ProfileLinks.email).first);
        expect(before.center.dy, closeTo(address.center.dy, 1));
        expect(before.width, greaterThanOrEqualTo(44));
        expect(before.height, greaterThanOrEqualTo(44));
        await tester.tap(copy);
        await tester.pump();
        expect(values, [ProfileLinks.email]);
        expect(confirmed, findsOneWidget);
        expect(find.byType(SnackBar), findsNothing);
        expect(
            find.descendant(
                of: find.byType(CredentialSheet),
                matching: find.byType(Animate)),
            reduced ? findsNothing : findsOneWidget);
        expect(tester.getRect(confirmed), before);
        await tester.pump(const Duration(seconds: 2));
        await tester.tap(confirmed);
        await tester.pump();
        await tester.pump(const Duration(seconds: 1));
        expect(values, [ProfileLinks.email, ProfileLinks.email]);
        expect(confirmed, findsOneWidget);
        await tester.pump(AppMotion.toast);
        expect(copy, findsOneWidget);
        expect(confirmed, findsNothing);
      });
    }
    testWidgets('Clipboard rejection keeps copy available and shows a fallback',
        (tester) async {
      final messenger = tester.binding.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
        if (call.method == 'Clipboard.setData') {
          throw PlatformException(code: 'denied');
        }
        return null;
      });
      addTearDown(() =>
          messenger.setMockMethodCallHandler(SystemChannels.platform, null));
      await tester.pumpWidget(_wrap(const AboutContactPage()));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Copy address'));
      await tester.pumpAndSettle();
      expect(find.text('Copied'), findsNothing);
      expect(find.text('Copy address'), findsOneWidget);
      expect(
          find.text(
              lookupAppLocalizations(const Locale('en')).contactCopyFailed),
          findsOneWidget);
    });

    testWidgets('AboutContactPage lists every way to reach the holder',
        (tester) async {
      await tester.pumpWidget(_wrap(const AboutContactPage()));
      await tester.pumpAndSettle();

      expect(find.textContaining(ProfileLinks.email), findsWidgets);
      expect(find.textContaining(ProfileLinks.phoneDisplay), findsNothing);
      expect(find.text('CV'), findsOneWidget);
      expect(find.text('LinkedIn'), findsOneWidget);
      await _showMore(tester);
      expect(find.textContaining(ProfileLinks.phoneDisplay), findsWidgets);
      expect(find.text('LinkedIn'), findsOneWidget);
      expect(find.text('WhatsApp'), findsOneWidget);
      expect(find.text('CV'), findsOneWidget);
      expect(find.text('Call'), findsOneWidget);
      // Re-added on request after an earlier removal (3c00809), along with
      // the hiring summary and contact card that left the cover.
      expect(find.text('GitHub'), findsOneWidget);
      expect(find.text('Hiring summary'), findsOneWidget);
      expect(find.text('Contact card'), findsOneWidget);
    });

    testWidgets('channel rows open their links; the phone row has two',
        (tester) async {
      final opened = <String>[];
      var cv = 0;
      await tester.pumpWidget(_wrap(
        CredentialSheet(
          part: CredentialSheetPart.reach,
          isDesktop: true,
          onSendEmail: () {},
          onCopyEmail: () {},
          onOpenUrl: opened.add,
          onOpenCv: () => cv++,
        ),
      ));
      await tester.pumpAndSettle();

      await _showMore(tester);
      for (final text in ['LinkedIn', 'WhatsApp', 'Call', 'CV']) {
        await tester.ensureVisible(find.text(text));
        await tester.tap(find.text(text));
        await tester.pump();
      }

      expect(opened, [
        ProfileLinks.linkedIn,
        ProfileLinks.whatsApp,
        'tel:${ProfileLinks.phoneRaw}',
      ]);
      expect(cv, 1);
    });

    testWidgets('GitHub, hiring summary and contact card rows work',
        (tester) async {
      final opened = <String>[];
      await tester.pumpWidget(_wrap(
        CredentialSheet(
          part: CredentialSheetPart.reach,
          isDesktop: true,
          onSendEmail: () {},
          onCopyEmail: () {},
          onOpenUrl: opened.add,
          onOpenCv: () {},
        ),
      ));
      await tester.pumpAndSettle();
      final l10n = lookupAppLocalizations(const Locale('en'));

      await tester.ensureVisible(find.text('GitHub'));
      await tester.tap(find.text('GitHub'));
      expect(opened, [ProfileLinks.github]);

      await tester.ensureVisible(find.text(l10n.quickProfileTitle));
      await tester.tap(find.text(l10n.quickProfileTitle));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('quick_profile')), findsOneWidget);
      expect(find.text(l10n.cardFactPermitValue), findsOneWidget);
      expect(find.text(l10n.cardFactStudyValue), findsOneWidget);
      expect(find.text(l10n.heroFactLanguagesValue), findsOneWidget);
      Navigator.of(tester.element(find.byKey(const Key('quick_profile'))))
          .pop();
      await tester.pumpAndSettle();

      await _showMore(tester);
      await tester.ensureVisible(find.text(l10n.contactVcard));
      await tester.tap(find.text(l10n.contactVcard));
      await tester.pumpAndSettle();
      expect(find.text(l10n.vcardDialogTitle), findsOneWidget);
    });

    testWidgets('AboutContactPage stays readable on compact Arabic RTL',
        (tester) async {
      await tester.pumpWidget(
        _wrap(
          const AboutContactPage(),
          const Size(390, 844),
          const Locale('ar'),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        Directionality.of(tester.element(find.byType(AboutContactPage))),
        TextDirection.rtl,
      );
      expect(find.textContaining(ProfileLinks.email), findsWidgets);
      // Labels are localized; the holder's name comes from the Arabic ARB.
      await _showMore(tester);
      expect(find.text('واتساب'), findsOneWidget);
      expect(find.textContaining('الحياري'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets(
        'ContactDispatchCard & ContactlessChipEmblem react to email copy state',
        (tester) async {
      final messenger = tester.binding.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(
          SystemChannels.platform, (call) async => null);
      addTearDown(() =>
          messenger.setMockMethodCallHandler(SystemChannels.platform, null));

      await tester.pumpWidget(_wrap(const AboutContactPage()));
      await tester.pumpAndSettle();

      expect(find.byType(ContactDispatchCard), findsOneWidget);
      expect(find.byType(ContactlessChipEmblem), findsOneWidget);
      expect(find.byType(ContactPortraitPlate), findsOneWidget);
      expect(
        tester
            .widget<ContactDispatchCard>(find.byType(ContactDispatchCard))
            .copied,
        isFalse,
      );

      await tester.tap(find.text('Copy address'));
      await tester.pump();
      expect(
        tester
            .widget<ContactDispatchCard>(find.byType(ContactDispatchCard))
            .copied,
        isTrue,
      );
      expect(
        tester
            .widget<ContactlessChipEmblem>(find.byType(ContactlessChipEmblem))
            .copied,
        isTrue,
      );

      await tester.pump(AppMotion.toast);
      expect(
        tester
            .widget<ContactDispatchCard>(find.byType(ContactDispatchCard))
            .copied,
        isFalse,
      );
    });

    testWidgets(
        'VCardQrDialog localizes holder name in Arabic RTL and confirms copy',
        (tester) async {
      final messenger = tester.binding.defaultBinaryMessenger;
      String? clipboardText;
      messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
        if (call.method == 'Clipboard.setData') {
          clipboardText = (call.arguments as Map)['text'] as String;
        }
        return null;
      });
      addTearDown(() =>
          messenger.setMockMethodCallHandler(SystemChannels.platform, null));

      final l10n = lookupAppLocalizations(const Locale('ar'));
      await tester.pumpWidget(
        _wrap(
          const VCardQrDialog(),
          const Size(390, 844),
          const Locale('ar'),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        find.text('${l10n.cardGivenName} ${l10n.cardSurname}'),
        findsOneWidget,
      );
      expect(find.byType(ContactlessChipEmblem), findsOneWidget);

      await tester.tap(find.text(l10n.vcardCopyText));
      await tester.pump();
      expect(clipboardText, VCardQrDialog.vCardData);
      expect(
        tester
            .widget<ContactlessChipEmblem>(find.byType(ContactlessChipEmblem))
            .copied,
        isTrue,
      );

      await tester.pump(AppMotion.toast);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  });
}
