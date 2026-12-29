import 'package:flutter/foundation.dart';

/// Lets URL hash deep links (`#engineering/<slug>`) jump directly to a topic
/// without importing the lazily loaded Engineering page. Consumed by
/// [EngineeringPage] on mount or change.
final ValueNotifier<int?> engineeringTopicRequest = ValueNotifier<int?>(null);

abstract final class EngineeringDeepLink {
  static const List<String> _orderedSlugs = [
    'clean-arch',
    'offline-first',
    'nfc-apdu',
    'ble-telemetry',
    'security-jwt',
    'bloc',
    'design-system',
    'media-isolates',
    'geo-webrtc',
    'profiling-testing',
  ];

  static const Map<String, int> _slugToIndex = {
    'clean-arch': 0,
    'clean_arch': 0,
    'offline-first': 1,
    'offline_first': 1,
    'nfc-apdu': 2,
    'nfc_apdu': 2,
    'ble-telemetry': 3,
    'ble_telemetry': 3,
    'ble-wearables': 3,
    'ble_wearables': 3,
    'security-jwt': 4,
    'security_jwt': 4,
    'bloc': 5,
    'state-management-bloc': 5,
    'state_management_bloc': 5,
    'design-system': 6,
    'design-system-guardrails': 6,
    'design_system_guardrails': 6,
    'media-isolates': 7,
    'media_isolates': 7,
    'geo-webrtc': 8,
    'realtime-geo-safety': 8,
    'realtime_geo_safety': 8,
    'profiling-testing': 9,
    'profiling_testing': 9,
  };

  static int? indexForSlug(String? slug) {
    if (slug == null || slug.isEmpty) return null;
    return _slugToIndex[slug.trim().toLowerCase()];
  }

  static String slugForIndex(int index) {
    if (index < 0 || index >= _orderedSlugs.length) {
      return _orderedSlugs.first;
    }
    return _orderedSlugs[index];
  }

  static String hashForIndex(int index) =>
      index <= 0 ? 'engineering' : 'engineering/${slugForIndex(index)}';

  static String searchKeywordsForIndex(int index) => index == 3
      ? '#${hashForIndex(index)} wearables #engineering/ble-wearables'
      : '#${hashForIndex(index)}';
}
