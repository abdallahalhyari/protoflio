import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:profile/core/bloc/locale/locale_bloc.dart';
import 'package:profile/core/bloc/locale/locale_event.dart';
import 'package:profile/core/bloc/theme/theme_bloc.dart';
import 'package:profile/core/bloc/theme/theme_event.dart';
import 'package:profile/core/config/profile_links.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/services/cv_service.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/services/url_sync_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_router.dart';
import 'package:profile/features/engineering/data/datasources/architecture_data.dart';
import 'package:profile/features/engineering/presentation/engineering_navigation.dart';
import 'package:profile/features/engineering/presentation/utils/architecture_labels.dart';
import 'package:profile/features/shell/presentation/controllers/home_controller.dart';
import 'package:profile/features/shell/presentation/widgets/nav/top_nav.dart';
import 'package:profile/features/skills/presentation/skills_navigation.dart';
import 'package:profile/features/skills/presentation/utils/skill_category_labels.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/utils/external_url.dart';

part 'command_palette_navigation_entries.dart';
part 'command_palette_action_entries.dart';

/// Actionable item presented inside the `Cmd+K` / `Ctrl+K` Command Palette.
@immutable
class PaletteEntry {
  const PaletteEntry({
    required this.category,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.keywords,
    required this.onRun,
    this.badge,
  });

  final String category;
  final String title;
  final String subtitle;
  final IconData icon;
  final String keywords;
  final String? badge;
  final VoidCallback onRun;
}

/// Builds the localized catalog of sections, case studies, deep links, and
/// quick actions for the Command Palette.
List<PaletteEntry> buildCommandPaletteEntries(
  BuildContext dialogContext, {
  required BuildContext hostContext,
  required HomeController? controller,
  VoidCallback? onShowHelp,
}) {
  final l10n = AppLocalizations.of(dialogContext)!;
  return [
    if (controller != null)
      ..._buildSectionEntries(hostContext, l10n, controller),
    ..._buildStudyEntries(hostContext, l10n),
    if (controller != null) ..._buildDeepLinkEntries(l10n, controller),
    ..._buildActionEntries(dialogContext, hostContext, l10n, onShowHelp),
  ];
}
