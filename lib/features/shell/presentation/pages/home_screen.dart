import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show HardwareKeyboard;
import 'package:profile/core/services/analytics_service_stub.dart'
    if (dart.library.js_interop) 'package:profile/core/services/analytics_service_web.dart'
    show watchConsentInset;
import 'package:profile/core/services/cv_service.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/services/url_sync_service.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/about/presentation/about_navigation.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_router.dart';
import 'package:profile/features/shell/presentation/controllers/home_controller.dart';
import 'package:profile/features/shell/presentation/controllers/home_navigation_helpers.dart';
import 'package:profile/features/shell/presentation/controllers/home_resume_prompt.dart';
import 'package:profile/features/shell/presentation/controllers/home_route_sync.dart';
import 'package:profile/features/shell/presentation/controllers/mobile_scroll_coordinator.dart';
import 'package:profile/features/shell/presentation/pages/home_desktop_pages.dart';
import 'package:profile/features/shell/presentation/utils/home_route_parser.dart';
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
  final List<GlobalKey> _desktopPageKeys =
      List.generate(_pageCount, (_) => GlobalKey());
  final List<GlobalKey> _sectionKeys =
      List.generate(_mobilePageCount, (_) => GlobalKey());
  final ValueNotifier<bool> _showScrollToTop = ValueNotifier<bool>(false);
  final FocusNode _focusNode = FocusNode();
  final ValueNotifier<int> _pageIndex = ValueNotifier<int>(0);
  final _consentInset = ValueNotifier<double>(0);
  late final VoidCallback _stopConsentListener;
  Timer? _idlePrecacheTimer;
  Timer? _idlePrefetchTimer;
  bool _imagesPrecached = false;
  bool? _lastDesktopLayout;
  Timer? _settleTimer;
  final ValueNotifier<bool> _isPageTransitioning = ValueNotifier<bool>(false);
  final ValueNotifier<DateTime> _lastPageTurnCompletedAt =
      ValueNotifier<DateTime>(DateTime.fromMillisecondsSinceEpoch(0));
  int _turnId = 0;
  void Function()? _cancelHashListener;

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
    _stopConsentListener =
        watchConsentInset((height) => _consentInset.value = height);
    final shouldOfferResume = applyInitialPortfolioRoute(
      contextOf: () => context,
      isMounted: () => mounted,
      pageIndex: _pageIndex,
      mobilePageCount: _mobilePageCount,
    );
    if (shouldOfferResume) {
      unawaited(offerHomeResume(
        context: context,
        pageIndex: _pageIndex,
        consentInset: _consentInset,
        readActivePageCount: () => _activePageCount,
        onGoTo: _goTo,
        onScrollMobile: _scrollToMobileSection,
      ));
    }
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
      onScheduleSettle: _scheduleSettle,
      onCancelSettle: () => _settleTimer?.cancel(),
      onRememberSection: (page) =>
          HomeResumePersistence.rememberSection(page, mobileLayout: true),
    );

    _schedulePrefetch();
    CaseStudyRouter.pendingSectionRequest.addListener(_onCaseStudySectionJump);

    _cancelHashListener = listenPortfolioHashChanges(
      contextOf: () => context,
      isMounted: () => mounted,
      pageIndex: _pageIndex,
      readActivePageCount: () => _activePageCount,
      onGoTo: _goTo,
    );

    if (_pageIndex.value > 0) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && !AppBreakpoints.isDesktop(context)) {
          _scrollToMobileSection(_pageIndex.value, syncUrl: false);
        }
      });
    }
  }

  void _schedulePrefetch() {
    if (WidgetsBinding.instance.runtimeType.toString().contains('Test')) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _idlePrefetchTimer?.cancel();
      _idlePrefetchTimer = Timer(AppMotion.idleMount, () {
        if (!mounted) return;
        unawaited(prefetchPortfolioSections(
          currentPage: _pageIndex.value,
          isMounted: () => mounted,
        ));
      });
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final isDesktop = AppBreakpoints.isDesktop(context);
    if (_lastDesktopLayout != isDesktop) {
      final previousLayout = _lastDesktopLayout;
      _lastDesktopLayout = isDesktop;
      if (isDesktop) {
        if (_pageIndex.value >= _pageCount) {
          _pageIndex.value = _pageCount - 1;
        }
        if (previousLayout != null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted && _controller.hasClients) {
              _controller.jumpToPage(_pageIndex.value);
              _scheduleSettle(_pageIndex.value);
            }
          });
        }
      } else {
        if (_pageIndex.value == _pageCount - 1 &&
            aboutTabRequest.value != AboutTabs.profile) {
          _pageIndex.value = _mobilePageCount - 1;
        }
        if (previousLayout != null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              _scrollToMobileSection(_pageIndex.value);
            }
          });
        }
      }
    }

    if (_imagesPrecached) return;
    _imagesPrecached = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      precacheImage(const AssetImage('assets/my_image.webp'), context);
      _idlePrecacheTimer?.cancel();
      _idlePrecacheTimer = Timer(AppMotion.idleMount, () {
        if (mounted) precacheDeferredProjectArtwork(context);
      });
    });
  }

  void _onCaseStudySectionJump() {
    final section = CaseStudyRouter.pendingSectionRequest.value;
    if (section == null || !mounted) return;
    CaseStudyRouter.pendingSectionRequest.value = null;
    HomeRouteParser.applyAboutTabFromSection(section);
    HomeRouteParser.applySectionSubRoute(
      section,
      HomeRouteParser.sectionFromHash(section),
    );
    final target = UrlSyncService.instance
        .hashToIndex(section)
        .clamp(0, _activePageCount - 1);
    _goTo(target, syncUrl: false);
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

  void _scheduleSettle(int page, {bool pushHistory = false}) {
    _settleTimer?.cancel();
    _settleTimer = Timer(AppMotion.sm, () {
      if (!mounted) return;
      dispatchSectionSettled(
        context: context,
        page: page,
        mobileLayout: !AppBreakpoints.isDesktop(context),
        pushHistory: pushHistory,
      );
    });
  }

  void _onScroll() {
    if (!_controller.hasClients || _controller.positions.length != 1) return;
    if (_isPageTransitioning.value) return;
    final page = _controller.page?.round() ?? 0;
    if (page != _pageIndex.value) {
      _pageIndex.value = page;
      SoundService.instance.playPageTurn();
      _scheduleSettle(page);
    }
  }

  @override
  void dispose() {
    _settleTimer?.cancel();
    _idlePrefetchTimer?.cancel();
    _idlePrecacheTimer?.cancel();
    CaseStudyRouter.pendingSectionRequest
        .removeListener(_onCaseStudySectionJump);
    _cancelHashListener?.call();
    _controller.removeListener(_onScroll);
    _controller.dispose();
    _mobileScroll.dispose();
    _stopConsentListener();
    _consentInset.dispose();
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
    _scheduleSettle(target, pushHistory: syncUrl);

    if (_controller.hasClients && _controller.positions.length == 1) {
      final wasTransitioning = _isPageTransitioning.value;
      _isPageTransitioning.value = true;
      final current = _controller.page?.round() ?? target;
      if (!wasTransitioning && (target - current).abs() > 1) {
        final preStep = target > current ? target - 1 : target + 1;
        _controller.jumpToPage(preStep);
      }
      SoundService.instance.playPageTurn();
      final turnId = ++_turnId;
      void settle() {
        if (!mounted || turnId != _turnId) return;
        _isPageTransitioning.value = false;
        _lastPageTurnCompletedAt.value = DateTime.now();
      }

      if (instant ||
          HardwareKeyboard.instance.logicalKeysPressed.isNotEmpty ||
          AppMedia.reduceMotion(context)) {
        _controller.jumpToPage(target);
        settle();
        return;
      }
      _controller
          .animateToPage(
            target,
            duration: AppMotion.pageTurn,
            curve: AppMotion.easeOutSnappy,
          )
          .then((_) => settle())
          .catchError((_) => settle());
    }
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
      consentInset: _consentInset,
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
