// ────────────────────────────────────────────────────────────────
// HomeContentWidth
// Centers content and stops it growing past the tablet max width, while
// the section's own background keeps running edge to edge.
// ────────────────────────────────────────────────────────────────
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/constants/theme_constants.dart';

class HomeContentWidth extends StatelessWidget {
  const HomeContentWidth({
    super.key,
    required this.child,
    this.shrinkWrapHeight = false,
  });

  final Widget child;

  // A Scaffold's bottom bar is offered the whole screen height, which the
  // Center below would fill; the bar asks to wrap its content instead.
  final bool shrinkWrapHeight;

  // Gap between the screen edge and this centered column. A strip that
  // scrolls edge to edge adds it to its padding so its first card lines up
  // with the column (0 on phones, where the column is the whole width).
  static double sideInset(double availableWidth) =>
      math.max(0, (availableWidth - ThemeConstants.contentMaxWidth) / 2);

  @override
  Widget build(BuildContext context) {
    return Center(
      heightFactor: shrinkWrapHeight ? 1 : null,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: ThemeConstants.contentMaxWidth,
        ),
        child: child,
      ),
    );
  }
}
