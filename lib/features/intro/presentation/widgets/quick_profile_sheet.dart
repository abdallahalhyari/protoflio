import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:profile/core/config/profile_links.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/experience/domain/repositories/experience_repository.dart';
import 'package:profile/features/intro/presentation/widgets/quick_profile_actions.dart';
import 'package:profile/features/intro/presentation/widgets/quick_profile_cv_view.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/app_toast.dart';
import 'package:profile/shared/widgets/portfolio_dialog.dart';
import 'package:profile/shared/widgets/pulsing_dot.dart';

/// The hiring facts a recruiter screens for, on one card: role, years,
/// stack, location, status and the latest roles, with the CV, email,
/// LinkedIn and a plain-text copy for their notes or ATS. Every value comes
/// from strings and data the site already shows elsewhere.
Future<void> showQuickProfile(
  BuildContext context, {
  required VoidCallback onDownloadResume,
  bool initialShowCv = false,
}) {
  Analytics.event('quick_profile_open');
  SoundService.instance.playClick();
  final sheet = QuickProfileCard(
    onDownloadResume: onDownloadResume,
    initialShowCv: initialShowCv,
  );
  if (MediaQuery.sizeOf(context).width < AppBreakpoints.tablet) {
    final reduceMotion = AppMedia.reduceMotion(context);
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      backgroundColor: context.modalSurface,
      sheetAnimationStyle: reduceMotion
          ? AnimationStyle.noAnimation
          : const AnimationStyle(
              duration: AppMotion.entry,
              reverseDuration: AppMotion.snap,
              curve: AppMotion.drawer,
              reverseCurve: AppMotion.easeOutSnappy,
            ),
      builder: (_) => sheet,
    );
  }
  return showPortfolioDialog<void>(
    context: context,
    barrierColor: Colors.black.withValues(alpha: 0.55),
    builder: (ctx) => Dialog(
      backgroundColor: ctx.modalSurface,
      insetPadding: const EdgeInsets.all(AppSpacing.lg),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.container),
        side: BorderSide(color: ctx.glassBorder),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: sheet,
      ),
    ),
  );
}

class QuickProfileCard extends StatefulWidget {
  const QuickProfileCard({
    super.key,
    required this.onDownloadResume,
    this.initialShowCv = false,
  });

  final VoidCallback onDownloadResume;
  final bool initialShowCv;

  static List<(String, String)> _facts(AppLocalizations l10n, int years) => [
        (l10n.quickProfileRole, l10n.introRoleLine),
        (
          l10n.quickProfileExperience,
          l10n.quickProfileYears(years),
        ),
        (l10n.quickProfileStack, l10n.introTechStack),
        (l10n.introBasedIn, l10n.introLocation),
        (l10n.heroFactStudyLabel, l10n.cardFactStudyValue),
        (l10n.heroFactPermitLabel, l10n.cardFactPermitValue),
        (l10n.heroFactLanguagesLabel, l10n.heroFactLanguagesValue),
        (
          l10n.introStatus,
          '${l10n.introOpenForRoles}. ${l10n.introAvailableContracts}. '
              '${l10n.introWorkEligibility}.',
        ),
      ];

  /// Plain text for a recruiter's notes: no formatting to lose on paste.
  static String summaryText(AppLocalizations l10n, ExperienceRepository repo) {
    final recent = repo
        .getExperiences()
        .take(3)
        .map((e) => '- ${e.role}, ${e.company} (${e.period})')
        .join('\n');
    return [
      'Abdallah Alhyari',
      for (final (label, value) in _facts(l10n, repo.getYearsOfExperience()))
        '$label: $value',
      '${l10n.quickProfileRecent}:',
      recent,
      '${l10n.quickProfileEmail}: ${ProfileLinks.email}',
      'LinkedIn: ${ProfileLinks.linkedIn}',
      'Portfolio: ${ProfileLinks.site}',
    ].join('\n');
  }

  @override
  State<QuickProfileCard> createState() => _QuickProfileCardState();
}

class _QuickProfileCardState extends State<QuickProfileCard> {
  late bool _showCvPreview = widget.initialShowCv;

  Future<void> _copySummary(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    SoundService.instance.playClick();
    Analytics.event('quick_profile_copy');
    await Clipboard.setData(ClipboardData(
        text: QuickProfileCard.summaryText(
            l10n, context.read<ExperienceRepository>())));
    if (!context.mounted) return;
    AppToast.showGlass(context, message: l10n.quickProfileCopied);
  }

  void _selectTab(bool showCv) {
    if (_showCvPreview == showCv) return;
    SoundService.instance.playSelection();
    Analytics.event(
        showCv ? 'quick_profile_cv_tab' : 'quick_profile_summary_tab');
    setState(() => _showCvPreview = showCv);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final accent = context.adaptiveAccentText(scheme.primary);
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final reduce = AppMedia.reduceMotion(context);

    final repo = context.read<ExperienceRepository>();
    final experiences = repo.getExperiences();
    final education = repo.getEducation();
    final certifications = repo.getCertifications();
    final years = repo.getYearsOfExperience();

    return SingleChildScrollView(
      key: const Key('quick_profile'),
      padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg, AppSpacing.md, AppSpacing.lg, AppSpacing.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.badge_rounded, size: 20, color: accent),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  l10n.quickProfileTitle,
                  style: TextStyle(
                    fontFamily: AppTypography.headingFamily(rtl: rtl),
                    fontSize: rtl ? AppTypography.title : 28,
                    fontWeight: rtl ? FontWeight.w600 : FontWeight.w400,
                    letterSpacing: rtl ? 0 : -0.4,
                    height: 1.1,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.only(end: AppSpacing.xs),
                child: PulsingDot(color: context.statusPositive),
              ),
              IconButton(
                tooltip: l10n.closeTooltip,
                constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
                style: IconButton.styleFrom(
                  backgroundColor: context.tonalSurface,
                  shape: const CircleBorder(),
                  side: BorderSide(color: context.glassBorder),
                ),
                icon: Icon(Icons.close_rounded,
                    size: 18, color: context.onSurface),
                onPressed: () => Navigator.of(context).maybePop(),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          QuickProfileModeTabs(
            showCvPreview: _showCvPreview,
            summaryLabel: l10n.quickProfileSummaryTab,
            cvLabel: l10n.quickProfileCvTab,
            accent: accent,
            onChanged: _selectTab,
          ),
          const SizedBox(height: AppSpacing.sm),
          AnimatedSwitcher(
            duration: reduce ? Duration.zero : AppMotion.snap,
            switchInCurve: AppMotion.easeOutSnappy,
            switchOutCurve: AppMotion.easeOutSnappy,
            child: _showCvPreview
                ? QuickProfileCvDossier(
                    key: const Key('quick_profile_cv_view'),
                    l10n: l10n,
                    accent: accent,
                    experiences: experiences,
                    education: education,
                    certifications: certifications,
                  )
                : Column(
                    key: const Key('quick_profile_summary_view'),
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (final (label, value)
                          in QuickProfileCard._facts(l10n, years))
                        QuickProfileFact(label, value),
                      QuickProfileFact(
                        l10n.quickProfileRecent,
                        null,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            for (final e in experiences.take(3))
                              Padding(
                                padding: const EdgeInsets.only(bottom: 4),
                                child: Text.rich(
                                  TextSpan(children: [
                                    TextSpan(
                                      text: '${e.role} · ${e.company}',
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w700),
                                    ),
                                    TextSpan(
                                      text: '  ${e.period}',
                                      style:
                                          TextStyle(color: context.mutedText),
                                    ),
                                  ]),
                                  style: const TextStyle(
                                      fontSize: AppTypography.body,
                                      height: 1.4),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
          ),
          const SizedBox(height: AppSpacing.md),
          QuickProfileActions(
            onDownloadResume: widget.onDownloadResume,
            onCopySummary: () => _copySummary(context),
            email: ProfileLinks.email,
            linkedIn: ProfileLinks.linkedIn,
          ),
        ],
      ),
    );
  }
}
