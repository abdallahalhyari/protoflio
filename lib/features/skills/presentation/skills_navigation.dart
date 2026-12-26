import 'package:flutter/foundation.dart';

/// Lets URL hash deep links (`#stack/<slug>`) select a skill domain without
/// importing the lazily loaded Skills page. Consumed by [SkillsPage] on mount
/// or change.
final ValueNotifier<String?> skillsCategoryRequest =
    ValueNotifier<String?>(null);

abstract final class SkillsDeepLink {
  static const Map<String, String> _categoryToSlug = {
    'ALL': 'all',
    'Mobile Systems': 'mobile',
    'Architecture & State': 'architecture',
    'Security & Protocols': 'security',
    'Cloud & Infrastructure': 'cloud',
    'Domain Expertise': 'domain',
    'Languages & Comm': 'languages',
  };

  static const Map<String, String> _slugToCategory = {
    'all': 'ALL',
    'mobile': 'Mobile Systems',
    'mobile-systems': 'Mobile Systems',
    'architecture': 'Architecture & State',
    'architecture-state': 'Architecture & State',
    'security': 'Security & Protocols',
    'security-protocols': 'Security & Protocols',
    'cloud': 'Cloud & Infrastructure',
    'cloud-infrastructure': 'Cloud & Infrastructure',
    'domain': 'Domain Expertise',
    'domain-expertise': 'Domain Expertise',
    'languages': 'Languages & Comm',
    'languages-comm': 'Languages & Comm',
  };

  static String? categoryForSlug(String? slug) {
    if (slug == null || slug.isEmpty) return null;
    return _slugToCategory[slug.trim().toLowerCase()];
  }

  static String slugForCategory(String category) =>
      _categoryToSlug[category] ?? 'all';

  static String hashForCategory(String category) {
    final slug = slugForCategory(category);
    return slug == 'all' ? 'stack' : 'stack/$slug';
  }
}
