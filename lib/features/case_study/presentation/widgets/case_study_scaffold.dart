import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:profile/l10n/app_localizations.dart';

import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/services/analytics_service_stub.dart'
    if (dart.library.js_interop) 'package:profile/core/services/analytics_service_web.dart'
    show watchConsentInset;
import 'package:profile/core/services/cv_service.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/services/url_sync_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_router.dart';
import 'package:profile/features/shell/presentation/controllers/home_controller.dart';
import 'package:profile/features/shell/presentation/utils/home_route_parser.dart';
import 'package:profile/features/shell/presentation/widgets/command_palette_dialog.dart';
import 'package:profile/features/shell/presentation/widgets/desktop_keyboard_nav.dart';
import 'package:profile/features/shell/presentation/widgets/page_background.dart';
import 'package:profile/features/shell/presentation/widgets/shortcut_help_dialog.dart';
import 'package:profile/features/case_study/presentation/widgets/header/case_study_share_util.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_layout.dart';
import 'package:profile/features/case_study/presentation/pages/related_case_studies.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_reading_companion.dart';
import 'package:profile/features/shell/presentation/widgets/app_bar/app_bar_theme_toggle.dart';
import 'package:profile/shared/widgets/conditional_blur.dart';

part 'case_study_app_bar.dart';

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
  final FocusNode _focusNode = FocusNode(debugLabel: 'CaseStudyFocus');
  final ValueNotifier<int> _palettePageIndex = ValueNotifier<int>(1);
  final ValueNotifier<bool> _paletteScrollToTop = ValueNotifier<bool>(false);
  final _consentInset = ValueNotifier<double>(0);
  late final VoidCallback _stopConsentListener;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _keys = CaseStudyChapterKeys();
    _stopConsentListener =
        watchConsentInset((height) => _consentInset.value = height);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final route = ModalRoute.of(context);
      if ((route == null || route.isCurrent) && !_focusNode.hasFocus) {
        _focusNode.requestFocus();
      }
    });
  }

  @override
  void dispose() {
    _stopConsentListener();
    _consentInset.dispose();
    _focusNode.dispose();
    _palettePageIndex.dispose();
    _paletteScrollToTop.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _handleBack() {
    Analytics.event('case_study_back', params: {'study': widget.slug});
    Navigator.of(context).maybePop();
  }

  void _openCommandPalette() {
    if (!mounted) return;
    SoundService.instance.playClick();
    final jumpController = HomeController(
      pageIndex: _palettePageIndex,
      showScrollToTop: _paletteScrollToTop,
      pageCount: AppBreakpoints.isDesktop(context) ? 6 : 7,
      goTo: (int page, {bool syncUrl = true}) {
        if (!mounted) return;
        final mobileLayout = !AppBreakpoints.isDesktop(context);
        final fallbackHash = UrlSyncService.instance.indexToHash(
          page,
          mobileLayout: mobileLayout,
        );
        final currentHash = UrlSyncService.instance.getInitialHash();
        final keepSubRoute = !syncUrl &&
            currentHash != null &&
            UrlSyncService.instance.hashToIndex(currentHash) == page &&
            HomeRouteParser.subSlugFromHash(currentHash) != null;
        CaseStudyRouter.popToSection(
          context,
          keepSubRoute ? currentHash : fallbackHash,
        );
      },
      next: () {},
      prev: () {},
      scrollToMobileSection: (int _, {bool syncUrl = true}) {},
      downloadResume: () => CvService.open(context),
    );
    showCommandPaletteDialog(
      context,
      controller: jumpController,
      onShowHelp: () => showShortcutHelpDialog(context),
    );
  }

  KeyEventResult _handleKeyEvent(KeyEvent event) {
    final modalRoute = ModalRoute.of(context);
    if (modalRoute != null && !modalRoute.isCurrent) {
      return KeyEventResult.ignored;
    }
    if (DesktopKeyboardNav.isCommandPaletteShortcut(event)) {
      _openCommandPalette();
      return KeyEventResult.handled;
    }
    if (event is KeyDownEvent &&
        event.logicalKey == LogicalKeyboardKey.escape) {
      _handleBack();
      return KeyEventResult.handled;
    }
    if (event is KeyDownEvent &&
        !DesktopKeyboardNav.isTypingInField() &&
        !DesktopKeyboardNav.hasModifierKey() &&
        (event.logicalKey == LogicalKeyboardKey.question ||
            event.logicalKey == LogicalKeyboardKey.slash)) {
      SoundService.instance.playClick();
      showShortcutHelpDialog(context);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = AppBreakpoints.isDesktop(context);
    final hPad = CaseStudyLayout.horizontalPadding(context);

    final chapters = _keys.buildStandardChapters(AppLocalizations.of(context)!);

    return CallbackShortcuts(
      bindings: <ShortcutActivator, VoidCallback>{
        const SingleActivator(LogicalKeyboardKey.escape): _handleBack,
      },
      child: Focus(
        focusNode: _focusNode,
        autofocus: true,
        onKeyEvent: (_, event) => _handleKeyEvent(event),
        child: Scaffold(
          extendBody: true,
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
                  _CaseStudySliverAppBar(
                    slug: widget.slug,
                    appBarTitle: widget.appBarTitle,
                    shareTitle: widget.shareTitle,
                    isDesktop: isDesktop,
                    onBack: _handleBack,
                    onOpenPalette: _openCommandPalette,
                  ),
                  SliverPadding(
                    // Leave the final project links clear of the reading dock.
                    padding: EdgeInsets.fromLTRB(
                      hPad,
                      AppSpacing.xl,
                      hPad,
                      AppSpacing.xl +
                          104 +
                          MediaQuery.paddingOf(context).bottom,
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
