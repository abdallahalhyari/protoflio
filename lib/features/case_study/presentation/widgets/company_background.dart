import 'package:flutter/material.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/company_link_pill.dart';
import 'package:profile/shared/widgets/detail_disclosure.dart';

/// Company publications describe the business separately from the author's
/// contribution. Keep these references outside the results and demo.
class CompanyBackground extends StatelessWidget {
  const CompanyBackground({
    super.key,
    required this.slug,
    required this.company,
    required this.linkedinUrl,
  });

  final String slug;
  final String company;
  final String? linkedinUrl;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final String summary;
    final Map<String, String> sources;
    switch (slug) {
      case 'nathealth':
        summary = l.studyNatBackground;
        sources = {
          l.studyCardWorkflow:
              'https://www.nathealth.net/en/Pages/51/HealthGate?category=42',
        };
      case 'eskadenia':
        summary = l.studyEskBackground;
        sources = const {
          'ESKA Carenet': 'https://eskadenia.com/hospital',
          'ESKA Universities': 'https://eskadenia.com/universities',
        };
      case 'solutions':
        summary = l.studySolBackground;
        sources = {
          l.studyMobileServices:
              'https://itsolutions-now.com/mobility-development/',
          l.studyLoyaltyExample: 'https://itsolutions-now.com/yalla/',
        };
      case 'fais':
        summary = l.studyFaisBackground;
        sources = {
          if (linkedinUrl case final url?) l.studyCompanyLinkedIn: url
        };
      default:
        return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.smd),
      child: DetailDisclosure(
        key: ValueKey('company_background_$slug'),
        label: l.studyCompanySources,
        leading: Icon(Icons.domain_rounded, size: 18, color: context.mutedText),
        children: [
          Text(summary,
              style: TextStyle(
                  fontSize: AppTypography.listTitle,
                  height: 1.55,
                  color: context.onSurface)),
          const SizedBox(height: AppSpacing.smd),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              for (final link in sources.entries)
                CompanyLinkPill(
                  label: link.key,
                  tooltip: '$company · ${link.key}',
                  icon: Icons.article_rounded,
                  isLinkedIn: link.value == linkedinUrl,
                  url: link.value,
                  company: company,
                  type: 'company_source',
                  analyticsEvent: 'case_study_company_link',
                  isDark: context.isDarkMode,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
