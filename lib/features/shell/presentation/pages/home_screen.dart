import 'dart:async';
import 'package:flutter/services.dart' show HardwareKeyboard;
import 'package:flutter/material.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/app_toast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/semantics.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/services/analytics_service_stub.dart'
    if (dart.library.js_interop) 'package:profile/core/services/analytics_service_web.dart'
    show watchConsentInset;
import 'package:profile/core/services/cv_service.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/services/url_sync_service.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_router.dart';
import 'package:profile/features/intro/presentation/pages/intro_page.dart';
import 'package:profile/features/skills/presentation/pages/skills_page.dart'
    deferred as skills_lib;
import 'package:profile/features/projects/presentation/pages/projects_page.dart'
    deferred as projects_lib;
import 'package:profile/features/engineering/presentation/pages/engineering_page.dart'
    deferred as engineering_lib;
import 'package:profile/features/experience/presentation/pages/experience_page.dart'
    deferred as experience_lib;
import 'package:profile/features/contact/presentation/pages/contact_page.dart'
    deferred as contact_lib;
import 'package:profile/features/about/presentation/about_navigation.dart';
import 'package:profile/features/engineering/presentation/engineering_navigation.dart';
import 'package:profile/features/skills/presentation/skills_navigation.dart';

import 'package:profile/features/shell/presentation/controllers/home_controller.dart';
import 'package:profile/features/shell/presentation/widgets/deferred_page.dart';
import 'package:profile/features/shell/presentation/widgets/mobile_home_layout.dart';
import 'package:profile/features/shell/presentation/widgets/shortcut_help_dialog.dart';
import 'package:profile/features/shell/presentation/widgets/command_palette_dialog.dart';
import 'package:profile/features/shell/presentation/widgets/portfolio_nav.dart';
import 'package:profile/features/shell/presentation/widgets/page_background.dart';
import 'package:profile/features/shell/presentation/widgets/mobile_app_bar.dart';
import 'package:profile/features/shell/presentation/widgets/desktop_keyboard_nav.dart';
import 'package:profile/features/shell/presentation/widgets/desktop_home_layout.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const int _pageCount = 6;
  static const int _mobilePageCount = 7;

  // Hashes look like `home`, `work`, or `work/nathealth`.
  // Return the section slug (`home`, `work`, ...) or null when malformed.
  static String? _sectionFromHash(String? hash) {
    if (hash == null) return null;
    final clean = hash.replaceAll('#', '');
    if (clean.isEmpty) return null;
    return clean.split('/').first;
  }

  // Case-study slug when the hash is `work/<slug>`; otherwise null.
  static String? _slugFromHash(String? hash) {
    if (hash == null) return null;
    final parts = hash.replaceAll('#', '').split('/');
    if (parts.length < 2 || parts.first != 'work') return null;
    final slug = parts[1];
    return slug.isEmpty ? null : slug;
  }

  // Sub-slug for non-case-study sections (`#stack/mobile`, `#engineering/nfc-apdu`).
  static String? _subSlugFromHash(String? hash) {
    if (hash == null) return null;
    final parts = hash.replaceAll('#', '').split('/');
    if (parts.length < 2) return null;
    final sub = parts[1].trim();
    return sub.isEmpty ? null : sub;
  }

  static void _applySectionSubRoute(String? hash, String? section) {
    final sub = _subSlugFromHash(hash);
    if (sub == null || section == null) return;
    final lower = section.toLowerCase();
    if (lower == 'stack' || lower == 'skills') {
      final category = SkillsDeepLink.categoryForSlug(sub);
      if (category != null) skillsCategoryRequest.value = category;
    } else if (lower == 'engineering') {
      final topicIndex = EngineeringDeepLink.indexForSlug(sub);
      if (topicIndex != null) engineeringTopicRequest.value = topicIndex;
    }
  }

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
  // ValueNotifiers (not plain fields) so DesktopScrollInterceptor reads the
  // live value from its event handler — HomeScreen itself never calls
  // setState, so a plain field would freeze at whatever it was when
  // DesktopScrollInterceptor was last constructed.
  final ValueNotifier<bool> _isPageTransitioning = ValueNotifier<bool>(false);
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
    final initialHash = UrlSyncService.instance.getInitialHash();
    final initialSection = _sectionFromHash(initialHash);
    final initialSlug = _slugFromHash(initialHash);

    if (initialSection != null) {
      _pageIndex.value = UrlSyncService.instance
          .hashToIndex(initialSection)
          .clamp(0, _mobilePageCount - 1);
      if (initialSection == 'perspectives' || initialSection == 'about') {
        aboutTabRequest.value = AboutTabs.profile;
      } else if (initialSection == 'contact') {
        aboutTabRequest.value = AboutTabs.contact;
      }
      _applySectionSubRoute(initialHash, initialSection);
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
    // Landing on the cover with no deep link: a returning visitor gets a
    // one-tap way back to where they left off.
    if (initialSection == null || initialSection == 'home') {
      unawaited(_offerResume());
    }

    // Deep-link into a case study when the URL had `#work/<slug>`.
    // Deferred until after first frame so the outer section paints
    // behind the pushed page.
    // An unknown `#work/<slug>` (typo, retired study) shows Work; rewrite
    // the URL to match so the address bar doesn't claim a missing page.
    if (initialSlug != null && !CaseStudyRouter.has(initialSlug)) {
      UrlSyncService.instance.updateHash('work');
    }
    if (initialSlug != null && CaseStudyRouter.has(initialSlug)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        // Put `#work` underneath so Back closes the study onto Projects
        // instead of leaving the site.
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
      final section = _sectionFromHash(hash);
      final slug = _slugFromHash(hash);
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
      // Back (or a manual edit) moved off `#work/<slug>`.
      CaseStudyRouter.closeFromUrl();
      if (slug != null) UrlSyncService.instance.updateHash('work');
      if (section != null) {
        if (section == 'perspectives' || section == 'about') {
          aboutTabRequest.value = AboutTabs.profile;
        } else if (section == 'contact') {
          aboutTabRequest.value = AboutTabs.contact;
        }
        _applySectionSubRoute(hash, section);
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

  // Warm up deferred page bundles after first frame, in order of
  // distance from the current page. `loadLibrary` is idempotent, so
  // re-mount by `DeferredPage` costs nothing once the future resolves.
  // Skipped in test environments — the prefetch chain returns Futures
  // that don't complete synchronously and would strand the test binding.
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
              // The two layouts number and name sections differently;
              // publish the URL for the page this layout now shows.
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
              // Re-publish the URL: desktop's combined About & Contact page
              // can land on mobile About while the URL still says contact.
              _scrollToMobileSection(_pageIndex.value);
            }
          });
        }
      }
    }

    if (_imagesPrecached) return;
    _imagesPrecached = true;
    // Precache only the cover portrait on frame 1 so offscreen 1376x768
    // project renders don't compete with initial boot and LCP; warm project
    // artwork lazily once the cover has settled.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      precacheImage(const AssetImage('assets/my_image.webp'), context);
      _idlePrecacheTimer?.cancel();
      _idlePrecacheTimer = Timer(AppMotion.idleMount, () {
        if (!mounted) return;
        final isAr = Localizations.localeOf(context).languageCode == 'ar';
        for (final path in [
          'assets/images/projects/nathealth.webp',
          'assets/images/projects/natring.webp',
          'assets/images/projects/eskadenia.webp',
          'assets/images/projects/solutions.webp',
          'assets/images/projects/fais.webp',
          if (isAr)
            'assets/images/projects/mizan_ar.webp'
          else
            'assets/images/projects/mizan_en.webp',
        ]) {
          precacheImage(AssetImage(path), context);
        }
      });
    });
  }

  static const String _lastSectionKey = 'lastSection';
  static const String _lastSectionHashKey = 'lastSectionHash';

  Future<void> _rememberSection(int page) async {
    try {
      final mobileLayout = !AppBreakpoints.isDesktop(context);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        _lastSectionHashKey,
        UrlSyncService.instance.indexToHash(page, mobileLayout: mobileLayout),
      );
      await prefs.remove(_lastSectionKey);
    } catch (_) {}
  }

  Future<void> _offerResume() async {
    int? saved;
    try {
      final prefs = await SharedPreferences.getInstance();
      if (!mounted) return;
      final savedHash = prefs.getString(_lastSectionHashKey);
      if (savedHash != null) {
        saved = UrlSyncService.instance.hashToIndex(savedHash);
      } else {
        saved = prefs.getInt(_lastSectionKey);
      }
      if (saved != null && savedHash == null) {
        final isMobile = !AppBreakpoints.isDesktop(context);
        saved = switch (saved) {
          2 => 4,
          3 => 2,
          4 => 3,
          5 => isMobile ? 6 : 5,
          _ => saved,
        };
        await prefs.setString(
          _lastSectionHashKey,
          UrlSyncService.instance.indexToHash(saved, mobileLayout: isMobile),
        );
        await prefs.remove(_lastSectionKey);
      }
    } catch (_) {
      return;
    }
    if (!mounted || saved == null || saved <= 0) return;
    // Avoid stacking a second prompt above the privacy controls.
    if (_consentInset.value > 0 || MediaQuery.sizeOf(context).height < 660) {
      return;
    }
    // Let the cover paint first; the offer shouldn't be the first thing.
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
    if (section == 'perspectives' || section == 'about') {
      aboutTabRequest.value = AboutTabs.profile;
    } else if (section == 'contact') {
      aboutTabRequest.value = AboutTabs.contact;
    }
    final target = UrlSyncService.instance
        .hashToIndex(section)
        .clamp(0, _activePageCount - 1);
    _goTo(target, syncUrl: false);
  }

  /// Scrolls the active desktop page's inner vertical scrollable before
  /// allowing keyboard arrows/PageDown/Space to turn the page.
  bool _tryScrollActiveDesktopPage(bool forward, double pageFraction) {
    if (!mounted || !AppBreakpoints.isDesktop(context)) return false;
    final page = _pageIndex.value;
    if (page < 0 || page >= _desktopPageKeys.length) return false;
    final rootCtx = _desktopPageKeys[page].currentContext;
    if (rootCtx == null || !rootCtx.mounted) return false;

    ScrollableState? candidate;
    void search(Element element) {
      if (element is StatefulElement && element.state is ScrollableState) {
        final state = element.state as ScrollableState;
        final vertical = state.axisDirection == AxisDirection.down ||
            state.axisDirection == AxisDirection.up;
        final pos = state.position;
        if (vertical && pos.hasContentDimensions && pos.maxScrollExtent > 2) {
          final canMove = forward
              ? pos.pixels < pos.maxScrollExtent - 2
              : pos.pixels > pos.minScrollExtent + 2;
          if (canMove) {
            candidate = state;
            return;
          }
        }
      }
      element.visitChildElements(search);
    }

    (rootCtx as Element).visitChildElements(search);
    final scrollable = candidate;
    if (scrollable == null) return false;

    final pos = scrollable.position;
    final step =
        pageFraction <= 0 ? 140.0 : pos.viewportDimension * pageFraction;
    final target = (pos.pixels + (forward ? step : -step))
        .clamp(pos.minScrollExtent, pos.maxScrollExtent);
    if ((target - pos.pixels).abs() < 1) return false;
    if (AppMedia.reduceMotion(context)) {
      pos.jumpTo(target);
    } else {
      pos.animateTo(
        target,
        duration: AppMotion.xs,
        curve: AppMotion.easeOutSnappy,
      );
    }
    return true;
  }

  void _scheduleSettle(int page, {bool pushHistory = false}) {
    _settleTimer?.cancel();
    _settleTimer = Timer(AppMotion.sm, () {
      if (!mounted) return;
      final hash = UrlSyncService.instance.indexToHash(
        page,
        mobileLayout: !AppBreakpoints.isDesktop(context),
      );
      // A case study owns the URL while open; replacing it would clobber
      // the `#work/<slug>` entry Back relies on.
      if (!CaseStudyRouter.hasOpen) {
        if (pushHistory) {
          UrlSyncService.instance.pushHash(hash);
        } else {
          UrlSyncService.instance.updateHash(hash);
        }
      }
      unawaited(_rememberSection(page));
      final labels = TopNav.getLabels(context);
      if (page >= 0 && page < labels.length) {
        Analytics.screen(labels[page], className: 'HomeScreen');
        // This is a single-page scrollytelling app — section changes are a
        // PageView/scroll position, not a route push, so screen readers get
        // no automatic cue that content changed. Announce it explicitly.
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
    // Programmatic turns (`_goTo`) already published the target index,
    // accent, and settle. Tracking the rounded page mid-flight would flash
    // intermediate sections in the nav and replay the page-turn sound.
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

  double _lastMobileScrollSample = -1e9;

  /// Bumped per menu/hash jump; non-zero while one is animating so the
  /// scroll sweep doesn't publish the sections it flies past.
  int _mobileJumpId = 0;
  bool _mobileJumpInFlight = false;
  bool _mobileSweepScheduled = false;

  void _onMobileScroll() {
    if (!_mobileScrollController.hasClients) return;
    final offset = _mobileScrollController.offset;
    final showTop = offset > 400;
    if (showTop != _showScrollToTop.value) {
      _showScrollToTop.value = showTop;
    }

    // Section-sweep is O(N) findRenderObject + localToGlobal per call.
    // Skip until the user has scrolled at least ~10px since the last
    // sample so we're not doing that work on every wheel tick.
    if (_mobileJumpInFlight) return;
    if ((offset - _lastMobileScrollSample).abs() < 10) return;
    _lastMobileScrollSample = offset;

    // The scroll notification fires before this frame lays out the new
    // offset, so section boxes still report last frame's positions. Read
    // them after layout instead, once per frame however many events land.
    if (_mobileSweepScheduled) return;
    _mobileSweepScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _mobileSweepScheduled = false;
      if (mounted && !_mobileJumpInFlight) _sweepMobileSections();
    });
  }

  /// Publishes the section under the focal line, from laid-out geometry.
  void _sweepMobileSections() {
    const focalPoint = 180.0;
    int? visibleIndex;
    for (int i = 0; i < _sectionKeys.length; i++) {
      final ctx = _sectionKeys[i].currentContext;
      if (ctx != null && ctx.mounted) {
        final renderBox = ctx.findRenderObject() as RenderBox?;
        if (renderBox != null && renderBox.hasSize && renderBox.attached) {
          final pos = renderBox.localToGlobal(Offset.zero);
          final top = pos.dy;
          final bottom = top + renderBox.size.height;
          if (top <= focalPoint && bottom > focalPoint) {
            visibleIndex = i;
            break;
          }
        }
      }
    }
    if (visibleIndex != null && visibleIndex != _pageIndex.value) {
      _pageIndex.value = visibleIndex;
      _scheduleSettle(visibleIndex);
    }
  }

  void _scrollToMobileSection(int index, {bool syncUrl = true}) {
    final target = index.clamp(0, _mobilePageCount - 1);
    _pageIndex.value = target;
    // Hand keys back to section navigation; a page with its own shortcuts
    // reclaims focus once it becomes active (see ActivePageFocusMixin).
    _focusNode.requestFocus();
    if (syncUrl) {
      _scheduleSettle(target, pushHistory: true);
    } else {
      // Deep-link / Back jumps skip settle: the URL already names this
      // section. Drop any settle an earlier jump left queued, or it would
      // publish that section over the URL that brought us here.
      _settleTimer?.cancel();
      unawaited(_rememberSection(target));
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

  /// Scrolls the target section top to sit *below* the sticky MobileAppBar
  /// (~60px) — plain `ensureVisible` would tuck the section title under it.
  void _animateSectionIntoView(int target, {int retry = 0, int? jumpId}) {
    final id = jumpId ?? ++_mobileJumpId;
    if (id != _mobileJumpId) return; // superseded by a newer jump
    final keyContext = _sectionKeys[target].currentContext;
    // Section may be wrapped in a DeferredMount and not yet materialized
    // — bumping _pageIndex fires the mount, but the key attaches next
    // frame. Retry once via a post-frame callback so tap-from-menu jumps
    // to a section the user hasn't scrolled near still work.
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
    // Section top in viewport coordinates.
    final topInViewport = box.localToGlobal(Offset.zero).dy;
    // Bar clearance = app bar (60) + top safe-area inset.
    final barClearance =
        MobileAppBar.kBarHeight + MediaQuery.paddingOf(context).top;
    final delta = topInViewport - barClearance;
    final targetOffset = (currentOffset + delta).clamp(
      _mobileScrollController.position.minScrollExtent,
      _mobileScrollController.position.maxScrollExtent,
    );

    // Close enough — done. (Also ends the correction loop below.)
    if ((targetOffset - currentOffset).abs() < 4) {
      if (id == _mobileJumpId) _mobileJumpInFlight = false;
      return;
    }

    _mobileJumpInFlight = true;
    // Reduced motion: jump instead of a scroll across several screens.
    final Future<void> move = AppMedia.reduceMotion(context)
        ? Future<void>.sync(() => _mobileScrollController.jumpTo(targetOffset))
        : _mobileScrollController.animateTo(
            targetOffset,
            // Correction passes are short nudges, not a second full flight.
            duration: retry == 0 ? AppMotion.sectionScroll : AppMotion.sm,
            curve: AppMotion.standard,
          );
    move.whenComplete(() {
      if (!mounted || id != _mobileJumpId) return;
      // Sections still mounting (one per frame after launch, see
      // StaggeredMount) can grow what sits above the target: wait for them,
      // then re-measure. Doesn't spend a correction pass.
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
      // Sections passed on the way can mount mid-flight and change height,
      // leaving the target short of the app bar. Re-measure and nudge (up
      // to twice) instead of landing on the previous section.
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
    // Hand keys back to section navigation; a page with its own shortcuts
    // reclaims focus once it becomes active (see ActivePageFocusMixin).
    _focusNode.requestFocus();
    // Settle regardless of [syncUrl]: push history on explicit section jumps
    // so browser Back steps cleanly through visited sections; replace on
    // URL-driven jumps so Back/Forward never loops.
    _scheduleSettle(target, pushHistory: syncUrl);

    if (_controller.hasClients && _controller.positions.length == 1) {
      final wasTransitioning = _isPageTransitioning.value;
      // Raise the flag before any jump so `_onScroll` ignores it.
      _isPageTransitioning.value = true;
      final current = _controller.page?.round() ?? target;
      if (!wasTransitioning && (target - current).abs() > 1) {
        // Pre-jump to the step right before target so only 1 slide is rendered,
        // skipping unneeded mounting and layout of all intermediate pages.
        // Skipped when retargeting mid-flight — a hard cut there reads as a
        // glitch; animating on from the current fractional page is smoother.
        final preStep = target > current ? target - 1 : target + 1;
        _controller.jumpToPage(preStep);
      }
      SoundService.instance.playPageTurn();
      final turnId = ++_turnId;
      void settle() {
        // An interrupted turn completes its future early — only the latest
        // turn may clear the flag, or the wheel lock drops mid-animation.
        if (!mounted || turnId != _turnId) return;
        _isPageTransitioning.value = false;
        _lastPageTurnCompletedAt.value = DateTime.now();
      }

      // Reduced motion or keyboard-initiated shortcuts: cut straight to the
      // page so repeated keyboard navigation never feels sluggish.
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

  // Wheel scroll — accumulate delta so a smooth trackpad flick advances
  // exactly one page per _kWheelThreshold pixels of intent, but only when
  // inner scrollable viewports (e.g. project dossier, contact page) are at their edges.
  final ValueNotifier<DateTime> _lastPageTurnCompletedAt =
      ValueNotifier<DateTime>(DateTime.fromMillisecondsSinceEpoch(0));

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
