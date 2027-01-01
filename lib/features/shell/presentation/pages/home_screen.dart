import 'package:flutter/material.dart';
import 'package:profile/core/services/cv_service.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_router.dart';
import 'package:profile/features/shell/presentation/controllers/home_controller.dart';
import 'package:profile/features/shell/presentation/controllers/home_navigation_helpers.dart';
import 'package:profile/features/shell/presentation/controllers/home_route_sync.dart';
import 'package:profile/features/shell/presentation/controllers/home_shell_coordinator.dart';
import 'package:profile/features/shell/presentation/controllers/section_scroll_coordinator.dart';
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

  late final SectionScrollCoordinator _mobileScroll;
  late final SectionScrollCoordinator _desktopScroll;
  late final HomeShellCoordinator _coordinator;
  final List<GlobalKey> _desktopPageKeys =
      List.generate(_pageCount, (_) => GlobalKey());
  final List<GlobalKey> _sectionKeys =
      List.generate(_mobilePageCount, (_) => GlobalKey());
  final ValueNotifier<bool> _showScrollToTop = ValueNotifier<bool>(false);
  final FocusNode _focusNode = FocusNode();
  final ValueNotifier<int> _pageIndex = ValueNotifier<int>(0);
  bool? _lastDesktopLayout;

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

    _desktopScroll = SectionScrollCoordinator(
      pageIndex: _pageIndex,
      sectionKeys: _desktopPageKeys,
      showScrollToTop: _showScrollToTop,
      sectionCount: _pageCount,
      contextOf: () => context,
      isMounted: () => mounted,
      focusKeyboardNav: _requestKeyboardFocusIfActive,
      onScheduleSettle: _coordinator.scheduleSettle,
      onCancelSettle: _coordinator.cancelSettle,
      onRememberSection: (page) =>
          HomeResumePersistence.rememberSection(page, mobileLayout: false),
    );

    _mobileScroll = SectionScrollCoordinator(
      pageIndex: _pageIndex,
      sectionKeys: _sectionKeys,
      showScrollToTop: _showScrollToTop,
      sectionCount: _mobilePageCount,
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
      isMounted: () => mounted,
      onScrollDesktop: (index) =>
          _desktopScroll.scrollTo(index, syncUrl: false),
      onScrollMobile: _scrollToMobileSection,
    );
    _coordinator.scheduleArtworkPrecache(context);
  }

  bool _tryScrollPortfolio(bool forward, double pageFraction) {
    if (!mounted) return false;
    final controller = AppBreakpoints.isDesktop(context)
        ? _desktopScroll.controller
        : _mobileScroll.controller;
    if (!controller.hasClients) return false;
    final position = controller.position;
    final delta =
        position.viewportDimension * pageFraction * (forward ? 1 : -1);
    final target = (position.pixels + delta)
        .clamp(position.minScrollExtent, position.maxScrollExtent);
    if ((target - position.pixels).abs() < 1) return false;
    if (AppMedia.reduceMotion(context)) {
      controller.jumpTo(target);
    } else {
      controller.animateTo(target,
          duration: AppMotion.sectionScroll, curve: AppMotion.standard);
    }
    return true;
  }

  @override
  void dispose() {
    _coordinator.dispose();
    _mobileScroll.dispose();
    _desktopScroll.dispose();
    _showScrollToTop.dispose();
    _focusNode.dispose();
    _pageIndex.dispose();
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

  void _goTo(int page, {bool syncUrl = true}) {
    final target = page.clamp(0, _activePageCount - 1);
    if (mounted && AppBreakpoints.isDesktop(context)) {
      _desktopScroll.scrollTo(target, syncUrl: syncUrl);
    } else {
      _scrollToMobileSection(target, syncUrl: syncUrl);
    }
  }

  void _next() {
    if (_pageIndex.value < _activePageCount - 1) _goTo(_pageIndex.value + 1);
  }

  void _prev() {
    if (_pageIndex.value > 0) _goTo(_pageIndex.value - 1);
  }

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
      pageIndex: _pageIndex,
      desktopPageKeys: _desktopPageKeys,
      sectionKeys: _sectionKeys,
      mobileScrollController: _mobileScroll.controller,
      desktopScrollController: _desktopScroll.controller,
      onDesktopUserScroll: _desktopScroll.cancelJump,
      onMobileUserScroll: _mobileScroll.cancelJump,
      onGoTo: _goTo,
      onNext: _next,
      onPrev: _prev,
      onShowHelp: _showShortcutHelp,
      onShowCommandPalette: _showCommandPalette,
      onTryScrollActivePage: _tryScrollPortfolio,
      buildDesktopPage: _buildDesktopPage,
    );
  }

  Widget _buildDesktopPage(int index) => buildDesktopPortfolioPage(
        index: index,
        activePage: _pageIndex.value,
        onNext: _next,
        onGoTo: _goTo,
      );
}
