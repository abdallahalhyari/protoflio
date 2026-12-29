import 'package:flutter/widgets.dart';
import 'package:profile/core/services/url_sync_service.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Persists and restores the visitor's last visited portfolio section.
abstract final class HomeResumePersistence {
  static const String _lastSectionKey = 'lastSection';
  static const String _lastSectionHashKey = 'lastSectionHash';

  static Future<void> rememberSection(
    int page, {
    required bool mobileLayout,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        _lastSectionHashKey,
        UrlSyncService.instance.indexToHash(page, mobileLayout: mobileLayout),
      );
      await prefs.remove(_lastSectionKey);
    } catch (_) {}
  }

  static Future<int?> loadLastSection({
    required bool Function() readIsDesktop,
    required bool Function() isMounted,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (!isMounted()) return null;
      final savedHash = prefs.getString(_lastSectionHashKey);
      if (savedHash != null) {
        return UrlSyncService.instance.hashToIndex(savedHash);
      }
      var saved = prefs.getInt(_lastSectionKey);
      if (saved == null) return null;
      final isMobile = !readIsDesktop();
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
      return saved;
    } catch (_) {
      return null;
    }
  }
}

/// Scrolls the active desktop page's inner vertical scrollable before turning
/// pages via keyboard navigation.
bool tryScrollActiveDesktopPage(
  BuildContext context,
  GlobalKey pageKey, {
  required bool forward,
  required double pageFraction,
}) {
  final rootCtx = pageKey.currentContext;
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
  final step = pageFraction <= 0 ? 140.0 : pos.viewportDimension * pageFraction;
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

/// Finds the mobile section index crossing [focalPoint] in viewport space.
int? findVisibleMobileSectionIndex(
  List<GlobalKey> sectionKeys, {
  double focalPoint = 180.0,
}) {
  for (int i = 0; i < sectionKeys.length; i++) {
    final ctx = sectionKeys[i].currentContext;
    if (ctx != null && ctx.mounted) {
      final renderBox = ctx.findRenderObject() as RenderBox?;
      if (renderBox != null && renderBox.hasSize && renderBox.attached) {
        final pos = renderBox.localToGlobal(Offset.zero);
        final top = pos.dy;
        final bottom = top + renderBox.size.height;
        if (top <= focalPoint && bottom > focalPoint) {
          return i;
        }
      }
    }
  }
  return null;
}

/// Warms up off-screen project artwork after initial cover settle.
void precacheDeferredProjectArtwork(BuildContext context) {
  final isAr = Localizations.localeOf(context).languageCode == 'ar';
  for (final path in [
    'assets/images/projects/nathealth.webp',
    'assets/images/projects/natring.webp',
    'assets/images/projects/eskadenia.webp',
    'assets/images/projects/solutions.webp',
    'assets/images/projects/fais.webp',
    'assets/images/projects/raqibjo.webp',
    if (isAr)
      'assets/images/projects/mizan_ar.webp'
    else
      'assets/images/projects/mizan_en.webp',
  ]) {
    precacheImage(AssetImage(path), context);
  }
}
