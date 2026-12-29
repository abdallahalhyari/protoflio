import 'package:profile/l10n/app_localizations.dart';

/// Display name for an architecture topic. The detailed write-ups stay in
/// English; the topic names (tabs and headings) are localized.
String architectureTopicLabel(AppLocalizations l10n, String title) {
  switch (title) {
    case 'Clean Mobile Architecture':
      return l10n.archTopicClean;
    case 'Offline-First Synchronization':
      return l10n.archTopicOffline;
    case 'ISO-7816 Smart-Card & NFC Pipeline':
      return l10n.archTopicNfc;
    case 'BLE Smart-Ring Telemetry & ECG Pipeline':
      return l10n.archTopicTelemetry;
    case 'Hardware-Backed Keystore & Auth Lifecycle':
    case 'Hardware-Backed Keystore & JWT Lifecycle':
      return l10n.archTopicKeystore;
    case 'Reactive State & MVVM Pipelines':
    case 'Reactive State Management (BLoC)':
      return l10n.archTopicState;
    case 'Design-System Governance & Guardrails':
      return l10n.archTopicDesignSystem;
    case 'Isolate Media, Camera & Streaming Pipelines':
      return l10n.archTopicMediaIsolates;
    case 'Foreground GPS, Geofencing & WebRTC':
      return l10n.archTopicGeoSafety;
    case 'Performance Profiling, Telemetry & Testing':
      return l10n.archTopicPerfObservability;
    default:
      return title;
  }
}
