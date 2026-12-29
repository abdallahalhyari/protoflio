import 'package:flutter/material.dart';
import 'package:profile/l10n/app_localizations.dart';

const List<String> kSkillStackOrder = [
  'Mobile Systems',
  'Architecture & State',
  'Security & Protocols',
  'Cloud & Infrastructure',
  'Domain Expertise',
  'Languages & Comm',
];

IconData skillCategoryIcon(String category) {
  switch (category) {
    case 'Architecture & State':
      return Icons.layers_rounded;
    case 'Mobile Systems':
      return Icons.phone_android_rounded;
    case 'Security & Protocols':
      return Icons.security_rounded;
    case 'Cloud & Infrastructure':
      return Icons.cloud_queue_rounded;
    case 'Domain Expertise':
      return Icons.business_center_rounded;
    case 'Languages & Comm':
      return Icons.terminal_rounded;
    default:
      return Icons.category_rounded;
  }
}

/// Display name for a skill category. The English names stay the keys
/// (filtering, counts and colours switch on them); only the label is
/// localized.
String skillCategoryLabel(AppLocalizations l10n, String category) {
  switch (category) {
    case 'ALL':
      return l10n.skillCatAll;
    case 'Domain Expertise':
      return l10n.skillCatDomain;
    case 'Mobile Systems':
      return l10n.skillCatMobile;
    case 'Security & Protocols':
      return l10n.skillCatSecurity;
    case 'Architecture & State':
      return l10n.skillCatArchitecture;
    case 'Cloud & Infrastructure':
      return l10n.skillCatCloud;
    case 'Languages & Comm':
      return l10n.skillCatLanguages;
    default:
      return category;
  }
}

/// Names in the data stay stable for search, selection and old links.
const coreSkillNames = [
  'Flutter / Dart',
  'Android (Kotlin & Java)',
  'BLE & Wearable Telemetry',
  'NFC & Smart Cards',
  'Local Persistence & Background Sync',
  'JWT & Secure Auth',
];

String skillDisplayName(AppLocalizations l, String name) => switch (name) {
      'Android (Kotlin & Java)' => 'Android',
      'BLE & Wearable Telemetry' => l.skillWearables,
      'NFC & Smart Cards' => l.skillNfc,
      'Local Persistence & Background Sync' => l.skillOffline,
      'JWT & Secure Auth' => l.skillSecurity,
      _ => name,
    };

String? skillBrief(AppLocalizations l, String name) => switch (name) {
      'Flutter / Dart' => l.skillFlutterBrief,
      'Android (Kotlin & Java)' => l.skillAndroidBrief,
      'BLE & Wearable Telemetry' => l.skillRingBrief,
      'NFC & Smart Cards' => l.skillNfcBrief,
      'Local Persistence & Background Sync' => l.skillOfflineBrief,
      'JWT & Secure Auth' => l.skillAuthBrief,
      'QR & Barcode Systems' => l.skillQrBrief,
      'Algorithms & DS' => l.skillAlgoBrief,
      'iOS & Swift (Foundations)' => l.skillIosBrief,
      'MVVM & Clean Arch' => l.skillArchBrief,
      'Design Systems & Guardrails' => l.skillDesignBrief,
      'Git & code review' => l.skillGitBrief,
      'MySQL & SQL Server' => l.skillSqlBrief,
      'Cryptography' => l.skillCryptoBrief,
      'REST & SOAP integration' => l.skillApiBrief,
      'Firebase Platform' => l.skillFirebaseBrief,
      'AWS CloudFront & CDN' => l.skillCdnBrief,
      'Healthcare & Smart-ID' => l.skillHealthBrief,
      'E-Commerce & Enterprise' => l.skillCommerceBrief,
      'Multinational Comm.' => l.skillLanguageBrief,
      _ => null,
    };
