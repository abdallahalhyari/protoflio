import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// The HTML boot screen is a still of the cover, so its words must be the
/// cover's words: a changed sentence in the app that the boot screen still
/// shows the old way would jump during handoff.
void main() {
  final html = File('web/index.html').readAsStringSync();
  Map<String, dynamic> arb(String code) =>
      jsonDecode(File('lib/l10n/app_$code.arb').readAsStringSync())
          as Map<String, dynamic>;

  // Boot screen slot → the app string it repeats.
  const slots = {
    'summary': 'introSummary',
    'availability': 'introAvailability',
    'work': 'viewMyWork',
    'email': 'introEmailMe',
    'role': 'introRoleLine',
  };

  test('cover animation respects reduced motion and hands over without overlap',
      () {
    expect(html, contains('@media (prefers-reduced-motion: no-preference)'));
    expect(html, contains('if (l) l.remove();'));
    expect(html, isNot(contains('transition: opacity')));
  });

  test('slow connections can reach the CV and email before Flutter starts', () {
    expect(html, contains('href="cv.pdf" download data-boot="cv"'));
    expect(html,
        contains('href="mailto:alhyariabdallh@gmail.com" data-boot="direct"'));
    expect(html, contains('cv: \'Stáhnout životopis\''));
    expect(html, contains('cv: \'تنزيل السيرة الذاتية\''));
  });

  test('English boot screen repeats the cover strings', () {
    final en = arb('en');
    for (final MapEntry(key: slot, value: key) in slots.entries) {
      expect(
        html,
        contains('data-boot="$slot">${htmlEscape.convert(en[key] as String)}<'),
        reason: '$slot should read "${en[key]}"',
      );
    }
  });

  for (final code in ['cs', 'ar']) {
    test('$code boot copy repeats the cover strings', () {
      final strings = arb(code);
      final block = RegExp('\\n\\s*$code: \\{([\\s\\S]*?)\\n\\s*\\}')
          .firstMatch(html)
          ?.group(1);
      expect(block, isNotNull, reason: 'no $code block in the boot copy');
      for (final MapEntry(key: slot, value: key) in slots.entries) {
        expect(
          block,
          contains("$slot: '${strings[key]}'"),
          reason: '$code $slot should read "${strings[key]}"',
        );
      }
    });
  }
}
