import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:profile/core/services/url_sync_service.dart';
import 'package:profile/core/theme/tokens/colors.dart';

void main() {
  group('SEO & URL Title Sync Audit Tests', () {
    test('UrlSyncService maps section hashes to descriptive page titles', () {
      final service = UrlSyncService.instance;

      expect(
        service.titleForHash('home'),
        UrlSyncService.baseTitle,
      );
      expect(
        service.titleForHash('#home'),
        UrlSyncService.baseTitle,
      );
      expect(
        service.titleForHash('work'),
        'Work — Abdallah Alhyari',
      );
      expect(
        service.titleForHash('#work'),
        'Work — Abdallah Alhyari',
      );
      expect(
        service.titleForHash('engineering'),
        'Engineering — Abdallah Alhyari',
      );
      expect(
        service.titleForHash('experience'),
        'Experience — Abdallah Alhyari',
      );
      expect(
        service.titleForHash('stack'),
        'Skills — Abdallah Alhyari',
      );
      expect(
        service.titleForHash('about'),
        'About — Abdallah Alhyari',
      );
      expect(
        service.titleForHash('contact'),
        'Contact — Abdallah Alhyari',
      );
    });

    test('UrlSyncService maps case study deep links to specific titles', () {
      final service = UrlSyncService.instance;

      expect(
        service.titleForHash('work/nathealth'),
        'NatHealth Mobile Suite — case study by Abdallah Alhyari',
      );
      expect(
        service.titleForHash('#work/nathealth'),
        'NatHealth Mobile Suite — case study by Abdallah Alhyari',
      );
      expect(
        service.titleForHash('work/eskadenia'),
        'E-Learning & Healthcare Enterprise Suite — case study by Abdallah Alhyari',
      );
      expect(
        service.titleForHash('work/solutions'),
        'Loyalty Rewards & Ephemeral Social Media Apps — case study by Abdallah Alhyari',
      );
      expect(
        service.titleForHash('work/fais'),
        'M-Commerce & Media-Streaming Clients — case study by Abdallah Alhyari',
      );
      expect(
        service.titleForHash('work/raqibjo'),
        'RaqibJo — Android Family Safety — case study by Abdallah Alhyari',
      );
    });
  });

  group('web/index.html Meta & Open Graph Audit Tests', () {
    late String indexHtml;

    setUpAll(() {
      final file = File('web/index.html');
      expect(file.existsSync(), isTrue, reason: 'web/index.html must exist');
      indexHtml = file.readAsStringSync();
    });

    test('Contains standard crawler directives and canonical link', () {
      expect(indexHtml.contains('<meta name="robots" content="index, follow'),
          isTrue);
      expect(
          indexHtml.contains('<meta name="googlebot" content="index, follow">'),
          isTrue);
      expect(
          indexHtml.contains(
              '<meta name="referrer" content="strict-origin-when-cross-origin">'),
          isTrue);
      expect(
          indexHtml.contains(
              '<link rel="canonical" href="https://alhyari.web.app/">'),
          isTrue);
      expect(indexHtml.contains('<link rel="alternate" hreflang="en"'), isTrue);
    });

    test('Search preview presents the senior mobile profile and project impact',
        () {
      expect(
        indexHtml,
        contains(
            '<title>Abdallah Alhyari — Senior mobile engineer, Flutter &amp; Android</title>'),
      );
      expect(
        indexHtml,
        contains('ISO-7816 NFC smart-card claims, NatRing BLE telemetry'),
      );
      expect(indexHtml, contains('NFC smart cards and BLE wearables'));
      expect(
        indexHtml,
        contains(
            '<meta property="og:title" content="Abdallah Alhyari — Senior Flutter &amp; Android Engineer">'),
      );
    });

    test('Contains rich Open Graph protocol tags for social previews', () {
      expect(indexHtml.contains('<meta property="og:type" content="website">'),
          isTrue);
      expect(indexHtml.contains('<meta property="og:site_name"'), isTrue);
      expect(indexHtml.contains('<meta property="og:title"'), isTrue);
      expect(indexHtml.contains('<meta property="og:description"'), isTrue);
      expect(
          indexHtml.contains(
              '<meta property="og:image" content="https://alhyari.web.app/og-image.png">'),
          isTrue);
      expect(
          indexHtml.contains('<meta property="og:image:secure_url"'), isTrue);
      expect(
          indexHtml
              .contains('<meta property="og:image:type" content="image/png">'),
          isTrue);
      expect(
          indexHtml.contains('<meta property="og:image:width" content="1200">'),
          isTrue);
      expect(
          indexHtml.contains('<meta property="og:image:height" content="630">'),
          isTrue);
      expect(indexHtml.contains('<meta property="og:image:alt"'), isTrue);
      expect(
          indexHtml.contains(
              '<meta property="og:url" content="https://alhyari.web.app/">'),
          isTrue);
    });

    test(
        'Strictly contains zero Twitter/X tags or handles per user requirement',
        () {
      // The user explicitly stated: "i dont have Twitter" and "remove Twitter"
      final lower = indexHtml.toLowerCase();
      expect(lower.contains('name="twitter:'), isFalse,
          reason: 'No twitter:* name meta tags should exist in index.html');
      expect(lower.contains('property="twitter:'), isFalse,
          reason: 'No twitter:* property meta tags should exist in index.html');
      expect(lower.contains('twitter.com'), isFalse,
          reason: 'No twitter.com links should exist in index.html');
    });

    test('Contains RaqibJo MobileApplication and Compliance System copy', () {
      final jsonLdMatch =
          RegExp(r'<script type="application/ld\+json">([\s\S]*?)</script>')
              .firstMatch(indexHtml);
      expect(jsonLdMatch, isNotNull);

      final Map<String, dynamic> schema =
          jsonDecode(jsonLdMatch!.group(1)!.trim()) as Map<String, dynamic>;
      final graph =
          (schema['@graph'] as List<dynamic>).cast<Map<String, dynamic>>();

      final mobileApps =
          graph.where((node) => node['@type'] == 'MobileApplication').toList();
      expect(mobileApps.length, 1);
      expect(mobileApps.first['name'], contains('RaqibJo'));
      expect(mobileApps.first['@id'], 'https://alhyari.web.app/work/raqibjo/');
      expect(indexHtml, contains('Compliance System'));
    });

    test('Contains valid JSON-LD structured data graph', () {
      final jsonLdMatch =
          RegExp(r'<script type="application/ld\+json">([\s\S]*?)</script>')
              .firstMatch(indexHtml);
      expect(jsonLdMatch, isNotNull, reason: 'Must contain JSON-LD script tag');

      final rawJson = jsonLdMatch!.group(1)!.trim();
      final Map<String, dynamic> schema =
          jsonDecode(rawJson) as Map<String, dynamic>;

      expect(schema['@context'], 'https://schema.org');
      final graph =
          (schema['@graph'] as List<dynamic>).cast<Map<String, dynamic>>();
      expect(graph, isNotEmpty);
      Map<String, dynamic>? nodeOf(String type) =>
          graph.where((node) => node['@type'] == type).firstOrNull;

      // Verify ProfilePage
      final profilePage = nodeOf('ProfilePage');
      expect(profilePage, isNotNull);
      expect(profilePage!['url'], 'https://alhyari.web.app/');

      // Verify WebSite
      expect(nodeOf('WebSite'), isNotNull);

      // Verify Person
      final person = nodeOf('Person');
      expect(person, isNotNull);
      expect(person!['name'], 'Abdallah Alhyari');
      expect(person['jobTitle'], 'Senior Mobile Engineer');
      expect(person['email'], 'mailto:alhyariabdallh@gmail.com');
      expect(
          (person['worksFor'] as Map<String, dynamic>?)?['name'], 'NatHealth');
      expect(
          (person['hasOccupation']
              as Map<String, dynamic>?)?['occupationalCategory'],
          '15-1252.00');

      // Verify SoftwareApplications
      final softwareApps = graph
          .where((node) => node['@type'] == 'SoftwareApplication')
          .toList();
      expect(softwareApps.length, 4,
          reason: 'Must document all 4 featured production apps');
      // Each app names the company it was built at.
      final publishers = softwareApps
          .map((app) => (app['publisher'] as Map<String, dynamic>)['name'])
          .toSet();
      expect(publishers, {
        'NatHealth',
        'ESKADENIA Software',
        'Solutions Now IT',
        'Future Advanced Internet Solutions',
      });
    });

    test(
        'Semantic skip target and crawler main does not block accessibility tree',
        () {
      // Must not have aria-hidden="true" so screen readers and search bots can traverse it
      expect(
          indexHtml.contains('id="main-content" aria-hidden="true"'), isFalse);
      expect(
          indexHtml.contains('aria-hidden="true" id="main-content"'), isFalse);
      expect(indexHtml.contains('<main class="sr-only" id="main-content">'),
          isTrue);
    });
  });

  group('web/manifest.json PWA Shortcuts Audit Tests', () {
    late Map<String, dynamic> manifest;

    setUpAll(() {
      final file = File('web/manifest.json');
      expect(file.existsSync(), isTrue, reason: 'web/manifest.json must exist');
      manifest = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
    });

    test('Manifest has standard PWA properties', () {
      expect(manifest['name'], contains('Abdallah Alhyari'));
      expect(manifest['short_name'], 'Alhyari');
      expect(manifest['display'], 'standalone');
      final canvas =
          '#${AppColors.darkSurface.toARGB32().toRadixString(16).substring(2).toUpperCase()}';
      expect(manifest['theme_color'], canvas);
      expect(manifest['background_color'], canvas);
    });

    test('Manifest contains app shortcuts for quick deep-linking', () {
      final shortcuts = manifest['shortcuts'] as List<dynamic>?;
      expect(shortcuts, isNotNull);
      expect(shortcuts!.length, greaterThanOrEqualTo(4));

      final urls = shortcuts
          .cast<Map<String, dynamic>>()
          .map((s) => s['url'].toString())
          .toList();
      expect(urls, contains('./#work'));
      expect(urls, contains('./#engineering'));
      expect(urls, contains('./#contact'));
      expect(urls, contains('./cv.pdf'));
    });

    test('Brand favicons, PWA icons, and optimized og-image.png exist', () {
      expect(File('web/favicon.svg').existsSync(), isTrue);
      expect(File('web/favicon.png').existsSync(), isTrue);
      expect(File('web/icons/apple-touch-icon.png').existsSync(), isTrue);
      expect(
          File('web/og-image.png').lengthSync(), lessThanOrEqualTo(150 * 1024));

      final html = File('web/index.html').readAsStringSync();
      expect(
        html.contains(
            '<link rel="icon" type="image/svg+xml" href="favicon.svg"/>'),
        isTrue,
      );

      final icons =
          (manifest['icons'] as List<dynamic>).cast<Map<String, dynamic>>();
      for (final icon in icons) {
        final src = icon['src'] as String;
        expect(File('web/$src').existsSync(), isTrue,
            reason: 'web/$src missing');
        expect(icon['purpose'], anyOf('any', 'maskable'),
            reason: '$src must declare an explicit purpose');
      }
    });
  });
}
