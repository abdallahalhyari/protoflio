import 'package:profile/features/engineering/presentation/utils/architecture_labels.dart';
import 'package:profile/features/skills/domain/entities/skill.dart';
import 'package:profile/l10n/app_localizations.dart';

/// Qualitative depth tier mapped from a skill's proficiency score without
/// noisy percentage progress bars.
enum SkillDepthTier { primary, production, foundations }

SkillDepthTier skillDepthTier(double level) {
  if (level >= 0.92) return SkillDepthTier.primary;
  if (level >= 0.86) return SkillDepthTier.production;
  return SkillDepthTier.foundations;
}

String skillDepthTierLabel(AppLocalizations l10n, SkillDepthTier tier) {
  switch (tier) {
    case SkillDepthTier.primary:
      return l10n.skillTierPrimary;
    case SkillDepthTier.production:
      return l10n.skillTierProduction;
    case SkillDepthTier.foundations:
      return l10n.skillTierFoundations;
  }
}

/// Localized deep-dive description matching every shipped entry in
/// `assets/data/skills.json`, falling back to `skill.description` for custom
/// fixture items in tests.
String skillLocalizedDetail(AppLocalizations l10n, Skill skill) =>
    switch (skill.name) {
      'Flutter / Dart' => l10n.skillDetailFlutter,
      'BLE & Wearable Telemetry' => l10n.skillDetailBle,
      'Android (Kotlin & Java)' => l10n.skillDetailAndroid,
      'QR & Barcode Systems' => l10n.skillDetailQr,
      'Algorithms & DS' => l10n.skillDetailAlgo,
      'iOS & Swift (Foundations)' => l10n.skillDetailIos,
      'MVVM & Clean Arch' => l10n.skillDetailArch,
      'Local Persistence & Background Sync' => l10n.skillDetailOffline,
      'Design Systems & Guardrails' => l10n.skillDetailDesign,
      'Git & code review' => l10n.skillDetailGit,
      'MySQL & SQL Server' => l10n.skillDetailSql,
      'NFC & Smart Cards' => l10n.skillDetailNfc,
      'JWT & Secure Auth' => l10n.skillDetailAuth,
      'Cryptography' => l10n.skillDetailCrypto,
      'REST & SOAP integration' => l10n.skillDetailApi,
      'Firebase Platform' => l10n.skillDetailFirebase,
      'AWS CloudFront & CDN' => l10n.skillDetailCdn,
      'Healthcare & Smart-ID' => l10n.skillDetailHealth,
      'E-Commerce & Enterprise' => l10n.skillDetailCommerce,
      'Multinational Comm.' => l10n.skillDetailLanguage,
      _ => skill.description,
    };

/// Localized scope fallback when `provenIn` does not map directly to a named
/// employer case study.
String skillLocalizedScope(AppLocalizations l10n, String provenIn) =>
    switch (provenIn) {
      'Enterprise and commerce apps' => l10n.skillScopeCommerce,
      'Foundations' => l10n.skillScopeFoundations,
      'Cross-platform work' => l10n.skillScopeCrossPlatform,
      'Enterprise backends' => l10n.skillScopeBackends,
      'Production apps' => l10n.skillScopeFirebase,
      'Media and asset delivery' => l10n.skillScopeCdn,
      'International teams' => l10n.skillScopeInternational,
      _ => provenIn,
    };

/// Reference from a Skills dossier item to its interactive architecture diagram
/// inside the Engineering section.
class SkillBlueprintTarget {
  const SkillBlueprintTarget({
    required this.topicIndex,
    required this.topicTitle,
  });

  final int topicIndex;
  final String topicTitle;

  String localizedTitle(AppLocalizations l10n) =>
      architectureTopicLabel(l10n, topicTitle);
}

SkillBlueprintTarget? skillBlueprintFor(String skillName) =>
    switch (skillName) {
      'MVVM & Clean Arch' ||
      'E-Commerce & Enterprise' =>
        const SkillBlueprintTarget(
          topicIndex: 0,
          topicTitle: 'Clean Mobile Architecture',
        ),
      'Local Persistence & Background Sync' ||
      'REST & SOAP integration' =>
        const SkillBlueprintTarget(
          topicIndex: 1,
          topicTitle: 'Offline-First Synchronization',
        ),
      'NFC & Smart Cards' ||
      'Healthcare & Smart-ID' =>
        const SkillBlueprintTarget(
          topicIndex: 2,
          topicTitle: 'ISO-7816 Smart-Card & NFC Pipeline',
        ),
      'BLE & Wearable Telemetry' => const SkillBlueprintTarget(
          topicIndex: 3,
          topicTitle: 'BLE Smart-Ring Telemetry & ECG Pipeline',
        ),
      'JWT & Secure Auth' || 'Cryptography' => const SkillBlueprintTarget(
          topicIndex: 4,
          topicTitle: 'Hardware-Backed Keystore & Auth Lifecycle',
        ),
      'Flutter / Dart' => const SkillBlueprintTarget(
          topicIndex: 5,
          topicTitle: 'Reactive State & MVVM Pipelines',
        ),
      'Design Systems & Guardrails' => const SkillBlueprintTarget(
          topicIndex: 6,
          topicTitle: 'Design-System Governance & Guardrails',
        ),
      'QR & Barcode Systems' => const SkillBlueprintTarget(
          topicIndex: 7,
          topicTitle: 'Isolate Media, Camera & Streaming Pipelines',
        ),
      'Android (Kotlin & Java)' => const SkillBlueprintTarget(
          topicIndex: 8,
          topicTitle: 'Foreground GPS, Geofencing & WebRTC',
        ),
      'Algorithms & DS' => const SkillBlueprintTarget(
          topicIndex: 9,
          topicTitle: 'Performance Profiling, Telemetry & Testing',
        ),
      _ => null,
    };

/// Concise architectural invariant / production pattern highlighted inside the
/// skill's deep-dive panel.
String? skillContractSnippet(String skillName) => switch (skillName) {
      'Flutter / Dart' =>
        'StatefulShellRoute -> BLoC / Cubit -> CustomPainter -> PlatformChannel',
      'BLE & Wearable Telemetry' =>
        'BLE Frame -> TelemetryMapper -> VitalsIngestionService (2s batch, ADR-0001) -> SQLCipher',
      'Android (Kotlin & Java)' =>
        'PlatformChannel -> Kotlin / WorkManager -> LocationServices / IsoDep',
      'MVVM & Clean Arch' =>
        'AppScreen -> BLoC / ViewModel -> UseCase -> Repository Contract',
      'Local Persistence & Background Sync' =>
        'Optimistic UUID -> Encrypted SQLCipher / SQLite -> WorkManager (Backoff)',
      'Design Systems & Guardrails' =>
        'AppPalette (ThemeExtension) -> AppScreen (4-State) -> CI token_lint_test',
      'NFC & Smart Cards' =>
        'IsoDep -> NFCCardReader (SELECT AID / VERIFY PIN / READ) -> Hardware Claim',
      'JWT & Secure Auth' =>
        'Biometric Gate -> Two-Step Device-Bound JWT -> Keystore / Secure Enclave',
      'Cryptography' =>
        'RSA / AES-256 / PBKDF2 -> Hardware Keystore / Secure Enclave -> Signed Payload',
      'REST & SOAP integration' =>
        'Typed DTO -> Latency Interceptor -> Idempotent Retry -> Sealed Failure',
      _ => null,
    };
