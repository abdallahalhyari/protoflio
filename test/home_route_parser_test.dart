import 'package:flutter_test/flutter_test.dart';
import 'package:profile/features/about/presentation/about_navigation.dart';
import 'package:profile/features/engineering/presentation/engineering_navigation.dart';
import 'package:profile/features/shell/presentation/utils/home_route_parser.dart';
import 'package:profile/features/skills/presentation/skills_navigation.dart';

void main() {
  tearDown(() {
    aboutTabRequest.value = null;
    skillsCategoryRequest.value = null;
    engineeringTopicRequest.value = null;
  });

  group('HomeRouteParser', () {
    test('extracts primary section slugs from hashes', () {
      expect(HomeRouteParser.sectionFromHash(null), isNull);
      expect(HomeRouteParser.sectionFromHash(''), isNull);
      expect(HomeRouteParser.sectionFromHash('#'), isNull);
      expect(HomeRouteParser.sectionFromHash('#home'), 'home');
      expect(HomeRouteParser.sectionFromHash('work'), 'work');
      expect(HomeRouteParser.sectionFromHash('#work/nathealth'), 'work');
      expect(HomeRouteParser.sectionFromHash('#stack/security'), 'stack');
    });

    test('extracts case-study slugs only under work/', () {
      expect(HomeRouteParser.caseStudySlugFromHash(null), isNull);
      expect(HomeRouteParser.caseStudySlugFromHash('#home'), isNull);
      expect(HomeRouteParser.caseStudySlugFromHash('#work'), isNull);
      expect(HomeRouteParser.caseStudySlugFromHash('#work/'), isNull);
      expect(HomeRouteParser.caseStudySlugFromHash('#stack/mobile'), isNull);
      expect(
        HomeRouteParser.caseStudySlugFromHash('#work/nathealth'),
        'nathealth',
      );
      expect(HomeRouteParser.caseStudySlugFromHash('work/raqibjo'), 'raqibjo');
    });

    test('extracts trimmed non-empty sub-slugs', () {
      expect(HomeRouteParser.subSlugFromHash(null), isNull);
      expect(HomeRouteParser.subSlugFromHash('#stack'), isNull);
      expect(HomeRouteParser.subSlugFromHash('#stack/   '), isNull);
      expect(HomeRouteParser.subSlugFromHash('#stack/mobile'), 'mobile');
      expect(
        HomeRouteParser.subSlugFromHash('#engineering/nfc-apdu'),
        'nfc-apdu',
      );
    });

    test('applyAboutTabFromSection routes about, perspectives, and contact',
        () {
      HomeRouteParser.applyAboutTabFromSection('about');
      expect(aboutTabRequest.value, AboutTabs.profile);

      aboutTabRequest.value = null;
      HomeRouteParser.applyAboutTabFromSection('perspectives');
      expect(aboutTabRequest.value, AboutTabs.profile);

      aboutTabRequest.value = null;
      HomeRouteParser.applyAboutTabFromSection('contact');
      expect(aboutTabRequest.value, AboutTabs.contact);

      aboutTabRequest.value = null;
      HomeRouteParser.applyAboutTabFromSection('work');
      expect(aboutTabRequest.value, isNull);
    });

    test('applySectionSubRoute updates skills and engineering deep-link state',
        () {
      HomeRouteParser.applySectionSubRoute('#stack/security', 'Stack');
      expect(skillsCategoryRequest.value, 'Security & Protocols');

      skillsCategoryRequest.value = null;
      HomeRouteParser.applySectionSubRoute('#skills/mobile', 'skills');
      expect(skillsCategoryRequest.value, 'Mobile Systems');

      HomeRouteParser.applySectionSubRoute(
          '#engineering/nfc-apdu', 'Engineering');
      expect(engineeringTopicRequest.value, 2);

      skillsCategoryRequest.value = null;
      engineeringTopicRequest.value = null;
      HomeRouteParser.applySectionSubRoute('#stack/unknown', 'stack');
      HomeRouteParser.applySectionSubRoute(
          '#engineering/unknown', 'engineering');
      expect(skillsCategoryRequest.value, isNull);
      expect(engineeringTopicRequest.value, isNull);
    });
  });
}
