import 'package:flutter/material.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_router.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/directional_icon.dart';

import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/widgets/detail_disclosure.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:profile/features/experience/domain/repositories/experience_repository.dart';
import 'package:profile/shared/utils/bidi.dart';
import 'package:profile/shared/widgets/specular_spotlight.dart';

/// Education and certifications beside the career timeline: one card,
/// two plain subheads. A certification's provider sits on its own muted
/// line under the course name.
class CredentialsBentoCard extends StatelessWidget {
  final bool isVisible;
  final bool isDesktop;

  const CredentialsBentoCard({
    super.key,
    required this.isVisible,
    required this.isDesktop,
  });

  @override
  Widget build(BuildContext context) {
    final reduceMotion = AppMedia.reduceMotion(context);
    return AnimatedOpacity(
      duration: reduceMotion ? Duration.zero : AppMotion.entry,
      curve: AppMotion.easeOutSnappy,
      opacity: isVisible ? 1.0 : 0.0,
      child: AnimatedSlide(
        duration: reduceMotion ? Duration.zero : AppMotion.entry,
        curve: AppMotion.easeOutSnappy,
        offset: isVisible || reduceMotion || isDesktop
            ? Offset.zero
            : const Offset(0, 0.035),
        child: Container(
          width: double.infinity,
          margin: EdgeInsets.only(bottom: isDesktop ? 0 : AppSpacing.lg),
          child: RepaintBoundary(
            child: Builder(
              builder: (context) {
                final l10n = AppLocalizations.of(context)!;
                final repo = context.read<ExperienceRepository>();
                final muted = TextStyle(
                  color: context.mutedText,
                  fontSize: AppTypography.body,
                  height: 1.50,
                );

                final accentMark = context.sequenceLine;
                final rtl = Directionality.of(context) == TextDirection.rtl;

                Widget subhead(String text) => Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: Semantics(
                        header: true,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 2.5,
                              height: 20,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    context.accentText,
                                    context.accentText.withValues(alpha: 0.25),
                                  ],
                                ),
                                borderRadius:
                                    BorderRadius.circular(AppRadius.xxs),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Flexible(
                              child: Text(
                                text,
                                style: TextStyle(
                                  fontFamily:
                                      AppTypography.headingFamily(rtl: rtl),
                                  color: context.onSurface,
                                  fontSize: rtl ? AppTypography.title : 26,
                                  fontWeight:
                                      rtl ? FontWeight.w500 : FontWeight.w400,
                                  letterSpacing: 0,
                                  height: 1.15,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );

                Widget entry(
                  String title,
                  List<String> lines, {
                  required IconData icon,
                  required Color iconColor,
                  bool isLast = false,
                  Widget? footer,
                }) =>
                    Container(
                      padding: EdgeInsets.only(bottom: isLast ? 0 : 12),
                      margin: EdgeInsets.only(bottom: isLast ? 0 : 12),
                      decoration: isLast
                          ? null
                          : BoxDecoration(
                              border: Border(
                                bottom: BorderSide(color: context.divider),
                              ),
                            ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 30,
                            height: 30,
                            margin: const EdgeInsetsDirectional.only(
                                top: 1, end: 12),
                            decoration: BoxDecoration(
                              color: iconColor.withValues(
                                alpha: context.isDarkMode ? 0.14 : 0.10,
                              ),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: iconColor.withValues(
                                  alpha: context.isDarkMode ? 0.28 : 0.22,
                                ),
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Icon(icon, size: 15, color: iconColor),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  title,
                                  textDirection:
                                      textDirectionFor(context, title),
                                  textAlign: rtlAlignedStart(context, title),
                                  style: TextStyle(
                                    color: context.onSurface,
                                    fontSize: AppTypography.body,
                                    fontWeight: FontWeight.w600,
                                    height: 1.35,
                                  ),
                                ),
                                if (lines.isNotEmpty) const SizedBox(height: 2),
                                for (final line in lines)
                                  Text(
                                    line,
                                    textDirection:
                                        textDirectionFor(context, line),
                                    textAlign: rtlAlignedStart(context, line),
                                    style: muted,
                                  ),
                                if (footer != null) ...[
                                  const SizedBox(height: AppSpacing.xs),
                                  footer,
                                ],
                              ],
                            ),
                          ),
                        ],
                      ),
                    );

                final education = repo.getEducation();
                final certifications = repo.getCertifications();
                final isDark = context.isDarkMode;
                final content = SpecularSpotlight(
                  tint: accentMark,
                  child: Container(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    decoration: BoxDecoration(
                      color: context.cardGlass,
                      gradient: isDark
                          ? const LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                AppColors.darkCardHover,
                                AppColors.darkCard,
                              ],
                              stops: [0.0, 0.45],
                            )
                          : null,
                      borderRadius: BorderRadius.circular(AppRadius.container),
                      border: Border.all(color: context.glassBorder),
                      boxShadow: isDark
                          ? AppElevation.floating(true)
                          : AppElevation.subtle(false),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        subhead(l10n.sectionEducation),
                        for (var i = 0; i < education.length; i++)
                          entry(
                            education[i].degree,
                            [
                              '${education[i].institution}, ${education[i].period}',
                              if (education[i].note != null) education[i].note!,
                            ],
                            icon: Icons.school_rounded,
                            iconColor: accentMark,
                            isLast: i == education.length - 1,
                            footer:
                                education[i].institution.contains('Al-Hussein')
                                    ? _RaqibJoEducationLink(
                                        label: l10n.raqibEduAction,
                                      )
                                    : null,
                          ),
                        const SizedBox(height: AppSpacing.sm),
                        DetailDisclosure(
                            label: l10n.sectionCertifications,
                            primary: true,
                            trailingBadge: '${certifications.length}',
                            children: [
                              for (var i = 0; i < certifications.length; i++)
                                _certEntry(
                                  certifications[i],
                                  (title, lines) => entry(
                                    title,
                                    lines,
                                    icon: Icons.workspace_premium_rounded,
                                    iconColor: context.accentText,
                                    isLast: i == certifications.length - 1,
                                  ),
                                ),
                            ]),
                      ],
                    ),
                  ),
                );

                return content;
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _certEntry(
    String cert,
    Widget Function(String, List<String>) entry,
  ) {
    final i = cert.lastIndexOf(' — ');
    if (i < 0) return entry(cert, const []);
    return entry(cert.substring(0, i), [cert.substring(i + 3)]);
  }
}

class _RaqibJoEducationLink extends StatelessWidget {
  const _RaqibJoEducationLink({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final accent = context.adaptiveAccentText(context.accentText);
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          key: const Key('edu_raqibjo_link'),
          onTap: () {
            SoundService.instance.playClick();
            Analytics.event('education_capstone_click', params: {
              'study': 'raqibjo',
            });
            CaseStudyRouter.push(context, 'raqibjo');
          },
          borderRadius: BorderRadius.circular(AppRadius.control),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 36),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: accent.withValues(alpha: isDark ? 0.12 : 0.08),
                borderRadius: BorderRadius.circular(AppRadius.control),
                border: Border.all(
                  color: accent.withValues(alpha: isDark ? 0.34 : 0.26),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.menu_book_rounded, size: 14, color: accent),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      label,
                      style: TextStyle(
                        color: accent,
                        fontSize: AppTypography.caption,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  DirIcon(Icons.arrow_forward_rounded, size: 14, color: accent),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
