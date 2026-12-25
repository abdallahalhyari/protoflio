/// Border-radius scale — Machined Hardware Precision geometry.
/// Tighter cards (12px), crisp controls & tabs (10px / 8px), and squircle
/// tags/badges (6px). Reserve `pill` (999) for circular indicators and dots.
class AppRadius {
  AppRadius._();
  static const double xxs = 2;
  static const double xs = 4;
  static const double chip = 6; // squircle chips, skill tags, count badges
  static const double sm = 6; // inner icon wells, tooltips
  static const double smd = 8; // tabs, action buttons, compact pills
  static const double control = 10; // primary/secondary buttons, nav items
  static const double md = 10; // menus, popovers, inputs
  static const double card = 12; // machined cards & floating docks
  static const double container = 16; // large sheets, dialogs, credential panel
  static const double lg = 16;
  static const double pill = 999; // circular dots, avatars, scrollbars

  // Intent tokens — decorative geometry pinned by design, not tiered.
  static const double hairline = 2; // thin accent bars, progress rules
  static const double hairlineWide = 3; // 3-4px accent bars
  static const double tile = 10; // bento skill tiles, medium cards
  static const double playingCard = 14; // hat / persona playing cards
}
