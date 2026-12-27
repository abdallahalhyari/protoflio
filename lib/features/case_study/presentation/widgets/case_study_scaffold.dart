import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:profile/l10n/app_localizations.dart';

import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/services/analytics_service_stub.dart'
    if (dart.library.js_interop) 'package:profile/core/services/analytics_service_web.dart'
    show watchConsentInset;
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/shell/presentation/widgets/page_background.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_corporate_header.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_layout.dart';
import 'package:profile/features/case_study/presentation/pages/related_case_studies.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_reading_companion.dart';
import 'package:profile/shared/widgets/conditional_blur.dart';

/// Encapsulates the GlobalKeys for standard case study chapters.
class CaseStudyChapterKeys {
  final GlobalKey problemKey = GlobalKey();
  final GlobalKey roleKey = GlobalKey();
  final GlobalKey archKey = GlobalKey();
  final GlobalKey demoKey = GlobalKey();
  final GlobalKey outcomesKey = GlobalKey();
  final GlobalKey lessonsKey = GlobalKey();

  List<CaseStudyChapter> buildStandardChapters(AppLocalizations l10n) => [
        CaseStudyChapter(
          id: 'problem',
          label: l10n.studyDockProblem,
          shortLabel: l10n.studyDockProblemShort,
          key: problemKey,
        ),
        CaseStudyChapter(
          id: 'role',
          label: l10n.studyDockRole,
          shortLabel: l10n.studyDockRole,
          key: roleKey,
        ),
        CaseStudyChapter(
          id: 'architecture',
          label: l10n.studyDockArch,
          shortLabel: l10n.studyDockArch,
          key: archKey,
        ),
        CaseStudyChapter(
          id: 'outcomes',
          label: l10n.studyDockOutcomes,
          shortLabel: l10n.studyDockOutcomesShort,
          key: outcomesKey,
        ),
        CaseStudyChapter(
          id: 'lessons',
          label: l10n.studyDockLessons,
          shortLabel: l10n.studyDockLessons,
          key: lessonsKey,
        ),
      ];
}

/// Unified layout scaffold for enterprise case studies.
/// Encapsulates the scroll controller, reading companion dock, pinned sliver
/// app bar, back navigation with analytics, and responsive margin padding.
class CaseStudyScaffold extends StatefulWidget {
  const CaseStudyScaffold({
    super.key,
    required this.slug,
    required this.appBarTitle,
    required this.shareTitle,
    required this.sliversBuilder,
  });

  final String slug;
  final String appBarTitle;
  final String shareTitle;
  final List<Widget> Function(
    BuildContext context,
    CaseStudyChapterKeys keys,
    bool isDesktop,
  ) sliversBuilder;

  @override
  State<CaseStudyScaffold> createState() => _CaseStudyScaffoldState();
}

class _CaseStudyScaffoldState extends State<CaseStudyScaffold> {
  late final ScrollController _scrollController;
  late final CaseStudyChapterKeys _keys;
  final _consentInset = ValueNotifier<double>(0);
  late final VoidCallback _stopConsentListener;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _keys = CaseStudyChapterKeys();
    _stopConsentListener =
        watchConsentInset((height) => _consentInset.value = height);
  }

  @override
  void dispose() {
    _stopConsentListener();
    _consentInset.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _handleBack() {
    Analytics.event('case_study_back', params: {'study': widget.slug});
    Navigator.of(context).maybePop();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDesktop = AppBreakpoints.isDesktop(context);
    final hPad = CaseStudyLayout.horizontalPadding(context);

    final chapters = _keys.buildStandardChapters(AppLocalizations.of(context)!);

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.escape): _handleBack,
      },
      child: FocusScope(
        autofocus: true,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          bottomNavigationBar: ValueListenableBuilder<double>(
            valueListenable: _consentInset,
            builder: (context, height, _) => SizedBox(height: height),
          ),
          body: PageBackground(
            child: CaseStudyReadingCompanion(
              scrollController: _scrollController,
              chapters: chapters,
              child: CustomScrollView(
                controller: _scrollController,
                slivers: [
                  SliverAppBar(
                    pinned: true,
                    backgroundColor: context.glassSurface,
                    surfaceTintColor: Colors.transparent,
                    elevation: 0,
                    flexibleSpace: const ConditionalBlur(
                      sigma: 16,
                      child: SizedBox.expand(),
                    ),
                    bottom: PreferredSize(
                      preferredSize: const Size.fromHeight(1),
                      child: Divider(
                          height: 1, thickness: 1, color: context.divider),
                    ),
                    leadingWidth: isDesktop ? 72 : 56,
                    leading: Padding(
                      padding: EdgeInsetsDirectional.only(
                        start: isDesktop ? 16 : 4,
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back_rounded),
                        tooltip:
                            AppLocalizations.of(context)!.studyBackToPortfolio,
                        onPressed: _handleBack,
                      ),
                    ),
                    title: Text(
                      widget.appBarTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: AppTypography.body,
                        fontWeight: FontWeight.w700,
                        color: scheme.onSurface.withValues(alpha: 0.85),
                      ),
                    ),
                    actions: [
                      CaseStudySwitcher(currentSlug: widget.slug),
                      CaseStudyToolbarShareButton(
                        slug: widget.slug,
                        title: widget.shareTitle,
                      ),
                      SizedBox(width: isDesktop ? 24 : AppSpacing.sm),
                    ],
                  ),
                  SliverPadding(
                    // Leave the final project links clear of the reading dock.
                    padding: EdgeInsets.fromLTRB(
                      hPad,
                      AppSpacing.xl,
                      hPad,
                      AppSpacing.xl + 72 + MediaQuery.paddingOf(context).bottom,
                    ),
                    sliver: SliverList.list(
                      children:
                          widget.sliversBuilder(context, _keys, isDesktop),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
