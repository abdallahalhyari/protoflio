import 'package:flutter/material.dart';
import 'package:profile/core/services/cv_service.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_router.dart';
import 'package:profile/features/shell/presentation/controllers/home_controller.dart';
import 'package:profile/features/shell/presentation/controllers/home_navigation_helpers.dart';
import 'package:profile/features/shell/presentation/controllers/home_resume_prompt.dart';
import 'package:profile/features/shell/presentation/controllers/home_route_sync.dart';
import 'package:profile/features/shell/presentation/controllers/home_shell_coordinator.dart';
import 'package:profile/features/shell/presentation/controllers/mobile_scroll_coordinator.dart';
import 'package:profile/features/shell/presentation/pages/home_desktop_pages.dart';
import 'package:profile/features/shell/presentation/widgets/command_palette_dialog.dart';
import 'package:profile/features/shell/presentation/widgets/home_shell_scaffold.dart';
import 'package:profile/features/shell/presentation/widgets/shortcut_help_dialog.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const int _pageCount = 6;
  static const int _mobilePageCount = 7;

  late final PageController _controller;
  late final MobileSectionScrollCoordinator _mobileScroll;
  late final HomeShellCoordinator _coordinator;
  final List<GlobalKey> _desktopPageKeys =
      List.generate(_pageCount, (_) => GlobalKey());
  final List<GlobalKey> _sectionKeys =
      List.generate(_mobilePageCount, (_) => GlobalKey());
  final ValueNotifier<bool> _showScrollToTop = ValueNotifier<bool>(false);
  final FocusNode _focusNode = FocusNode();
  final ValueNotifier<int> _pageIndex = ValueNotifier<int>(0);
  bool? _lastDesktopLayout;
  final ValueNotifier<bool> _isPageTransitioning = ValueNotifier<bool>(false);
  final ValueNotifier<DateTime> _lastPageTurnCompletedAt =
      ValueNotifier<DateTime>(DateTime.fromMillisecondsSinceEpoch(0));
  int _turnId = 0;

  HomeController get _homeController => HomeController(
        pageIndex: _pageIndex,
        showScrollToTop: _showScrollToTop,
        pageCount: _activePageCount,
        goTo: _goTo,
        next: _next,
        prev: _prev,
        scrollToMobileSection: _scrollToMobileSection,
        downloadResume: _downloadResume,
      );

  @override
  void initState() {
    super.initState();
    _coordinator = HomeShellCoordinator(
      contextOf: () => context,
      isMounted: () => mounted,
      pageIndex: _pageIndex,
      mobilePageCount: _mobilePageCount,
      readActivePageCount: () => _activePageCount,
      onGoTo: _goTo,
      onScrollMobile: _scrollToMobileSection,
    )..start();

    _controller = PageController(
      initialPage: _pageIndex.value.clamp(0, _pageCount - 1),
    );
    _controller.addListener(_onScroll);

    _mobileScroll = MobileSectionScrollCoordinator(
      pageIndex: _pageIndex,
      sectionKeys: _sectionKeys,
      showScrollToTop: _showScrollToTop,
      mobilePageCount: _mobilePageCount,
      contextOf: () => context,
      isMounted: () => mounted,
      focusKeyboardNav: _requestKeyboardFocusIfActive,
      onScheduleSettle: _coordinator.scheduleSettle,
      onCancelSettle: _coordinator.cancelSettle,
      onRememberSection: (page) =>
          HomeResumePersistence.rememberSection(page, mobileLayout: true),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    _lastDesktopLayout = reconcileResponsivePortfolioLayout(
      context: context,
      previousDesktopLayout: _lastDesktopLayout,
      pageIndex: _pageIndex,
      desktopPageCount: _pageCount,
      mobilePageCount: _mobilePageCount,
      pageController: _controller,
      isMounted: () => mounted,
      onScheduleSettle: _coordinator.scheduleSettle,
      onScrollMobile: _scrollToMobileSection,
    );

    _coordinator.scheduleArtworkPrecache(context);
  }

  bool _tryScrollActiveDesktopPage(bool forward, double pageFraction) {
    if (!mounted || !AppBreakpoints.isDesktop(context)) return false;
    final page = _pageIndex.value;
    if (page < 0 || page >= _desktopPageKeys.length) return false;
    return tryScrollActiveDesktopPage(
      context,
      _desktopPageKeys[page],
      forward: forward,
      pageFraction: pageFraction,
    );
  }

  void _onScroll() {
    if (!_controller.hasClients || _controller.positions.length != 1) return;
    if (_isPageTransitioning.value) return;
    final page = _controller.page?.round() ?? 0;
    if (page != _pageIndex.value) {
      _pageIndex.value = page;
      SoundService.instance.playPageTurn();
      _coordinator.scheduleSettle(page);
    }
  }

  @override
  void dispose() {
    _coordinator.dispose();
    _controller.removeListener(_onScroll);
    _controller.dispose();
    _mobileScroll.dispose();
    _showScrollToTop.dispose();
    _focusNode.dispose();
    _pageIndex.dispose();
    _isPageTransitioning.dispose();
    _lastPageTurnCompletedAt.dispose();
    super.dispose();
  }

  void _requestKeyboardFocusIfActive() {
    if (!mounted || CaseStudyRouter.hasOpen) return;
    final route = ModalRoute.of(context);
    if (route != null && !route.isCurrent) return;
    _focusNode.requestFocus();
  }

  void _scrollToMobileSection(int index, {bool syncUrl = true}) =>
      _mobileScroll.scrollTo(index, syncUrl: syncUrl);

  void _goTo(int page, {bool syncUrl = true, bool instant = false}) {
    final target = page.clamp(0, _activePageCount - 1);
    if (target == _pageIndex.value) return;
    if (mounted && !AppBreakpoints.isDesktop(context)) {
      _scrollToMobileSection(target, syncUrl: syncUrl);
      return;
    }

    _pageIndex.value = target;
    _requestKeyboardFocusIfActive();
    _coordinator.scheduleSettle(target, pushHistory: syncUrl);

    runDesktopPageTurn(
      context: context,
      controller: _controller,
      target: target,
      instant: instant,
      isPageTransitioning: _isPageTransitioning,
      nextTurnId: () => ++_turnId,
      isCurrentTurn: (turnId) => mounted && turnId == _turnId,
      lastPageTurnCompletedAt: _lastPageTurnCompletedAt,
    );
  }

  void _next() => _goTo(_pageIndex.value + 1);

  void _prev() => _goTo(_pageIndex.value - 1);

  Future<void> _downloadResume() async {
    if (!mounted) return;
    await CvService.open(context);
  }

  void _showShortcutHelp() {
    if (!mounted) return;
    showShortcutHelpDialog(context);
  }

  void _showCommandPalette() {
    if (!mounted) return;
    SoundService.instance.playClick();
    showCommandPaletteDialog(
      context,
      controller: _homeController,
      onShowHelp: _showShortcutHelp,
    );
  }

  int get _activePageCount =>
      AppBreakpoints.isDesktop(context) ? _pageCount : _mobilePageCount;

  @override
  Widget build(BuildContext context) {
    return HomeShellScaffold(
      controller: _homeController,
      consentInset: _coordinator.consentInset,
      focusNode: _focusNode,
      pageCount: _pageCount,
      mobilePageCount: _mobilePageCount,
      pageController: _controller,
      pageIndex: _pageIndex,
      desktopPageKeys: _desktopPageKeys,
      sectionKeys: _sectionKeys,
      isPageTransitioning: _isPageTransitioning,
      lastPageTurnCompletedAt: _lastPageTurnCompletedAt,
      mobileScrollController: _mobileScroll.controller,
      onGoTo: _goTo,
      onNext: _next,
      onPrev: _prev,
      onShowHelp: _showShortcutHelp,
      onShowCommandPalette: _showCommandPalette,
      onTryScrollActivePage: _tryScrollActiveDesktopPage,
      buildDesktopPage: _buildDesktopPage,
    );
  }

  Widget _buildDesktopPage(int index) => buildDesktopPortfolioPage(
        index: index,
        activePage: _pageIndex.value,
        controller: _controller,
        onNext: _next,
        onGoTo: _goTo,
      );
}
