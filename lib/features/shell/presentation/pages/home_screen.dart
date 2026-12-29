import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart' show HardwareKeyboard;
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/services/analytics_service_stub.dart'
    if (dart.library.js_interop) 'package:profile/core/services/analytics_service_web.dart'
    show watchConsentInset;
import 'package:profile/core/services/cv_service.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/services/url_sync_service.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/about/presentation/about_navigation.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_router.dart';
import 'package:profile/features/contact/presentation/pages/contact_page.dart'
    deferred as contact_lib;
import 'package:profile/features/engineering/presentation/pages/engineering_page.dart'
    deferred as engineering_lib;
import 'package:profile/features/experience/presentation/pages/experience_page.dart'
    deferred as experience_lib;
import 'package:profile/features/intro/presentation/pages/intro_page.dart';
import 'package:profile/features/projects/presentation/pages/projects_page.dart'
    deferred as projects_lib;
import 'package:profile/features/shell/presentation/controllers/home_controller.dart';
import 'package:profile/features/shell/presentation/controllers/home_navigation_helpers.dart';
import 'package:profile/features/shell/presentation/utils/home_route_parser.dart';
import 'package:profile/features/shell/presentation/widgets/command_palette_dialog.dart';
import 'package:profile/features/shell/presentation/widgets/deferred_page.dart';
import 'package:profile/features/shell/presentation/widgets/desktop_home_layout.dart';
import 'package:profile/features/shell/presentation/widgets/desktop_keyboard_nav.dart';
import 'package:profile/features/shell/presentation/widgets/mobile_app_bar.dart';
import 'package:profile/features/shell/presentation/widgets/mobile_home_layout.dart';
import 'package:profile/features/shell/presentation/widgets/page_background.dart';
import 'package:profile/features/shell/presentation/widgets/portfolio_nav.dart';
import 'package:profile/features/shell/presentation/widgets/shortcut_help_dialog.dart';
import 'package:profile/features/skills/presentation/pages/skills_page.dart'
    deferred as skills_lib;
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/app_toast.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const int _pageCount = 6;
  static const int _mobilePageCount = 7;

  late final PageController _controller;
  late final ScrollController _mobileScrollController;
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
  bool _imagesPrecached = false;
  bool? _lastDesktopLayout;
  Timer? _settleTimer;
  final ValueNotifier<bool> _isPageTransitioning = ValueNotifier<bool>(false);
  final ValueNotifier<DateTime> _lastPageTurnCompletedAt =
      ValueNotifier<DateTime>(DateTime.fromMillisecondsSinceEpoch(0));
  int _turnId = 0;
  void Function()? _cancelHashListener;
  double _lastMobileScrollSample = -1e9;
  int _mobileJumpId = 0;
  bool _mobileJumpInFlight = false;
  bool _mobileSweepScheduled = false;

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
    final initialHash = UrlSyncService.instance.getInitialHash();
    final initialSection = HomeRouteParser.sectionFromHash(initialHash);
    final initialSlug = HomeRouteParser.caseStudySlugFromHash(initialHash);

    if (initialSection != null) {
      _pageIndex.value = UrlSyncService.instance
          .hashToIndex(initialSection)
          .clamp(0, _mobilePageCount - 1);
      HomeRouteParser.applyAboutTabFromSection(initialSection);
      HomeRouteParser.applySectionSubRoute(initialHash, initialSection);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final knownSlug =
            initialSlug == null || CaseStudyRouter.has(initialSlug);
        UrlSyncService.instance.updateTitle(
          UrlSyncService.instance.titleForHash(
              knownSlug ? (initialHash ?? initialSection) : initialSection),
        );
      });
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        UrlSyncService.instance.updateTitle(UrlSyncService.baseTitle);
      });
    }
    if (initialSection == null || initialSection == 'home') {
      unawaited(_offerResume());
    }

    if (initialSlug != null && !CaseStudyRouter.has(initialSlug)) {
      UrlSyncService.instance.updateHash('work');
    }
    if (initialSlug != null && CaseStudyRouter.has(initialSlug)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        UrlSyncService.instance.updateHash('work');
        CaseStudyRouter.push(context, initialSlug);
      });
    }
    _controller = PageController(
      initialPage: _pageIndex.value.clamp(0, _pageCount - 1),
    );
    _controller.addListener(_onScroll);

    _mobileScrollController = ScrollController();
    _mobileScrollController.addListener(_onMobileScroll);

    _schedulePrefetch();
    CaseStudyRouter.pendingSectionRequest.addListener(_onCaseStudySectionJump);

    _cancelHashListener = UrlSyncService.instance.listenToHashChanges((hash) {
      final section = HomeRouteParser.sectionFromHash(hash);
      final slug = HomeRouteParser.caseStudySlugFromHash(hash);
      if (!mounted) return;
      UrlSyncService.instance
          .updateTitle(UrlSyncService.instance.titleForHash(hash));
      if (slug != null && CaseStudyRouter.has(slug)) {
        if (!CaseStudyRouter.isOpen(slug)) {
          CaseStudyRouter.closeFromUrl();
          CaseStudyRouter.push(context, slug, fromUrl: true);
        }
        return;
      }
      CaseStudyRouter.closeFromUrl();
      if (slug != null) UrlSyncService.instance.updateHash('work');
      if (section != null) {
        HomeRouteParser.applyAboutTabFromSection(section);
        HomeRouteParser.applySectionSubRoute(hash, section);
        final target = UrlSyncService.instance
            .hashToIndex(section)
            .clamp(0, _activePageCount - 1);
        if (target != _pageIndex.value && mounted) {
          _goTo(target, syncUrl: false);
        }
      }
    });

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
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      final current = _pageIndex.value;
      final loaders = <(int, Future<void> Function())>[
        (1, projects_lib.loadLibrary),
        (2, experience_lib.loadLibrary),
        (3, skills_lib.loadLibrary),
        (4, engineering_lib.loadLibrary),
        (5, contact_lib.loadLibrary),
      ]..sort(
          (a, b) => (a.$1 - current).abs().compareTo((b.$1 - current).abs()));
      for (final entry in loaders) {
        if (!mounted) return;
        try {
          await DeferredPage.prefetch(entry.$2);
        } catch (_) {}
      }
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

  Future<void> _offerResume() async {
    final saved = await HomeResumePersistence.loadLastSection(
      readIsDesktop: () => AppBreakpoints.isDesktop(context),
      isMounted: () => mounted,
    );
    if (!mounted || saved == null || saved <= 0) return;
    if (_consentInset.value > 0 || MediaQuery.sizeOf(context).height < 660) {
      return;
    }
    await Future<void>.delayed(AppMotion.ambient);
    if (!mounted || _pageIndex.value != 0 || CaseStudyRouter.hasOpen) return;
    final labels = TopNav.getLabels(context);
    final l10n = AppLocalizations.of(context)!;
    final target = saved.clamp(1, _activePageCount - 1);
    final prompt = AppToast.showCornerAction(
      context,
      message: l10n.welcomeBack(labels[target]),
      actionLabel: l10n.continueAction,
      onAction: () {
        if (!mounted) return;
        if (AppBreakpoints.isDesktop(context)) {
          _goTo(target);
        } else {
          _scrollToMobileSection(target);
        }
      },
    );
    void dismissOnLeave() {
      if (_pageIndex.value != 0) prompt.close();
    }

    _pageIndex.addListener(dismissOnLeave);
    unawaited(
        prompt.closed.then((_) => _pageIndex.removeListener(dismissOnLeave)));
  }

  void _onCaseStudySectionJump() {
    final section = CaseStudyRouter.pendingSectionRequest.value;
    if (section == null || !mounted) return;
    CaseStudyRouter.pendingSectionRequest.value = null;
    HomeRouteParser.applyAboutTabFromSection(section);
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
      final mobileLayout = !AppBreakpoints.isDesktop(context);
      final currentHash = UrlSyncService.instance.getInitialHash();
      final currentSection = HomeRouteParser.sectionFromHash(currentHash);
      final hasSectionSubRoute = currentHash != null &&
          HomeRouteParser.subSlugFromHash(currentHash) != null &&
          (currentSection == 'engineering' ||
              currentSection == 'stack' ||
              currentSection == 'skills');
      final preserveSubRoute = !CaseStudyRouter.hasOpen &&
          hasSectionSubRoute &&
          UrlSyncService.instance.hashToIndex(currentHash) == page;
      final hash = preserveSubRoute
          ? currentHash
          : UrlSyncService.instance.indexToHash(
              page,
              mobileLayout: mobileLayout,
            );
      if (!CaseStudyRouter.hasOpen) {
        if (pushHistory) {
          UrlSyncService.instance.pushHash(hash);
        } else {
          UrlSyncService.instance.updateHash(hash);
        }
      }
      unawaited(
        HomeResumePersistence.rememberSection(page, mobileLayout: mobileLayout),
      );
      final labels = TopNav.getLabels(context);
      if (page >= 0 && page < labels.length) {
        Analytics.screen(labels[page], className: 'HomeScreen');
        unawaited(SemanticsService.sendAnnouncement(
          View.of(context),
          labels[page],
          Directionality.of(context),
        ));
      }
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
    _idlePrecacheTimer?.cancel();
    CaseStudyRouter.pendingSectionRequest
        .removeListener(_onCaseStudySectionJump);
    _cancelHashListener?.call();
    _controller.removeListener(_onScroll);
    _controller.dispose();
    _mobileScrollController.removeListener(_onMobileScroll);
    _mobileScrollController.dispose();
    _stopConsentListener();
    _consentInset.dispose();
    _showScrollToTop.dispose();
    _focusNode.dispose();
    _pageIndex.dispose();
    _isPageTransitioning.dispose();
    _lastPageTurnCompletedAt.dispose();
    super.dispose();
  }

  void _onMobileScroll() {
    if (!_mobileScrollController.hasClients) return;
    final offset = _mobileScrollController.offset;
    final showTop = offset > 400;
    if (showTop != _showScrollToTop.value) {
      _showScrollToTop.value = showTop;
    }

    if (_mobileJumpInFlight) return;
    if ((offset - _lastMobileScrollSample).abs() < 10) return;
    _lastMobileScrollSample = offset;

    if (_mobileSweepScheduled) return;
    _mobileSweepScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _mobileSweepScheduled = false;
      if (mounted && !_mobileJumpInFlight) {
        final visibleIndex = findVisibleMobileSectionIndex(_sectionKeys);
        if (visibleIndex != null && visibleIndex != _pageIndex.value) {
          _pageIndex.value = visibleIndex;
          _scheduleSettle(visibleIndex);
        }
      }
    });
  }

  void _scrollToMobileSection(int index, {bool syncUrl = true}) {
    final target = index.clamp(0, _mobilePageCount - 1);
    _pageIndex.value = target;
    _focusNode.requestFocus();
    if (syncUrl) {
      _scheduleSettle(target, pushHistory: true);
    } else {
      _settleTimer?.cancel();
      unawaited(HomeResumePersistence.rememberSection(
        target,
        mobileLayout: true,
      ));
    }
    if (target == 0 && _mobileScrollController.hasClients) {
      if (AppMedia.reduceMotion(context)) {
        _mobileScrollController.jumpTo(0);
        return;
      }
      _mobileScrollController.animateTo(
        0,
        duration: AppMotion.sectionScroll,
        curve: AppMotion.standard,
      );
      return;
    }
    _animateSectionIntoView(target);
  }

  void _animateSectionIntoView(int target, {int retry = 0, int? jumpId}) {
    final id = jumpId ?? ++_mobileJumpId;
    if (id != _mobileJumpId) return;
    final keyContext = _sectionKeys[target].currentContext;
    if (keyContext == null) {
      if (retry < 1 && _mobileScrollController.hasClients) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            _animateSectionIntoView(target, retry: retry + 1, jumpId: id);
          }
        });
      }
      return;
    }
    if (!_mobileScrollController.hasClients) return;
    final box = keyContext.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize || !box.attached) return;

    final currentOffset = _mobileScrollController.offset;
    final topInViewport = box.localToGlobal(Offset.zero).dy;
    final barClearance =
        MobileAppBar.kBarHeight + MediaQuery.paddingOf(context).top;
    final targetOffset = (currentOffset + (topInViewport - barClearance)).clamp(
      _mobileScrollController.position.minScrollExtent,
      _mobileScrollController.position.maxScrollExtent,
    );

    if ((targetOffset - currentOffset).abs() < 4) {
      if (id == _mobileJumpId) _mobileJumpInFlight = false;
      return;
    }

    _mobileJumpInFlight = true;
    final Future<void> move = AppMedia.reduceMotion(context)
        ? Future<void>.sync(() => _mobileScrollController.jumpTo(targetOffset))
        : _mobileScrollController.animateTo(
            targetOffset,
            duration: retry == 0 ? AppMotion.sectionScroll : AppMotion.sm,
            curve: AppMotion.standard,
          );
    move.whenComplete(() {
      if (!mounted || id != _mobileJumpId) return;
      if (!StaggeredMount.isIdle) {
        StaggeredMount.idle.then((_) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              _animateSectionIntoView(target, retry: retry, jumpId: id);
            }
          });
        });
        return;
      }
      if (retry < 3) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            _animateSectionIntoView(target, retry: retry + 1, jumpId: id);
          }
        });
      } else {
        _mobileJumpInFlight = false;
      }
    });
  }

  void _goTo(int page, {bool syncUrl = true, bool instant = false}) {
    final target = page.clamp(0, _activePageCount - 1);
    if (target == _pageIndex.value) return;
    if (mounted && !AppBreakpoints.isDesktop(context)) {
      _scrollToMobileSection(target, syncUrl: syncUrl);
      return;
    }

    _pageIndex.value = target;
    _focusNode.requestFocus();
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
    final isDesktop = AppBreakpoints.isDesktop(context);

    return HomeControllerScope(
      controller: _homeController,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        bottomNavigationBar: ValueListenableBuilder<double>(
          valueListenable: _consentInset,
          builder: (context, height, _) => SizedBox(height: height),
        ),
        body: DesktopKeyboardNav(
          focusNode: _focusNode,
          pageCount: isDesktop ? _pageCount : _mobilePageCount,
          onNext: () => _goTo(_pageIndex.value + 1, instant: true),
          onPrev: () => _goTo(_pageIndex.value - 1, instant: true),
          onGoTo: (page) => _goTo(page, instant: true),
          onShowHelp: _showShortcutHelp,
          onShowCommandPalette: _showCommandPalette,
          onTryScrollActivePage: _tryScrollActiveDesktopPage,
          child: PageBackground(
            child: isDesktop
                ? DesktopHomeLayout(
                    controller: _controller,
                    pageIndex: _pageIndex,
                    pageCount: _pageCount,
                    desktopPageKeys: _desktopPageKeys,
                    isPageTransitioning: _isPageTransitioning,
                    lastPageTurnCompletedAt: _lastPageTurnCompletedAt,
                    onNext: _next,
                    onPrev: _prev,
                    buildDesktopPage: _buildDesktopPage,
                    onShowCommandPalette: _showCommandPalette,
                  )
                : MobileHomeLayout(
                    scrollController: _mobileScrollController,
                    sectionKeys: _sectionKeys,
                  ),
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopPage(int index) {
    switch (index) {
      case 0:
        return IntroPage(
          onScrollDown: _next,
          onViewWork: () => _goTo(1),
          onContact: () => _goTo(5),
        );
      case 1:
        return DeferredPage(
          mountPriority: (index - _pageIndex.value).abs(),
          loader: projects_lib.loadLibrary,
          builder: () => projects_lib.ProjectsPage(),
        );
      case 2:
        return DeferredPage(
          mountPriority: (index - _pageIndex.value).abs(),
          loader: experience_lib.loadLibrary,
          builder: () => experience_lib.ExperiencePage(
            controller: _controller,
            pageIndex: 2,
          ),
        );
      case 3:
        return DeferredPage(
          mountPriority: (index - _pageIndex.value).abs(),
          loader: skills_lib.loadLibrary,
          builder: () => skills_lib.SkillsPage(),
        );
      case 4:
        return DeferredPage(
          mountPriority: (index - _pageIndex.value).abs(),
          loader: engineering_lib.loadLibrary,
          builder: () => engineering_lib.EngineeringPage(),
        );
      case 5:
        return DeferredPage(
          mountPriority: (index - _pageIndex.value).abs(),
          loader: contact_lib.loadLibrary,
          builder: () => contact_lib.ContactPage(),
        );
      default:
        return const SizedBox.shrink();
    }
  }
}
