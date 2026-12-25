import 'package:profile/features/shell/presentation/widgets/app_bar/signature_mark.dart';
import 'package:flutter/material.dart';
import 'package:profile/features/about/presentation/about_navigation.dart';
import 'package:flutter/services.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/core/services/cv_service.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/features/shell/presentation/controllers/home_controller.dart';
import 'package:profile/shared/widgets/edge_fade_scroller.dart';

import 'package:profile/features/shell/presentation/widgets/nav/nav_item.dart';

const double kDenseNavBelow = 1200;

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
  final List<GlobalKey> _itemKeys =
      List.generate(7, (i) => GlobalKey(debugLabel: 'top_nav_$i'));
  int? _lastRevealed;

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
    final denseLinks = width < kDenseNavBelow;
    final resumeLabel = l10n.navResume;
    void onResume() {
      HapticFeedback.lightImpact();
      SoundService.instance.playClick();
      CvService.open(context);
    }

    final resumeStyle = OutlinedButton.styleFrom(
      minimumSize: Size(compactResume ? 50 : 56, 44),
      backgroundColor: context.tonalSurface,
      foregroundColor: context.accentText,
      side: BorderSide(color: context.glassBorderStrong),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.control),
      ),
      padding:
          EdgeInsets.symmetric(horizontal: compactResume ? 8 : 16, vertical: 8),
      visualDensity: VisualDensity.standard,
    );

    final navCluster = RepaintBoundary(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: EdgeFadeScroller(
                child: Builder(
                  builder: (context) {
                    final labels = TopNav.getLabels(context);
                    return Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        for (var i = 0; i < labels.length; i++)
                          KeyedSubtree(
                            key: _itemKeys[i],
                            child: NavItem(
                              label: labels[i],
                              active: current == i,
                              dense: denseLinks,
                              onTap: () {
                                if (i == current) return;
                                HapticFeedback.selectionClick();
                                SoundService.instance.playSelection();
                                HomeController.of(context).goTo(i);
                              },
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm + 2),
          MergeSemantics(
            child: Semantics(
              button: true,
              label: l10n.downloadResumePdf,
              child: compactResume
                  ? Tooltip(
                      message: resumeLabel,
                      excludeFromSemantics: true,
                      child: OutlinedButton(
                        onPressed: onResume,
                        style: resumeStyle,
                        child: const Icon(Icons.download_rounded, size: 16),
                      ),
                    )
                  : OutlinedButton.icon(
                      onPressed: onResume,
                      icon: const Icon(Icons.download_rounded, size: 15),
                      label: Text(
                        resumeLabel,
                        semanticsLabel: '',
                        style: const TextStyle(
                          fontSize: AppTypography.body,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: resumeStyle,
                    ),
            ),
          ),
        ],
      ),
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
