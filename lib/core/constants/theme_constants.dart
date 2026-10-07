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

  // The white top bar of a pushed screen: Figma reserves 58 for the status bar
  // (it grows on taller insets) above a 64 bar (12 around the 40 back button).
  static const double statusBarMinHeight = 58;
  static const double appBarHeight = 64;

  // ── Bottom sheets ──
  // Figma's sheet frame is 520 high; the heading and the bottom action keep
  // their own height and the area between them takes the rest.
  static const double sheetHeight = 520;

  // Figma's "Shadow - L", mirrored above the bottom action (blur 42 is
  // already Flutter's blurRadius).
  static const double sheetShadowAlpha = 0.04;
  static const double sheetShadowOffsetY = 8;
  static const double sheetShadowBlur = 42;

  // ── Motion ──
  static const Duration pageTransitionDuration = Duration(milliseconds: 350);
  static const Duration entranceDuration = Duration(milliseconds: 400);
  static const Duration selectionDuration = Duration(milliseconds: 200);
  static const Curve selectionCurve = Curves.easeInOut;
  // A section opening or closing, and the chevron that turns with it: one
  // duration and curve so the two move as one.
  static const Duration expandDuration = Duration(milliseconds: 300);
  static const Curve expandCurve = Curves.easeInOutCubic;
  static const Curve entranceCurve = Curves.easeOutCubic;
  static const double entranceOffset = 16;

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
}
