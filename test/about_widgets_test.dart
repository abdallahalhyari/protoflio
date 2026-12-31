import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:profile/features/contact/data/repositories/contact_repository_impl.dart';
import 'package:profile/features/contact/domain/repositories/contact_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profile/core/config/profile_links.dart';
import 'package:profile/core/theme/app_theme.dart';
import 'package:profile/features/about/presentation/about_navigation.dart';
import 'package:profile/features/about/presentation/pages/about_contact_page.dart';
import 'package:profile/features/about/presentation/pages/about_page.dart';
import 'package:profile/features/about/presentation/widgets/credential_sheet.dart';
import 'package:profile/l10n/app_localizations.dart';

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
  testWidgets('Recommendation credits its author and opens the CV profile',
      (tester) async {
    final opened = <String>[];
    await tester.pumpWidget(_wrap(CredentialSheet(
      isDesktop: true,
      part: CredentialSheetPart.holder,
      onOpenUrl: opened.add,
      onCopyEmail: () {},
      onOpenCv: () {},
      onSendEmail: () {},
    )));
    expect(find.text('Dina Ibrahim, PMP®'), findsOneWidget);
    expect(find.textContaining('welcomes any feedback'), findsOneWidget);
    await tester
        .ensureVisible(find.byKey(const Key('linkedin_recommendation')));
    await tester.tap(find.byKey(const Key('linkedin_recommendation')));
    expect(opened, [ProfileLinks.linkedIn]);
  });

  testWidgets('each inquiry opens its own editable mail draft', (tester) async {
    const repo = ContactRepositoryImpl();
    final opened = <String>[];
    await tester.pumpWidget(_wrap(RepositoryProvider<ContactRepository>.value(
      value: repo,
      child: CredentialSheet(
        isDesktop: true,
        part: CredentialSheetPart.reach,
        onOpenUrl: opened.add,
        onCopyEmail: () {},
        onOpenCv: () {},
        onSendEmail: () {},
      ),
    )));
    final tracks = repo.getInquiryTracks();
    const names = [
      'Job opportunity',
      'Architecture review',
      'App development',
      'Technical advice'
    ];
    for (final (index, track) in tracks.indexed) {
      await tester.tap(find.text('Email drafts'));
      await tester.pumpAndSettle();
      await tester.tap(find.text(names[index]));
      await tester.pumpAndSettle();
      final draft = Uri.parse(opened[index]);
      expect(draft.scheme, 'mailto');
      expect(draft.path, ProfileLinks.email);
      expect(draft.queryParameters,
          {'subject': track.subject, 'body': track.defaultBody});
    }
    expect(opened, hasLength(4));
  });

  group('About & contact credential sheet', () {
    testWidgets('desktop shows reach and holder halves on one sheet',
        (tester) async {
      await tester.pumpWidget(_wrap(const AboutContactPage()));
      await tester.pumpAndSettle();

      // Reach.
      expect(find.text('Start a conversation'), findsOneWidget);
      expect(find.textContaining(ProfileLinks.email), findsWidgets);
      expect(find.text('Send email'), findsOneWidget);
      expect(find.text('Replies within 24 hours, in English or Arabic'),
          findsOneWidget);

      expect(find.text('Abdallah Alhyari'), findsOneWidget);
      expect(find.text('Surname'), findsNothing);
      expect(find.text('Given name'), findsNothing);
      expect(find.text('Hiring summary'), findsOneWidget);
      expect(find.textContaining('I<JORMOBILEENG'), findsNothing);
    });

    testWidgets('drops the old executive chrome and invented stats',
        (tester) async {
      await tester.pumpWidget(_wrap(const AboutContactPage()));
      await tester.pumpAndSettle();

      for (final gone in [
        'STAFF / LEAD',
        'DIRECT EXECUTIVE EMAIL',
        'Offline SLA',
        'Active Users',
        'Production Apps',
      ]) {
        expect(find.text(gone), findsNothing, reason: gone);
      }
    });

    testWidgets('AboutPage wrapper renders the holder and the email',
        (tester) async {
      await tester.pumpWidget(_wrap(const AboutPage()));
      await tester.pumpAndSettle();

      expect(find.text('Abdallah Alhyari'), findsOneWidget);
      expect(find.textContaining(ProfileLinks.email), findsWidgets);
    });

    testWidgets('phone sections each get their own half, not the sheet twice',
        (tester) async {
      await tester.pumpWidget(_wrap(
        const AboutContactPage(
          isContinuousMobile: true,
          initialTab: AboutTabs.profile,
        ),
        const Size(390, 844),
      ));
      await tester.pumpAndSettle();
      expect(find.text('Abdallah Alhyari'), findsOneWidget);
      expect(find.text('Start a conversation'), findsNothing);
      expect(
        tester.widget<CredentialSheet>(find.byType(CredentialSheet)).part,
        CredentialSheetPart.holder,
      );

      await tester.pumpWidget(_wrap(
        const AboutContactPage(
          isContinuousMobile: true,
          initialTab: AboutTabs.contact,
        ),
        const Size(390, 844),
      ));
      await tester.pumpAndSettle();
      expect(find.text('Start a conversation'), findsOneWidget);
      expect(find.text('Abdallah Alhyari'), findsNothing);
    });

    testWidgets(
        'holder card surfaces role, Czech study permit and languages via RoleFitReadinessGrid',
        (tester) async {
      await tester.pumpWidget(_wrap(
        CredentialSheet(
          isDesktop: true,
          part: CredentialSheetPart.holder,
          onOpenUrl: (_) {},
          onCopyEmail: () {},
          onOpenCv: () {},
          onSendEmail: () {},
        ),
      ));
      await tester.pumpAndSettle();

      final l10n = lookupAppLocalizations(const Locale('en'));
      expect(find.text(l10n.quickProfileRole), findsOneWidget);
      expect(find.textContaining(l10n.introRoleLine), findsOneWidget);
      expect(find.text(l10n.heroFactPermitLabel), findsOneWidget);
      expect(find.text(l10n.cardFactPermitValue), findsOneWidget);
      expect(find.text(l10n.heroFactStudyLabel), findsOneWidget);
      expect(find.text(l10n.cardFactStudyValue), findsOneWidget);
      expect(find.text(l10n.heroFactLanguagesLabel), findsOneWidget);
      expect(find.text(l10n.heroFactLanguagesValue), findsOneWidget);
    });
  });
}
