import 'package:profile/features/about/presentation/about_navigation.dart';
import 'package:profile/features/engineering/presentation/engineering_navigation.dart';
import 'package:profile/features/skills/presentation/skills_navigation.dart';

/// Pure hash-fragment parsing and deep-link route synchronization helpers for
/// [HomeScreen].
abstract final class HomeRouteParser {
  /// Extracts the primary section slug from hashes such as `home`, `work`,
  /// or `work/nathealth`, or null when empty.
  static String? sectionFromHash(String? hash) {
    if (hash == null) return null;
    final clean = hash.replaceAll('#', '');
    if (clean.isEmpty) return null;
    return clean.split('/').first;
  }

  /// Extracts the case-study slug when [hash] has the form `work/<slug>`.
  static String? caseStudySlugFromHash(String? hash) {
    if (hash == null) return null;
    final parts = hash.replaceAll('#', '').split('/');
    if (parts.length < 2 || parts.first != 'work') return null;
    final slug = parts[1];
    return slug.isEmpty ? null : slug;
  }

  /// Extracts a non-case-study sub-slug (`#stack/mobile`,
  /// `#engineering/nfc-apdu`).
  static String? subSlugFromHash(String? hash) {
    if (hash == null) return null;
    final parts = hash.replaceAll('#', '').split('/');
    if (parts.length < 2) return null;
    final sub = parts[1].trim();
    return sub.isEmpty ? null : sub;
  }

  /// Switches the desktop About/Contact tab when navigating directly to
  /// `about`, `perspectives`, or `contact`.
  static void applyAboutTabFromSection(String? section) {
    if (section == 'perspectives' || section == 'about') {
      aboutTabRequest.value = AboutTabs.profile;
    } else if (section == 'contact') {
      aboutTabRequest.value = AboutTabs.contact;
    }
  }

  /// Applies optional filter/topic deep-link requests for Skills or Engineering.
  static void applySectionSubRoute(String? hash, String? section) {
    final sub = subSlugFromHash(hash);
    if (sub == null || section == null) return;
    final lower = section.toLowerCase();
    if (lower == 'stack' || lower == 'skills') {
      final category = SkillsDeepLink.categoryForSlug(sub);
      if (category != null) skillsCategoryRequest.value = category;
    } else if (lower == 'engineering') {
      final topicIndex = EngineeringDeepLink.indexForSlug(sub);
      if (topicIndex != null) engineeringTopicRequest.value = topicIndex;
    }
  }
}
