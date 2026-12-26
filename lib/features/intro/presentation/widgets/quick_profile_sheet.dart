import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:profile/core/config/profile_links.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:profile/features/experience/domain/entities/experience.dart';
import 'package:profile/features/experience/domain/repositories/experience_repository.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/shared/widgets/app_toast.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/intro/presentation/widgets/quick_profile_actions.dart';
import 'package:profile/shared/widgets/portfolio_dialog.dart';
import 'package:profile/shared/widgets/pulsing_dot.dart';

const String _kEmail = ProfileLinks.email;
const String _kLinkedIn = ProfileLinks.linkedIn;
const String _kSite = ProfileLinks.site;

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
      '${l10n.quickProfileEmail}: $_kEmail',
      'LinkedIn: $_kLinkedIn',
      'Portfolio: $_kSite',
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
          _ProfileModeTabs(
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
                ? _CvDossierView(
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
                        _Fact(label, value),
                      _Fact(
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
            email: _kEmail,
            linkedIn: _kLinkedIn,
          ),
        ],
      ),
    );
  }
}

class _ProfileModeTabs extends StatelessWidget {
  const _ProfileModeTabs({
    required this.showCvPreview,
    required this.summaryLabel,
    required this.cvLabel,
    required this.accent,
    required this.onChanged,
  });

  final bool showCvPreview;
  final String summaryLabel;
  final String cvLabel;
  final Color accent;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: context.tonalSurface,
        borderRadius: BorderRadius.circular(AppRadius.control),
        border: Border.all(color: context.glassBorder),
      ),
      child: Row(
        children: [
          Expanded(
            child: _ProfileTabButton(
              key: const Key('quick_profile_tab_summary'),
              label: summaryLabel,
              icon: Icons.fact_check_rounded,
              selected: !showCvPreview,
              accent: accent,
              onTap: () => onChanged(false),
            ),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: _ProfileTabButton(
              key: const Key('quick_profile_tab_cv'),
              label: cvLabel,
              icon: Icons.description_rounded,
              selected: showCvPreview,
              accent: accent,
              onTap: () => onChanged(true),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileTabButton extends StatelessWidget {
  const _ProfileTabButton({
    super.key,
    required this.label,
    required this.icon,
    required this.selected,
    required this.accent,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final Color accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: Material(
        color: selected
            ? accent.withValues(alpha: isDark ? 0.16 : 0.10)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 40),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: AppSpacing.xs,
              ),
              child: ExcludeSemantics(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      icon,
                      size: 15,
                      color: selected ? accent : context.mutedText,
                    ),
                    const SizedBox(width: AppSpacing.xs + 2),
                    Flexible(
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: AppTypography.caption,
                          fontWeight:
                              selected ? FontWeight.w700 : FontWeight.w600,
                          color:
                              selected ? context.onSurface : context.mutedText,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CvDossierView extends StatelessWidget {
  const _CvDossierView({
    super.key,
    required this.l10n,
    required this.accent,
    required this.experiences,
    required this.education,
    required this.certifications,
  });

  final AppLocalizations l10n;
  final Color accent;
  final List<Experience> experiences;
  final List<Education> education;
  final List<String> certifications;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: context.tonalSurface,
            borderRadius: BorderRadius.circular(AppRadius.card),
            border: Border.all(color: context.glassBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Abdallah Alhyari',
                style: TextStyle(
                  fontSize: AppTypography.lead,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '${l10n.introRoleLine} · ${l10n.introLocation}',
                style: TextStyle(
                  fontSize: AppTypography.caption,
                  color: context.mutedText,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                '$_kEmail · linkedin.com/in/abdallah-alhyari-95b915201',
                style: TextStyle(
                  fontFamily: AppTypography.monoFont,
                  fontSize: AppTypography.label,
                  color: accent,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        _Fact(
          l10n.quickProfileRecent,
          null,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final e in experiences)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text.rich(
                        TextSpan(children: [
                          TextSpan(
                            text: '${e.role} · ${e.company}',
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          TextSpan(
                            text: '  ${e.period}',
                            style: TextStyle(color: context.mutedText),
                          ),
                        ]),
                        style: const TextStyle(
                          fontSize: AppTypography.body,
                          height: 1.4,
                        ),
                      ),
                      if (e.highlights.isNotEmpty) ...[
                        const SizedBox(height: 3),
                        for (final h in e.highlights.take(2))
                          Padding(
                            padding: const EdgeInsets.only(bottom: 2),
                            child: Text(
                              '• $h',
                              style: TextStyle(
                                fontSize: AppTypography.caption,
                                color: context.mutedText,
                                height: 1.4,
                              ),
                            ),
                          ),
                      ],
                    ],
                  ),
                ),
            ],
          ),
        ),
        _Fact(
          l10n.quickProfileEducation,
          null,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final edu in education)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text.rich(
                        TextSpan(children: [
                          TextSpan(
                            text: edu.degree,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          TextSpan(
                            text: ' · ${edu.institution} (${edu.period})',
                            style: TextStyle(color: context.mutedText),
                          ),
                        ]),
                        style: const TextStyle(
                          fontSize: AppTypography.body,
                          height: 1.4,
                        ),
                      ),
                      if (edu.note != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text(
                            edu.note!,
                            style: TextStyle(
                              fontSize: AppTypography.caption,
                              color: context.mutedText,
                              height: 1.35,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
            ],
          ),
        ),
        _Fact(
          l10n.quickProfileCertifications,
          null,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final cert in certifications)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text(
                    '• $cert',
                    style: const TextStyle(
                      fontSize: AppTypography.caption,
                      fontWeight: FontWeight.w600,
                      height: 1.4,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Fact extends StatelessWidget {
  const _Fact(this.label, this.value, {this.child});

  final String label;
  final String? value;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: context.divider)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontFamily: AppTypography.monoFont,
              fontSize: AppTypography.label,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.6,
              color: context.accentText,
            ),
          ),
          const SizedBox(height: 3),
          child ??
              Text(
                value!,
                style: const TextStyle(
                  fontSize: AppTypography.body,
                  fontWeight: FontWeight.w600,
                  height: 1.45,
                ),
              ),
        ],
      ),
    );
  }
}
