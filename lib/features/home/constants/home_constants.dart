// ────────────────────────────────────────────────────────────────
// Home constants
// Geometry that only the Home screen uses (the shared spacing scale is in
// core/constants/theme_constants.dart).
// ────────────────────────────────────────────────────────────────
import '../../../commons/utils/drop_bounce.dart';
import '../../../core/constants/theme_constants.dart';

class HomeConstants {
  HomeConstants._();

  // ── Blue header ──
  // Figma reserves 56 for the status bar; it grows on taller insets.
  static const double statusBarMinHeight = 56;
  static const double headerHeight = 72;
  static const double headingHeight = 112;
  static const double heroHeadingHeight = 60;
  static const double avatarSize = 48;
  static const double streakChipEndPadding = 14;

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
  static const double featuredShadowAlpha = 0.04;
  static const double featuredShadowOffsetY = 8;
  static const double featuredShadowBlur = 42;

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
  static const double categoryMinScale = 0.6;
  static const double categoryWordBuffer = 4;

  // ── Page indicator (one dot per page of the category grid) ──
  static const double dotActiveWidth = 24;
  static const double dotIdleWidth = 6;
  static const double dotHeight = 6;
  static const double dotAlpha = 0.8;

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

  // ── Running course ──
  static const double runningThumbSize = 60;
  static const double chapterStatusIconSize = 24;
  static const double chapterActionPadding = 8;
  static const double chapterActionIconSize = 18;
  static const double connectorHeight = 32;
  static const int connectorBarCount = 5;
  static const double connectorBarWidth = 2;
  static const double connectorBarHeight = 4.8;
  static const double connectorBarRadius = 1;
  static const double stepDividerHeight = 16;

  // ── Course list ──
  // The thumbnail is Figma's 140 on every phone from 366 up. The text column
  // beside it (182 on Figma's 358-wide card) may narrow to 158 — the least that
  // still sets the longest title on two lines, as Figma does — with the stats
  // row scaling down to fit; a phone narrower than that shrinks the thumbnail
  // instead.
  static const double courseThumbSize = 140;
  static const double courseThumbMinSize = 64;
  static const double courseTextColumnMinWidth = 158;
  static const double courseTwoColumnMinWidth = 600;
  static const int courseTwoColumns = 2;
  static const double courseButtonHorizontalPadding = 16;

  // ── Top instructors ──
  // Figma's 254 card = 12 padding + 74 photo + 12 gap + 144 details + 12
  // padding; the photo is square at the details column's 74 height.
  static const double instructorCardWidth = 254;
  static const double instructorImageSize = 74;

  // ── Recommended ──
  // Figma's 218 card holds a square image the width of its 14 padding's
  // inside (190).
  static const double recommendedCardWidth = 218;
  static const double recommendedImageSize =
      recommendedCardWidth - 2 * ThemeConstants.spacing14;

  // ── Footer ──
  // Shown as "V1.0.0"; a real build would read this from the package.
  static const String appVersion = '1.0.0';

  // ── Bottom navigation bar ──
  // Each tab's pill is 77.5 wide on Figma's 390 canvas (its 1/4 share of the
  // row); it stops growing there so tablets don't get a stretched pill.
  static const double navPillWidth = 77.5;
  static const double navPillRadius = 100;
  // On a short screen the bar becomes a rail down the leading edge, this wide
  // before the system's own inset, so the pill fits with a little to spare.
  static const double navRailWidth = 80;
  static const double navBottomPadding = ThemeConstants.spacing14;
  // Figma's upward drop shadow.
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
