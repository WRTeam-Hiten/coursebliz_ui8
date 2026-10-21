// ────────────────────────────────────────────────────────────────
// AppContentWidth
// Centers content and stops it growing past the tablet max width, while
// the section's own background keeps running edge to edge. The content also
// keeps clear of the side insets a phone on its side has (the notch, the
// rounded corners), which are taken here once, so whatever sits inside does not
// pad for them again.
// ────────────────────────────────────────────────────────────────
import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:foxora/core/theme/app_layout.dart';

/// Caps its child at the tablet content width, centered, inside the side safe-area insets.
class AppContentWidth extends StatelessWidget {
  /// Centers [child] at no more than AppLayout.contentMaxWidth.
  const AppContentWidth({
    required this.child,
    super.key,
    this.shrinkWrapHeight = false,
  });

  /// The content.
  final Widget child;

  /// A Scaffold's bottom bar is offered the whole screen height, which the
  /// Center below would fill; the bar asks to wrap its content instead.
  final bool shrinkWrapHeight;

  // Gap between the screen edge and this centered column. A strip that
  // scrolls edge to edge adds it to its padding so its first card lines up
  // with the column (0 on a phone held upright, where the column is the whole
  // width). It is the same on both sides: the larger of the two.
  static double sideInset(BuildContext context, double availableWidth) {
    final padding = MediaQuery.paddingOf(context);
    final safeWidth = availableWidth - padding.left - padding.right;
    final centering = math.max(
      0,
      (safeWidth - AppLayout.contentMaxWidth) / 2,
    );
    return math.max(padding.left, padding.right) + centering;
  }

  @override
  Widget build(BuildContext context) {
    final padding = MediaQuery.paddingOf(context);

    return Padding(
      padding: EdgeInsets.only(
        left: padding.left,
        right: padding.right,
      ), // MediaQuery insets are physical (left/right), not start/end
      child: MediaQuery.removePadding(
        context: context,
        removeLeft: true,
        removeRight: true,
        child: Center(
          heightFactor: shrinkWrapHeight ? 1 : null,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppLayout.contentMaxWidth,
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
