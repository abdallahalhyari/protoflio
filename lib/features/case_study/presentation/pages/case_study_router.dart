import 'package:flutter/material.dart';

import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/services/url_sync_service.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/pages/case_study_eskadenia.dart'
    deferred as eskadenia_lib;
import 'package:profile/features/case_study/presentation/pages/case_study_fais.dart'
    deferred as fais_lib;
import 'package:profile/features/case_study/presentation/pages/case_study_nathealth.dart'
    deferred as nathealth_lib;
import 'package:profile/features/case_study/presentation/pages/case_study_raqibjo.dart'
    deferred as raqibjo_lib;
import 'package:profile/features/case_study/presentation/pages/case_study_solutions.dart'
    deferred as solutions_lib;

class _DeferredStudyEntry {
  const _DeferredStudyEntry({
    required this.loader,
    required this.builder,
  });

  final Future<void> Function() loader;
  final WidgetBuilder builder;
}

/// URL slug ↔ case-study page mapping. Slugs live under `#work/<slug>`
/// so recruiters can deep-link to a specific case study, and the
/// browser back button pops the page + restores the hash.
class CaseStudyRouter {
  CaseStudyRouter._();

  static const Map<String, String> slugToCompany = {
    'nathealth': 'NatHealth',
    'eskadenia': 'ESKADENIA Software',
    'solutions': 'Solutions Now IT',
    'fais': 'Future Advanced Internet Solutions',
    'raqibjo': 'RaqibJo',
  };

  static final Set<String> _loadedSlugs = {};

  static final Map<String, _DeferredStudyEntry> _studies = {
    'nathealth': _DeferredStudyEntry(
      loader: nathealth_lib.loadLibrary,
      builder: (_) => nathealth_lib.NatHealthCaseStudy(),
    ),
    'eskadenia': _DeferredStudyEntry(
      loader: eskadenia_lib.loadLibrary,
      builder: (_) => eskadenia_lib.EskadeniaCaseStudy(),
    ),
    'solutions': _DeferredStudyEntry(
      loader: solutions_lib.loadLibrary,
      builder: (_) => solutions_lib.SolutionsCaseStudy(),
    ),
    'fais': _DeferredStudyEntry(
      loader: fais_lib.loadLibrary,
      builder: (_) => fais_lib.FaisCaseStudy(),
    ),
    'raqibjo': _DeferredStudyEntry(
      loader: raqibjo_lib.loadLibrary,
      builder: (_) => raqibjo_lib.RaqibJoCaseStudy(),
    ),
  };

  /// Pre-resolves deferred case-study chunks once before widget tests run.
  @visibleForTesting
  static Future<void> warmDeferredStudies() async {
    await Future.wait([
      for (final entry in _studies.entries)
        entry.value.loader().then((_) => _loadedSlugs.add(entry.key)),
    ]);
  }

  /// Slug for a project. Falls back to null when the company has no
  /// dedicated case study yet — caller keeps its existing modal path.
  static String? slugForCompany(String company) {
    for (final entry in slugToCompany.entries) {
      if (entry.value == company) return entry.key;
    }
    return null;
  }

  /// True when a slug has a dedicated case-study page registered.
  static bool has(String slug) => _studies.containsKey(slug);

  static String? _openSlug;
  static Route<void>? _openRoute;

  /// Reactive flag mirroring [hasOpen] so background shells can exclude focus
  /// while a case study route is presented on top.
  static final ValueNotifier<bool> hasOpenNotifier = ValueNotifier<bool>(false);

  static void _setOpenSlug(String? slug) {
    _openSlug = slug;
    hasOpenNotifier.value = slug != null;
  }

  /// Pending top-level section navigation requested while closing a case study
  /// (e.g. "Discuss a similar project" -> `'contact'`). Consumed by HomeScreen
  /// because `history.replaceState` does not fire `hashchange`.
  static final ValueNotifier<String?> pendingSectionRequest =
      ValueNotifier<String?>(null);

  /// True while any case study is on screen.
  static bool get hasOpen => _openSlug != null;

  /// True while the case study for [slug] is on screen.
  static bool isOpen(String slug) => _openSlug == slug;

  /// Close the active case study and navigate the underlying portfolio shell
  /// to [sectionSlug] (e.g. `'contact'`). Replaces the `#work/<slug>` history
  /// entry with `#[sectionSlug]` so browser Back returns cleanly to `#work`.
  static void popToSection(BuildContext context, String sectionSlug) {
    UrlSyncService.instance.updateHash(sectionSlug);
    pendingSectionRequest.value = sectionSlug;
    Navigator.of(context).maybePop();
  }

  static Future<WidgetBuilder?> _resolveBuilder(
    String slug, {
    required bool showNatRing,
  }) async {
    final entry = _studies[slug];
    if (entry == null) return null;
    if (!_loadedSlugs.contains(slug)) {
      await entry.loader();
      _loadedSlugs.add(slug);
    }
    if (slug == 'nathealth' && showNatRing) {
      return (_) => nathealth_lib.NatHealthCaseStudy(showNatRing: true);
    }
    return entry.builder;
  }

  /// Push the case-study page for [slug] onto the root navigator.
  ///
  /// Gets its own browser-history entry (`#work/<slug>`), so Back closes it.
  /// Pass [fromUrl] when the browser already moved to that hash (link click,
  /// URL edit, Forward) — the entry exists and must not be pushed again.
  static Future<void> push(
    BuildContext context,
    String slug, {
    bool fromUrl = false,
    bool showNatRing = false,
  }) async {
    if (!_studies.containsKey(slug) || _openSlug != null) return;
    final navigator = Navigator.of(context, rootNavigator: true);
    final WidgetBuilder? builder = _loadedSlugs.contains(slug)
        ? (slug == 'nathealth' && showNatRing
            ? (_) => nathealth_lib.NatHealthCaseStudy(showNatRing: true)
            : _studies[slug]!.builder)
        : await _resolveBuilder(slug, showNatRing: showNatRing);
    if (builder == null || _openSlug != null || !navigator.mounted) return;
    if (!fromUrl) UrlSyncService.instance.pushHash('work/$slug');
    await _present(navigator, slug, builder);
  }

  /// Swap the open case study for [slug] (related-study links) in place,
  /// reusing the current history entry instead of popping and pushing —
  /// history.back() is async and would race a following pushState.
  static Future<void> replace(
    BuildContext context,
    String slug, {
    bool showNatRing = false,
  }) async {
    if (!_studies.containsKey(slug)) return;
    final navigator = Navigator.of(context, rootNavigator: true);
    final current = _openRoute;
    if (current == null || !current.isCurrent) return;
    final WidgetBuilder? builder = _loadedSlugs.contains(slug)
        ? (slug == 'nathealth' && showNatRing
            ? (_) => nathealth_lib.NatHealthCaseStudy(showNatRing: true)
            : _studies[slug]!.builder)
        : await _resolveBuilder(slug, showNatRing: showNatRing);
    if (builder == null || !current.isCurrent || !navigator.mounted) return;
    UrlSyncService.instance.updateHash('work/$slug');
    await _present(navigator, slug, builder, replacing: current);
  }

  /// Close the open case study because the URL left `#work/<slug>`
  /// (browser Back, or the user navigated to another hash).
  static void closeFromUrl() {
    final route = _openRoute;
    if (route == null || !route.isActive) return;
    _setOpenSlug(null);
    final navigator = route.navigator!;
    if (route.isCurrent) {
      navigator.pop();
    } else {
      navigator.removeRoute(route);
    }
  }

  static Future<void> _present(
    NavigatorState navigator,
    String slug,
    WidgetBuilder builder, {
    Route<void>? replacing,
  }) async {
    _setOpenSlug(slug);
    Analytics.event('case_study_open', params: {'study': slug});
    final route = PageRouteBuilder<void>(
      transitionDuration: AppMotion.sm,
      reverseTransitionDuration: AppMotion.snap,
      // Follows the active locale direction; LTR node diagrams isolate
      // themselves via `EnglishContent` in `case_study_prose.dart`.
      pageBuilder: (ctx, __, ___) => BlockSemantics(
        child: Builder(builder: builder),
      ),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        // Reduced motion: fade the study in rather than sliding or scaling.
        if (AppMedia.reduceMotion(context)) {
          return FadeTransition(opacity: animation, child: child);
        }
        final curved = CurvedAnimation(
          parent: animation,
          curve: AppMotion.easeOutSnappy,
          reverseCurve: AppMotion.emphasizedDecel,
        );
        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.06),
              end: Offset.zero,
            ).animate(curved),
            child: ScaleTransition(
              scale: Tween<double>(begin: 0.98, end: 1.0).animate(curved),
              child: child,
            ),
          ),
        );
      },
    );
    _openRoute = route;
    await (replacing == null
        ? navigator.push(route)
        : navigator.pushReplacement(route));

    // Replaced by a related study — the new route owns the state now.
    if (_openRoute != route) return;
    _openRoute = null;
    _setOpenSlug(null);
    // Closed from the UI (back arrow, Esc): drop the `#work/<slug>` entry
    // this page pushed. Closed by the URL: the browser already moved.
    if (UrlSyncService.instance.getInitialHash() == 'work/$slug') {
      UrlSyncService.instance.back();
    }
  }
}
