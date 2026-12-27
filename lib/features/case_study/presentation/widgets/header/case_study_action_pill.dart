import 'package:flutter/material.dart';
import 'package:profile/shared/widgets/company_link_pill.dart';

class CaseStudyActionPill extends StatelessWidget {
  final String label;
  final String tooltip;
  final IconData? icon;
  final bool isLinkedIn;
  final String url;
  final String company;
  final String type;
  final ColorScheme scheme;
  final bool isDark;

  const CaseStudyActionPill({
    super.key,
    required this.label,
    required this.tooltip,
    this.icon,
    this.isLinkedIn = false,
    required this.url,
    required this.company,
    required this.type,
    required this.scheme,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return CompanyLinkPill(
      label: label,
      tooltip: tooltip,
      icon: icon,
      isLinkedIn: isLinkedIn,
      url: url,
      company: company,
      type: type,
      analyticsEvent: 'case_study_company_link',
      isDark: isDark,
      singleLine: true,
    );
  }
}
