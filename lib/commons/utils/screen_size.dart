// ────────────────────────────────────────────────────────────────
// ScreenSize
// Tells a short screen (a phone turned on its side) from a tall one. Figma is
// drawn for a tall phone; a short screen has little height to spare, so its
// chrome shrinks: the top bars drop the status bar space Figma reserves, and
// the bottom navigation bar moves to the side as a rail.
//
// "Short" is Material 3's compact height window class, so a tablet, even
// turned on its side, keeps the layout it already has.
// ────────────────────────────────────────────────────────────────
import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../core/constants/theme_constants.dart';

abstract final class ScreenSize {
  static bool isShort(BuildContext context) =>
      MediaQuery.sizeOf(context).height < ThemeConstants.compactHeight;

  // The height of a cover image that is [natural] high on a tall screen. A
  // short screen shows less of it, so the cards under it come into view without
  // a scroll first.
  static double coverHeight(BuildContext context, double natural) {
    return isShort(context)
        ? math.min(
            natural,
            MediaQuery.sizeOf(context).height *
                ThemeConstants.shortCoverHeightShare,
          )
        : natural;
  }

  // The space above a top bar: Figma's [minHeight] for the status bar on a tall
  // screen, or only what the system really takes on a short one (a phone on
  // its side hides the status bar, or shows a thin one).
  static double topInset(BuildContext context, double minHeight) {
    final inset = MediaQuery.paddingOf(context).top;
    return isShort(context) ? inset : math.max(minHeight, inset);
  }
}
