import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profile/core/theme/app_theme.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_eskadenia.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_nathealth.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_proof_links.dart';
import 'package:profile/features/engineering/data/datasources/architecture_data.dart';
import 'package:profile/features/engineering/presentation/widgets/architecture_details.dart';
import 'package:profile/features/experience/presentation/widgets/card/experience_card_content.dart';
import 'package:profile/l10n/app_localizations.dart';

import 'helpers/test_data.dart';

Widget _host(Widget child) {
  return MaterialApp(
    theme: AppTheme.dark(),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(body: SingleChildScrollView(child: child)),
  );
}

void main() {
  group('resolveCaseStudyProofs', () {
    test('resolves single, multi-employer, all-employer, and unknown sources',
        () {
      expect(
        resolveCaseStudyProofs('NatHealth (Ring App)').map((t) => t.slug),
        equals(['nathealth']),
      );
      expect(
        resolveCaseStudyProofs('ESKADENIA Software & Solutions Now IT')
            .map((t) => t.slug),
        equals(['eskadenia', 'solutions']),
      );
      expect(
        resolveCaseStudyProofs('All four employers').map((t) => t.slug),
        equals(['nathealth', 'eskadenia', 'solutions', 'fais']),
      );
      expect(
        resolveCaseStudyProofs('RaqibJo (Al-Hussein Bin Talal University)')
            .map((t) => t.slug),
        equals(['raqibjo']),
      );
      expect(resolveCaseStudyProofs('Foundations'), isEmpty);

      for (final topic in kArchitectureTopics) {
        expect(
          resolveCaseStudyProofs(topic.usedAt),
          isNotEmpty,
          reason: '${topic.id} should resolve at least one case study proof',
        );
      }
    });
  });

  group('CaseStudyProofLinks navigation & UI integration', () {
    testWidgets('tapping proof pill navigates cleanly to target case study',
        (tester) async {
      await tester.pumpWidget(_host(
        const CaseStudyProofLinks(
          source: 'ESKADENIA Software & Solutions Now IT',
          origin: 'test',
          useCaseStudyTitle: true,
        ),
      ));
      await tester.pumpAndSettle();

      expect(find.text('ESKADENIA Software case study'), findsOneWidget);
      expect(find.text('Solutions Now IT case study'), findsOneWidget);

      await tester.tap(find.text('ESKADENIA Software case study'));
      await tester.pumpAndSettle();

      expect(find.byType(EskadeniaCaseStudy), findsOneWidget);
      Navigator.of(tester.element(find.byType(EskadeniaCaseStudy))).pop();
      await tester.pumpAndSettle();
    });

    testWidgets('ArchitectureDetails opens NatHealth case study from Used at',
        (tester) async {
      await tester.pumpWidget(_host(
        ArchitectureDetails(topic: kArchitectureTopics.first),
      ));
      await tester.pumpAndSettle();

      final pill =
          find.byKey(const ValueKey('proof_link_engineering_nathealth'));
      expect(pill, findsOneWidget);
      await tester.tap(pill);
      await tester.pumpAndSettle();

      expect(find.byType(NatHealthCaseStudy), findsOneWidget);
      Navigator.of(tester.element(find.byType(NatHealthCaseStudy))).pop();
      await tester.pumpAndSettle();
    });

    testWidgets('Experience CardContent exposes Read case study action',
        (tester) async {
      final exp = testExperience.first;
      await tester.pumpWidget(_host(
        CardContent(
          exp: exp,
          scheme: AppTheme.dark().colorScheme,
          isDesktop: true,
          isCurrent: true,
          isDark: true,
        ),
      ));
      await tester.pumpAndSettle();

      final pill =
          find.byKey(const ValueKey('proof_link_experience_nathealth'));
      expect(pill, findsOneWidget);
      await tester.tap(pill);
      await tester.pumpAndSettle();

      expect(find.byType(NatHealthCaseStudy), findsOneWidget);
      Navigator.of(tester.element(find.byType(NatHealthCaseStudy))).pop();
      await tester.pumpAndSettle();
    });
  });
}
