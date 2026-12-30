import 'package:flutter/material.dart';

import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/engineering/domain/entities/architecture_topic.dart';

part 'architecture_topics_core.dart';
part 'architecture_topics_systems.dart';
part 'architecture_topics_platform.dart';

/// Ordered as an architectural progression across every company and flagship
/// project in the portfolio:
/// 01 Clean foundation -> 02 Local cache & checkout recovery ->
/// 03 ISO-7816 NFC hardware -> 04 BLE smart-ring & ECG streaming ->
/// 05 Keystore JWT & role auth -> 06 Reactive BLoC & MVVM pipelines ->
/// 07 Design systems & CI guardrails -> 08 Camera isolates & adaptive streaming ->
/// 09 Foreground GPS, geofencing & WebRTC -> 10 Profiling, telemetry & testing.
final List<ArchitectureTopic> kArchitectureTopics = [
  ..._coreArchitectureTopics,
  ..._systemsArchitectureTopics,
  ..._platformArchitectureTopics,
];
