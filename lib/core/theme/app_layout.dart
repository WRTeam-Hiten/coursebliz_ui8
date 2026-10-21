// ────────────────────────────────────────────────────────────────
// Layout tokens
// The screen-level sizes every page shares: how wide content may grow, when a
// screen counts as short, and the heights of the pushed-screen header and of
// a bottom sheet's frame.
// ────────────────────────────────────────────────────────────────

abstract final class AppLayout {
  /// Content stops growing past this width on tablets and stays centered.
  static const double contentMaxWidth = 720;

  /// A screen shorter than this (a phone on its side) is laid out compactly:
  /// Material 3's compact height window class.
  static const double compactHeight = 480;

  /// On a compact screen the cover image of a details page is at most this
  /// share of the screen's height.
  static const double shortCoverHeightShare = 0.5;

  /// The space Figma reserves above a pushed screen's top bar for the status
  /// bar; it grows on taller insets.
  static const double statusBarMinHeight = 58;

  /// The top bar of a pushed screen: 12 around the 40 back button.
  static const double appBarHeight = 64;

  /// Figma's bottom sheet frame height; the heading and the bottom action
  /// keep their own height and the area between them takes the rest.
  static const double sheetHeight = 520;
}
