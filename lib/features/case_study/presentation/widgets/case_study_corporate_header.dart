import 'package:flutter/material.dart';
import 'package:profile/l10n/app_localizations.dart';

import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';

import 'package:profile/shared/widgets/company_link_pill.dart';

export 'package:profile/features/case_study/presentation/widgets/header/case_study_share_util.dart';

class CaseStudyCorporateHeader extends StatelessWidget {
  final String company;
  final String? websiteUrl;
  final String? linkedinUrl;
  final String slug;
  final String title;

  const CaseStudyCorporateHeader({
    super.key,
    required this.company,
    this.websiteUrl,
    this.linkedinUrl,
    required this.slug,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final hasWebsite = websiteUrl != null && websiteUrl!.isNotEmpty;
    final hasLinkedIn = linkedinUrl != null && linkedinUrl!.isNotEmpty;
    if (!hasWebsite && !hasLinkedIn) return const SizedBox.shrink();

    final isDark = context.isDarkMode;
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.md),
      child: Wrap(
        spacing: 10,
        runSpacing: 8,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          if (hasWebsite)
            CompanyLinkPill(
              label: l10n.studyOfficialWebsite,
              tooltip: l10n.studyVisitWebsite(company),
              icon: Icons.language_rounded,
              url: websiteUrl!,
              company: company,
              type: 'website',
              analyticsEvent: 'case_study_company_link',
              isDark: isDark,
              singleLine: true,
            ),
          if (hasLinkedIn)
            CompanyLinkPill(
              label: l10n.studyCompanyLinkedIn,
              tooltip: l10n.studyViewOnLinkedIn(company),
              isLinkedIn: true,
              url: linkedinUrl!,
              company: company,
              type: 'linkedin',
              analyticsEvent: 'case_study_company_link',
              isDark: isDark,
              singleLine: true,
            ),
        ],
      ),
    );
  }
}
