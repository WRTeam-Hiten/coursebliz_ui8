// ────────────────────────────────────────────────────────────────
// Theme constants
// The spacing / radius / icon-size scale the Figma file is built on, plus
// shared motion and layout values. Feature-only geometry belongs in that
// feature's own constants file (e.g. home_constants.dart).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/animation.dart';

class ThemeConstants {
  ThemeConstants._();

  // ── Spacing (Figma small/medium spacing tokens) ──
  static const double spacing2 = 2;
  static const double spacing4 = 4;
  static const double spacing6 = 6;
  static const double spacing8 = 8;
  static const double spacing10 = 10;
  static const double spacing12 = 12;
  static const double spacing14 = 14;
  static const double spacing16 = 16;
  static const double spacing20 = 20;
  static const double spacing24 = 24;

  // ── Corner radii ──
  static const double radius6 = 6;
  static const double radius8 = 8;
  static const double radius12 = 12;
  static const double radius14 = 14;
  static const double radius16 = 16;
  static const double radius20 = 20;
  static const double radius24 = 24;
  static const double radiusPill = 100;

  // ── Icon sizes ──
  static const double iconSize16 = 16;
  static const double iconSize18 = 18;
  static const double iconSize20 = 20;
  static const double iconSize24 = 24;

  // ── Strokes ──
  static const double hairlineThickness = 0.5;
  static const double dividerThickness = 1;

  // ── Layout ──
  // Content stops growing past this width on tablets and stays centered.
  static const double contentMaxWidth = 720;

  // A screen shorter than this (a phone on its side) is laid out compactly:
  // Material 3's compact height window class.
  static const double compactHeight = 480;

  // On such a screen the cover image of a details page is at most this share of
  // the screen's height.
  static const double shortCoverHeightShare = 0.5;

  // The white top bar of a pushed screen: Figma reserves 58 for the status bar
  // (it grows on taller insets) above a 64 bar (12 around the 40 back button).
  static const double statusBarMinHeight = 58;
  static const double appBarHeight = 64;

  // ── Bottom sheets ──
  // Figma's sheet frame is 520 high; the heading and the bottom action keep
  // their own height and the area between them takes the rest.
  static const double sheetHeight = 520;

  // The dimming behind an open sheet, at full strength once it has risen. It
  // thins out as the sheet is dragged down.
  static const double sheetScrimAlpha = 0.54;
  // A sheet dragged down past this share of its height, or flicked down faster
  // than this many logical pixels a second, goes on to close; otherwise it
  // springs back up.
  static const double sheetCloseDragShare = 0.35;
  static const double sheetCloseFlingSpeed = 650;

  // Figma's "Shadow - L", mirrored above the bottom action (blur 42 is
  // already Flutter's blurRadius).
  static const double sheetShadowAlpha = 0.04;
  static const double sheetShadowOffsetY = 8;
  static const double sheetShadowBlur = 42;

  // ── Motion ──
  static const Duration pageTransitionDuration = Duration(milliseconds: 350);

  // A page that has another opened over it shrinks to this share of its size
  // and dims by this much, and the page opening over it casts this shadow on
  // its leading edge. (Springs: see SpringConstants.)
  static const double pageBehindScale = 0.94;
  static const double pageBehindDimAlpha = 0.22;
  static const double pageShadowAlpha = 0.14;
  static const double pageShadowOffset = 8;
  static const double pageShadowBlur = 24;
  static const Duration selectionDuration = Duration(milliseconds: 200);
  static const Curve selectionCurve = Curves.easeInOut;
  // A section opening or closing, and the chevron that turns with it: one
  // duration and curve so the two move as one.
  static const Duration expandDuration = Duration(milliseconds: 300);
  static const Curve expandCurve = Curves.easeInOutCubic;
  static const Curve entranceCurve = Curves.easeOutCubic;

  // ── Entrance (springs: see SpringConstants) ──
  // A section rises this far into place while it fades in. Sections that appear
  // in the same frame (a screen opening) start this long after the one before,
  // up to this many steps, so the screen fills in from the top down.
  static const double entranceOffset = 30;
  static const Duration entranceStagger = Duration(milliseconds: 75);
  static const int entranceStaggerSteps = 5;

  // A progress bar fills from empty on a slow spring when it first comes into
  // view, and the figure beside it counts up with it. Bars that come into view
  // together start one after another; with a screen that is still opening they
  // wait for it first.
  static const Duration fillScreenDelay = Duration(milliseconds: 200);
  static const Duration fillStagger = Duration(milliseconds: 130);
  static const int fillStaggerSteps = 4;

  // Pages that swipe (SwipePager): a page that is not the one in view fades to
  // this opacity as it leaves, a whole page away being the most; a drag past
  // the first or last page moves the pages by this share of the finger's
  // movement; a flick carries the pages this far on before the nearest one
  // wins.
  static const double pagerFarPageOpacity = 0.35;
  static const double pagerEdgeResistance = 0.35;
  static const double pagerFlickPages = 0.5;

  // Cards that pop in (the filter sheet's) start small and are kicked, so they
  // grow past full size and settle. When they appear with a sheet they wait
  // for it to rise first, then each follows the one before.
  static const double popStartScale = 0.5;
  static const double popKick = 3;
  static const Duration popSheetDelay = Duration(milliseconds: 160);
  static const Duration popStagger = Duration(milliseconds: 45);
  static const int popStaggerSteps = 5;

  // ── Press feedback (springs: see SpringConstants) ──
  // A pressed button squeezes to this share of its size and springs back with
  // a small rebound: a regular button, a round icon button, and a full-width
  // pill (which squeezes less, since a few percent of 300 is already a lot).
  static const double pressScale = 0.93;
  static const double pressScaleRound = 0.86;
  static const double pressScaleWide = 0.97;
  // The corners of an 8-radius button while it is held.
  static const double pressRadius = 18;
  // The speed, in scale per second, the rebound is given on letting go.
  static const double pressReboundSpeed = 5;
  // The layer a held button's fill takes (Material's pressed state layer):
  // lighter on a dark fill, darker on a light one, so a button that almost
  // matches its background (the dark theme's near-black buttons) shows its shape
  // while it is pressed.
  static const double pressLayerAlpha = 0.16;

  // ── Favorite heart motion (springs: see SpringConstants) ──
  // Favoriting starts the heart small and kicks it, so it pops past full size
  // and settles; un-favoriting only dips it (a negative kick) and lets it back.
  static const double heartPopStartScale = 0.8;
  static const double heartPopKick = 10;
  static const double heartDipKick = -6;
  // The ring of specks that flies out of a new favorite, kept inside the
  // smallest button the heart sits in.
  static const int heartBurstDots = 6;
  static const double heartBurstRadius = 14;
  static const double heartBurstDotSize = 4;
  static const double heartBurstEndScale = 0.5;

  // ── Theme wave ──
  // Switching the theme pours the new one out of the Dark Mode switch: a drop
  // of it that grows into a wavy blob, a thin brand-colored film running just
  // ahead of its edge, until it has covered the screen.
  static const Duration themeWaveDuration = Duration(milliseconds: 1100);
  // Slow to leave the switch, quick across the screen, long to settle.
  static const Curve themeWaveSpread = Cubic(0.5, 0, 0.18, 1);
  // The drop starts as big as the switch is tall (Figma's toggle is 22).
  static const double themeWaveStartRadius = 11;
  // How far past the farthest corner the edge ends up, so the ripples there
  // are off screen too.
  static const double themeWaveEndMargin = 34;
  // The edge is drawn with this many points.
  static const int themeWavePoints = 110;
  // The ripples in the edge swell then flatten (`sin(pi * progress^bell)`) up
  // to this many logical pixels, never more than this share of the radius so a
  // small drop stays round. The finer ripples only show once the radius is
  // past `themeWaveFineFrom`, fully by `themeWaveFineFrom + themeWaveFineSpan`.
  static const double themeWaveRipple = 38;
  static const double themeWaveRippleBell = 0.6;
  static const double themeWaveRippleShare = 0.16;
  static const double themeWaveFineFrom = 40;
  static const double themeWaveFineSpan = 200;
  // The ripples, each a travelling sine around the edge: lobes around the
  // circle, share of the ripple, how fast it travels (radians per second,
  // negative runs the other way), where it starts, and whether it is one of
  // the fine ones.
  static const List<
    ({int lobes, double weight, double speed, double phase, bool fine})
  >
  themeWaveRipples = [
    (lobes: 4, weight: 0.5, speed: 5.2, phase: 0, fine: false),
    (lobes: 7, weight: 0.36, speed: -7.6, phase: 1.3, fine: true),
    (lobes: 11, weight: 0.26, speed: 9.4, phase: 2.1, fine: true),
  ];
  // The film's width, in logical pixels at most, swelling then thinning the
  // same way, and rippling a little itself so it is not a ring.
  static const double themeWaveFilm = 17;
  static const double themeWaveFilmBell = 0.45;
  static const double themeWaveFilmBase = 0.65;
  static const double themeWaveFilmRipple = 0.35;
  static const int themeWaveFilmLobes = 3;
  static const double themeWaveFilmSpeed = 4.2;
}
