import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'helpers/test_data.dart';
import 'package:profile/l10n/app_localizations.dart';

import 'package:profile/features/experience/presentation/widgets/animated_experience_node.dart';
import 'package:profile/features/experience/presentation/widgets/credentials_bento_card.dart';
import 'package:profile/features/experience/presentation/widgets/experience_header.dart';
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
  group('Experience Widgets Test Suite', () {
    testWidgets('ExperienceHeader leads with just the section name',
        (tester) async {
      await tester.pumpWidget(_wrap(const ExperienceHeader(isDesktop: true)));
      await tester.pumpAndSettle();

      expect(find.text('Experience'), findsOneWidget);
    });

    testWidgets('CredentialsBentoCard renders Education & Certifications',
        (tester) async {
      await tester.pumpWidget(_wrap(
        const CredentialsBentoCard(
          isVisible: true,
          isDesktop: true,
        ),
      ));
      await tester.pumpAndSettle();

      expect(find.text('Education'), findsOneWidget);
      expect(find.text('Certifications'), findsOneWidget);
      expect(find.textContaining('Al-Hussein Bin Talal University'),
          findsOneWidget);
      expect(find.byKey(const Key('edu_raqibjo_link')), findsOneWidget);
      expect(find.textContaining('Udemy'), findsNothing);
      await tester.tap(find.text('Certifications'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Udemy'), findsWidgets);

      await tester.tap(find.byKey(const Key('edu_raqibjo_link')));
      await tester.pumpAndSettle();
      expect(find.text('RaqibJo case study'), findsOneWidget);
    });

    testWidgets('AnimatedExperienceNode renders experience card content',
        (tester) async {
      final exp = testExperience.first;
      await tester.pumpWidget(_wrap(
        AnimatedExperienceNode(
          exp: exp,
          isVisible: true,
          isDesktop: true,
        ),
      ));
      await tester.pumpAndSettle();

      expect(find.text(exp.company), findsOneWidget);
      expect(find.text(exp.role), findsOneWidget);
    });

    testWidgets(
        'AnimatedExperienceNode renders company website and linkedin action pills',
        (tester) async {
      final exp = testExperience.first;
      await tester.pumpWidget(_wrap(
        AnimatedExperienceNode(
          exp: exp,
          isVisible: true,
          isDesktop: true,
        ),
      ));
      await tester.pumpAndSettle();

      expect(find.textContaining('Replaced paper claims'), findsOneWidget);
      expect(find.text(exp.highlights.last), findsNothing);
      await tester.tap(find.text('Role details'));
      await tester.pumpAndSettle();
      expect(find.text(exp.highlights.last), findsOneWidget);
      expect(find.text('Website'), findsOneWidget);
      expect(find.text('LinkedIn'), findsOneWidget);
      expect(find.byIcon(Icons.language_rounded), findsOneWidget);
      expect(find.text('in'), findsOneWidget);
    });
  });
}
