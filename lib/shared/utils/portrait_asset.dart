import 'package:flutter/widgets.dart';

/// Selects the bundled cover portrait matching `web/index.html`'s `<img srcset>`
/// density rule (`(max-width: 600px) 152px, 544px`) so narrow/standard-DPR
/// viewports reuse the preloaded compact WebP instead of fetching twice.
String coverPortraitAsset(BuildContext context) {
  final width = MediaQuery.sizeOf(context).width;
  final dpr = MediaQuery.devicePixelRatioOf(context);
  return width <= 600 && dpr * 152 <= 272
      ? 'assets/my_image_sm.webp'
      : 'assets/my_image.webp';
}
