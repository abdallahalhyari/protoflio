import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart' show SemanticsRole;
import 'package:flutter/services.dart';
import 'package:profile/core/services/cv_service.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/about/presentation/about_navigation.dart';
import 'package:profile/features/shell/presentation/controllers/home_controller.dart';
import 'package:profile/features/shell/presentation/widgets/app_bar/signature_mark.dart';
import 'package:profile/features/shell/presentation/widgets/nav/nav_item.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/edge_fade_scroller.dart';

part 'top_nav_links_row.dart';

const double _kDenseNavBelow = 1200;

class TopNav extends StatefulWidget {
  static List<String> getLabels(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final labels = [
      l.navHome,
      l.navWork,
      l.navExperience,
      l.navStack,
      l.navEngineering,
    ];
    if (AppBreakpoints.isDesktop(context)) {
      return [...labels, aboutAndContactLabel(l)];
    }
    return [...labels, l.navSectionAbout, l.navSectionContact];
  }

  const TopNav({super.key});

  @override
  State<TopNav> createState() => _TopNavState();
}

class _TopNavState extends State<TopNav> {
  final GlobalKey _rowKey = GlobalKey(debugLabel: 'top_nav_row');
  final List<GlobalKey> _itemKeys =
      List.generate(7, (i) => GlobalKey(debugLabel: 'top_nav_$i'));
  int? _lastRevealed;
  String? _lastMeasureSignature;
  Rect? _activeRect;

  void _ensureActiveVisible(int current) {
    if (_lastRevealed == current) return;
    _lastRevealed = current;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || current < 0 || current >= _itemKeys.length) return;
      final ctx = _itemKeys[current].currentContext;
      if (ctx == null || !ctx.mounted) return;
      final reduce = AppMedia.reduceMotion(context);
      Scrollable.ensureVisible(
        ctx,
        alignment: 0.5,
        duration: reduce ? Duration.zero : AppMotion.snap,
        curve: AppMotion.easeOutSnappy,
      );
    });
  }

  void _scheduleIndicatorMeasure(int current, String signature) {
    if (_lastMeasureSignature == signature) return;
    _lastMeasureSignature = signature;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || current < 0 || current >= _itemKeys.length) return;
      final rowBox = _rowKey.currentContext?.findRenderObject() as RenderBox?;
      final itemBox =
          _itemKeys[current].currentContext?.findRenderObject() as RenderBox?;
      if (rowBox == null ||
          itemBox == null ||
          !rowBox.hasSize ||
          !itemBox.hasSize) {
        return;
      }
      final origin = itemBox.localToGlobal(Offset.zero, ancestor: rowBox);
      final next = Rect.fromLTWH(
        origin.dx,
        origin.dy,
        itemBox.size.width,
        itemBox.size.height,
      );
      if (next != _activeRect) {
        setState(() => _activeRect = next);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: HomeController.of(context).pageIndex,
      builder: (context, current, _) {
        _ensureActiveVisible(current);
        return _build(context, current);
      },
    );
  }

  Widget _build(BuildContext context, int current) {
    final l10n = AppLocalizations.of(context)!;
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = AppBreakpoints.isDesktop(context);
    final compactResume = width < AppBreakpoints.desktop;
    final denseLinks = width < _kDenseNavBelow;

    final navCluster = _TopNavCluster(
      rowKey: _rowKey,
      itemKeys: _itemKeys,
      current: current,
      denseLinks: denseLinks,
      compactResume: compactResume,
      width: width,
      activeRect: _activeRect,
      onScheduleMeasure: _scheduleIndicatorMeasure,
    );

    final brandMark = IconButton(
      tooltip: l10n.brandBackToTop,
      icon: const SignatureMark(),
      onPressed: () => HomeController.of(context).goTo(0),
    );

    // On wide desktops (>= 1280px), give the nav cluster symmetric horizontal
    // insets (232px each side) so it sits on the true geometric center of the
    // viewport while sharing the exact 52px vertical centerline with
    // DesktopToolbar (top: 12, end: 24).
    final symmetricCenter = isDesktop && width >= AppBreakpoints.desktopWide;

    return Semantics(
      container: true,
      explicitChildNodes: true,
      role: SemanticsRole.navigation,
      label: l10n.sectionNavigationLabel,
      child: Padding(
        padding: const EdgeInsets.only(top: 12),
        child: SizedBox(
          height: 52,
          child: symmetricCenter
              ? Stack(
                  alignment: Alignment.center,
                  children: [
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: Padding(
                        padding: const EdgeInsetsDirectional.only(start: 24),
                        child: brandMark,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 232),
                      child: Center(child: navCluster),
                    ),
                  ],
                )
              : Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(
                      isDesktop ? 24 : 16, 0, isDesktop ? 232 : 16, 0),
                  child: Row(
                    children: [
                      if (isDesktop) ...[
                        brandMark,
                        SizedBox(width: denseLinks ? 10 : 18),
                      ],
                      Expanded(child: Center(child: navCluster)),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}
