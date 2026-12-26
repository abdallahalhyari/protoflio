import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profile/features/skills/data/models/skill_model.dart';

void main() {
  // Release builds tree-shake icons, so skills.json can only use code points
  // mapped to a const Icons.* in skillIconFor.
  test('every skills.json icon maps to a unique known const icon', () {
    final data = jsonDecode(File('assets/data/skills.json').readAsStringSync())
        as List<dynamic>;
    final seenCodePoints = <int>{};
    for (final raw in data) {
      final json = raw as Map<String, dynamic>;
      final codePoint = json['iconCodePoint'] as int;
      final icon = skillIconFor(codePoint);
      expect(icon.codePoint, codePoint, reason: '${json['name']}');
      expect(icon, isNot(Icons.auto_awesome_rounded));
      expect(
        seenCodePoints.add(codePoint),
        isTrue,
        reason: 'Duplicate iconCodePoint $codePoint on ${json['name']}',
      );
    }
  });
}
