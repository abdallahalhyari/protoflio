import 'package:flutter_test/flutter_test.dart';
import 'package:profile/core/services/url_sync_service.dart';
import 'package:profile/features/engineering/presentation/engineering_navigation.dart';
import 'package:profile/features/skills/presentation/skills_navigation.dart';

void main() {
  final svc = UrlSyncService.instance;

  group('UrlSyncService.hashToIndex', () {
    test('exact match returns index', () {
      expect(svc.hashToIndex('home'), 0);
      expect(svc.hashToIndex('work'), 1);
      expect(svc.hashToIndex('engineering'), 4);
      expect(svc.hashToIndex('experience'), 2);
      expect(svc.hashToIndex('stack'), 3);
      expect(svc.hashToIndex('about'), 5);
      // Old name for About; shared links must still land there.
      expect(svc.hashToIndex('perspectives'), 5);
      expect(svc.hashToIndex('contact'), 6);
    });

    test('sub-routes map to parent section and keep section titles', () {
      expect(svc.hashToIndex('#stack/security'), 3);
      expect(svc.hashToIndex('#skills/mobile'), 3);
      expect(svc.hashToIndex('#engineering/nfc-apdu'), 4);
      expect(svc.titleForHash('stack/security'), 'Skills — Abdallah Alhyari');
      expect(
        svc.titleForHash('engineering/nfc-apdu'),
        'Engineering — Abdallah Alhyari',
      );
    });

    test('leading hash stripped', () {
      expect(svc.hashToIndex('#contact'), 6);
      expect(svc.hashToIndex('##contact'), 6);
    });

    test('case-insensitive', () {
      expect(svc.hashToIndex('CONTACT'), 6);
      expect(svc.hashToIndex('Work'), 1);
    });

    test('unknown fragment falls back to home (0)', () {
      expect(svc.hashToIndex('unknown'), 0);
      expect(svc.hashToIndex(''), 0);
      expect(svc.hashToIndex('#'), 0);
    });
  });

  group('Section deep links', () {
    test('SkillsDeepLink round-trips categories and slugs', () {
      expect(SkillsDeepLink.categoryForSlug('mobile'), 'Mobile Systems');
      expect(
        SkillsDeepLink.categoryForSlug('security-protocols'),
        'Security & Protocols',
      );
      expect(SkillsDeepLink.hashForCategory('ALL'), 'stack');
      expect(
        SkillsDeepLink.hashForCategory('Security & Protocols'),
        'stack/security',
      );
      expect(SkillsDeepLink.categoryForSlug('unknown'), isNull);
    });

    test('EngineeringDeepLink round-trips topic indices and slugs', () {
      expect(EngineeringDeepLink.indexForSlug('clean-arch'), 0);
      expect(EngineeringDeepLink.indexForSlug('nfc-apdu'), 2);
      expect(EngineeringDeepLink.indexForSlug('design-system'), 6);
      expect(EngineeringDeepLink.indexForSlug('media-isolates'), 7);
      expect(EngineeringDeepLink.indexForSlug('geo-webrtc'), 8);
      expect(EngineeringDeepLink.indexForSlug('profiling-testing'), 9);
      expect(EngineeringDeepLink.hashForIndex(0), 'engineering');
      expect(EngineeringDeepLink.hashForIndex(2), 'engineering/nfc-apdu');
      expect(EngineeringDeepLink.hashForIndex(8), 'engineering/geo-webrtc');
      expect(EngineeringDeepLink.indexForSlug('unknown'), isNull);
    });
  });

  test('old #perspectives links get the About title', () {
    expect(svc.titleForHash('perspectives'), svc.titleForHash('about'));
    expect(svc.titleForHash('about'), 'About — Abdallah Alhyari');
  });

  group('UrlSyncService.indexToHash', () {
    test('every valid index maps back to a section', () {
      for (int i = 0; i < UrlSyncService.sectionHashes.length; i++) {
        final hash = svc.indexToHash(i);
        expect(hash, UrlSyncService.sectionHashes[i]);
        expect(svc.hashToIndex(hash), i);
      }
    });

    test('out-of-range index clamps to home', () {
      expect(svc.indexToHash(-1), 'home');
      expect(svc.indexToHash(999), 'home');
    });

    test('combined desktop stop resolves to mobile About or Contact', () {
      expect(svc.indexToHash(5), 'about');
      expect(svc.indexToHash(5, mobileLayout: false), 'contact');
    });
  });
}
