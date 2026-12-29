import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:profile/core/theme/tokens.dart';

/// Scrolls the case study until the section under [key] is on screen.
///
/// The article is a lazy list, so a chapter far from the reading position
/// has no element yet and `Scrollable.ensureVisible` alone has nothing to
/// scroll to (the chapter dock's "Outcomes" did nothing from the top).
/// Search in the estimated direction first. A reverse jump should never
/// run to the end of the article before starting back up.
Future<void> revealCaseStudySection(
  ScrollController controller,
  GlobalKey key, {
  bool reduceMotion = false,
  bool forward = true,
  double alignment = 0.08,
}) async {
  Future<bool> sweep({required bool down}) async {
    while (key.currentContext == null && controller.hasClients) {
      final position = controller.position;
      final step = position.viewportDimension * 1.5;
      final target = down
          ? math.min(position.pixels + step, position.maxScrollExtent)
          : math.max(position.pixels - step, position.minScrollExtent);
      if (target == position.pixels) return false;
      if (reduceMotion) {
        controller.jumpTo(target);
        await WidgetsBinding.instance.endOfFrame;
      } else {
        await controller.animateTo(target,
            duration: AppMotion.micro, curve: Curves.linear);
      }
    }
    return key.currentContext != null;
  }

  if (key.currentContext == null && !await sweep(down: forward)) {
    await sweep(down: !forward);
  }
  final context = key.currentContext;
  if (context == null || !context.mounted) return;
  await Scrollable.ensureVisible(
    context,
    duration: reduceMotion ? Duration.zero : AppMotion.sectionScroll,
    curve: AppMotion.easeInOutCubic,
    alignment: alignment,
  );
}
