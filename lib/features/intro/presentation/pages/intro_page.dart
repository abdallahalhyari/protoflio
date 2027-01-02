import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:profile/core/services/boot_handoff.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/intro/presentation/widgets/intro_cta_row.dart';
import 'package:profile/shared/widgets/scrollable_screen_shell.dart';
import 'package:profile/shared/widgets/screen_shell.dart' show kSectionMaxWidth;

import 'package:profile/features/intro/presentation/widgets/hero/hero_statement.dart';
import 'package:profile/features/intro/presentation/widgets/hero/profile_panel.dart';
import 'package:profile/features/intro/presentation/widgets/hero_motion.dart';

/// Cover: what a recruiter screens for, in one view.
///   statement   name, one sentence about the work, availability, actions
///   profile     portrait, experience and location
/// The web boot screen already introduces the name and portrait.
class IntroPage extends StatefulWidget {
  final VoidCallback onScrollDown;
  final VoidCallback? onViewWork;
  final VoidCallback? onContact;
  final bool isContinuousMobile;

  const IntroPage({
    super.key,
    required this.onScrollDown,
    this.onViewWork,
    this.onContact,
    this.isContinuousMobile = false,
  });

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage>
    with AutomaticKeepAliveClientMixin, SingleTickerProviderStateMixin {
  /// The cover's one scripted entrance. Plays once; revisits stay still.
  late final AnimationController _reveal = AnimationController(
    vsync: this,
    duration: AppMotion.coverEntrance,
  );

  /// The statement, portrait and actions were already on screen (the web boot
  /// screen's still of this cover): show them as they are.
  late final Animation<double> _coverReveal =
      bootScreenShowsCover() ? kAlwaysCompleteAnimation : _reveal;

  @override
  bool get wantKeepAlive => true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (AppMedia.reduceMotion(context) || bootScreenShowsCover()) {
      _reveal.value = 1;
    } else if (_reveal.isDismissed) {
      _reveal.forward();
    }
  }

  @override
  void dispose() {
    _reveal.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final size = MediaQuery.sizeOf(context);
    final isWide = AppBreakpoints.isDesktop(context);

    // Balance the space above and below the statement on tall phones.
    final inset = !isWide && widget.isContinuousMobile
        ? ((size.height - 720) * 0.24).clamp(0.0, 56.0)
        : 0.0;
    final profile = ProfilePanel(isWide: isWide, reveal: _coverReveal);
    final statement = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Its own node: the name and sentences must not merge into the
        // actions below and be read out as one long button.
        Semantics(
          container: true,
          explicitChildNodes: true,
          child: HeroStatement(
            portrait: isWide ? null : profile,
            size: size,
            isWide: isWide,
            reveal: _coverReveal,
          ),
        ),
        SizedBox(
          height: size.height < 800 ? AppSpacing.md : AppSpacing.lg,
        ),
        HeroStep(
          animation: _coverReveal,
          begin: 0.34,
          end: 1,
          rise: 0.10,
          child: IntroCtaRow(
            alignStart: true,
            onViewWork: widget.onViewWork ?? widget.onScrollDown,
            onContact: widget.onContact ?? widget.onScrollDown,
          ),
        ),
      ],
    );
    final body = isWide
        ? Row(
            children: [
              Expanded(flex: 53, child: statement),
              const SizedBox(width: AppSpacing.xl),
              Expanded(
                flex: 47,
                child: Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: profile,
                ),
              ),
            ],
          )
        : ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: widget.isContinuousMobile && size.height >= 580
                  ? math.max(0.0, size.height - 150)
                  : 0.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: inset),
                statement,
                SizedBox(
                    height: size.height < 800 ? AppSpacing.lg : AppSpacing.xl),
                ProfileFacts(reveal: _coverReveal),
              ],
            ),
          );

    return ScrollableAppScreenShell(
      maxWidth: kSectionMaxWidth,
      verticalPadding: isWide && size.height < 800 ? AppSpacing.md : null,
      centerVertically: isWide,
      isContinuousMobile: widget.isContinuousMobile,
      child: body,
    );
  }
}
