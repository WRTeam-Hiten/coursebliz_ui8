// ────────────────────────────────────────────────────────────────
// Home constants
// Geometry and motion only the Home tab and its navigation use. The shared
// tokens live in core/theme (AppSpacing, AppRadius, AppLayout, AppShadows).
// ────────────────────────────────────────────────────────────────
import 'package:foxora/utils/drop_bounce.dart';

abstract final class HomeConstants {
  // ── Blue header ──
  // Figma reserves 56 for the status bar on Home (58 on the pushed screens);
  // it grows on taller insets.
  static const double statusBarMinHeight = 56;
  static const double avatarSize = 48;
  static const double streakChipEndPadding = 14;

  // The hero heading is at least Figma's two lines (60) high and grows when a
  // larger text size or a narrower phone wraps it further.
  static const double heroHeadingMinHeight = 60;

  // How far the blue runs on past the hero heading, behind the top of the
  // featured cards.
  static const double headerRunOn = 36;

  // ── Featured carousel ──
  // The card width is solved for from the available width so the next card
  // always peeks in by `featuredCardPeek` (see home_featured_carousel.dart).
  static const double featuredCardGap = 16;
  static const double featuredCardPeek = 30;
  static const double featuredCardMinWidth = 240;
  static const double featuredCardMaxWidth = 420;
  static const double featuredCardBottomPadding = 14;
  static const double featuredCardHeaderInset = 28;
  static const double featuredThumbSize = 88;

  // Gaps between the featured stats row's three groups, as Figma draws them.
  static const List<double> featuredStatGaps = [12, 11, 12];
  static const double featuredStatMinGapTotal = 12;

  // ── Category grid ──
  static const int categoryColumns = 3;
  static const int categoryRows = 2;
  static const int categoriesPerPage = categoryColumns * categoryRows;
  static const double categoryGap = 12;
  static const double categoryTilePadding = 12;
  static const double categoryTileIconGap = 11;

  // On a phone too narrow for a name's longest word at Figma's 12 gap and
  // padding, the two shrink together (never below this share of their size,
  // leaving the word this much to spare) rather than split the word.
  static const double categoryMinScale = 0.6;
  static const double categoryWordBuffer = 4;

  // A page that is not the one in view shrinks to this share of its size and
  // fades to this opacity as it leaves, a whole page away being the most.
  static const double categoryFarPageScale = 0.88;
  static const double categoryFarPageOpacity = 0.35;

  // The category icons drop onto their tiles together when Home comes into
  // view: fall 22, bounce up 8, bounce up 3, set in place, with a small squash
  // on each landing. About 0.65 s from the first frame of the fall.
  static final DropBounce categoryIconDrop = DropBounce(
    fall: 22,
    bounces: [8, 2.6],
    gravity: 1100,
    squash: [0.2, 0.1, 0.05],
    squashWiden: 0.5,
    squashSeconds: 0.07,
    fadeSeconds: 0.06,
  );

  // How long the icons wait before dropping, so Home is nearly in place first:
  // after a freshly built Home starts to fade in, and after the page over it
  // starts to leave.
  static const Duration categoryIconDropDelay = Duration(milliseconds: 220);

  // The most the drop moves on in one frame, whatever the frame took (about
  // two frames at 60 fps). A slow device's long first frames then play the
  // drop in slow motion instead of jumping over it.
  static const Duration categoryIconDropMaxStep = Duration(milliseconds: 34);

  // ── Top instructors ──
  // Figma's 254 card = 12 padding + 74 photo + 12 gap + 144 details + 12
  // padding; the photo is square at the details column's 74 height.
  static const double instructorCardWidth = 254;
  static const double instructorImageSize = 74;

  // ── Bottom navigation bar ──
  // Each tab's pill is 77.5 wide on Figma's 390 canvas (its 1/4 share of the
  // row); it stops growing there so tablets don't get a stretched pill.
  static const double navPillWidth = 77.5;
  static const double navPillRadius = 100;
  // On a short screen the bar becomes a rail down the leading edge, this wide
  // before the system's own inset, so the pill fits with a little to spare.
  static const double navRailWidth = 80;
  // Figma's upward drop shadow under the bar: lighter-blurred than the shared
  // "Shadow - L" (AppShadows.softUp).
  static const double navShadowAlpha = 0.04;
  static const double navShadowOffsetY = -8;
  static const double navShadowBlur = 21;
  // A tab that becomes the selected one grows its pill in from this share of
  // its width, and its icon pops in from this share of its size, kicked on its
  // way so it goes past full size and settles.
  static const double navPillStartScale = 0.3;
  static const double navIconStartScale = 0.65;
  static const double navIconPopKick = 6;
}
