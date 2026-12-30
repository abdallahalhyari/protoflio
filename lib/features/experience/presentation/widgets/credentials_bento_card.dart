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

part 'credentials_bento_items.dart';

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
                final accentMark = context.sequenceLine;
                final education = repo.getEducation();
                final certifications = repo.getCertifications();
                final isDark = context.isDarkMode;
                return SpecularSpotlight(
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
                        _BentoSectionSubhead(text: l10n.sectionEducation),
                        for (var i = 0; i < education.length; i++)
                          _BentoCredentialRow(
                            title: education[i].degree,
                            lines: [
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
                                isLast: i == certifications.length - 1,
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _certEntry(String cert, {required bool isLast}) {
    final i = cert.lastIndexOf(' — ');
    final title = i < 0 ? cert : cert.substring(0, i);
    final lines = i < 0 ? const <String>[] : [cert.substring(i + 3)];
    return Builder(
      builder: (context) => _BentoCredentialRow(
        title: title,
        lines: lines,
        icon: Icons.workspace_premium_rounded,
        iconColor: context.accentText,
        isLast: isLast,
      ),
    );
  }
}
