// ────────────────────────────────────────────────────────────────
// Motion tokens
// Durations and curves shared by several widgets, and the motion values more
// than one file reads (press squeeze, page transition, favorite heart). A
// value only one widget uses lives as a named constant in that widget's file.
// Springs are in SpringConstants.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/animation.dart';

abstract final class AppDurations {
  /// A selection changing (a chip, a tab, a tile).
  static const Duration selection = Duration(milliseconds: 200);

  /// A section opening or closing, and the chevron that turns with it.
  static const Duration expand = Duration(milliseconds: 300);

  /// A page or a bottom sheet sliding in.
  static const Duration pageTransition = Duration(milliseconds: 350);
}

abstract final class AppMotion {
  /// Pairs with [AppDurations.selection].
  static const Curve selectionCurve = Curves.easeInOut;

  /// Pairs with [AppDurations.expand], so a section and its chevron move as
  /// one.
  static const Curve expandCurve = Curves.easeInOutCubic;

  /// Something arriving on screen.
  static const Curve entranceCurve = Curves.easeOutCubic;

  // ── Press feedback ──
  // A pressed button squeezes to this share of its size and springs back
  // with a small rebound: a regular button, a round icon button, and a
  // full-width pill (which squeezes less, since a few percent of 300 is
  // already a lot).

  /// The squeeze of a regular button.
  static const double pressScale = 0.93;

  /// The squeeze of a round icon button.
  static const double pressScaleRound = 0.86;

  /// The squeeze of a full-width pill.
  static const double pressScaleWide = 0.97;

  // ── Page transition ──
  // A page that has another opened over it shrinks to this share of its size
  // and dims by this much, and the page opening over it casts this shadow on
  // its leading edge.

  /// The scale of the page left behind.
  static const double pageBehindScale = 0.94;

  /// The dimming of the page left behind.
  static const double pageBehindDimAlpha = 0.22;

  /// The opacity of the shadow on the incoming page's leading edge.
  static const double pageShadowAlpha = 0.14;

  /// The offset of that shadow.
  static const double pageShadowOffset = 8;

  /// The blur of that shadow.
  static const double pageShadowBlur = 24;

  // ── Favorite heart ──
  // Favoriting starts the heart small and kicks it, so it pops past full
  // size and settles; un-favoriting only dips it (a negative kick) and lets
  // it back. A ring of specks flies out of a new favorite, kept inside the
  // smallest button the heart sits in.

  /// The heart's scale when a favorite pop starts.
  static const double heartPopStartScale = 0.8;

  /// The velocity a favorite pop is given.
  static const double heartPopKick = 10;

  /// The velocity an un-favorite dip is given.
  static const double heartDipKick = -6;

  /// How many specks fly out.
  static const int heartBurstDots = 6;

  /// How far they fly.
  static const double heartBurstRadius = 14;

  /// Their size.
  static const double heartBurstDotSize = 4;

  /// Their scale at the end of the flight.
  static const double heartBurstEndScale = 0.5;
}
