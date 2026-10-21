// ────────────────────────────────────────────────────────────────
// HomeIconDrop
// Wraps a category icon and plays the drop HomeIconDropHost runs: the icon
// falls onto its tile, bounces and settles, squashed from the bottom on each
// landing. Without a host above it, it just shows the icon.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:foxora/features/home/constants/home_constants.dart';
import 'package:foxora/features/home/widgets/home_icon_drop_scope.dart';

class HomeIconDrop extends StatelessWidget {
  const HomeIconDrop({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final elapsed = HomeIconDropScope.maybeOf(context);
    if (elapsed == null) return child;

    final drop = HomeConstants.categoryIconDrop;
    return ValueListenableBuilder<double>(
      valueListenable: elapsed,
      child: child,
      builder: (context, seconds, child) {
        // Before the fall starts the icon is still out of sight above its tile.
        final frame = drop.at(math.max(seconds, 0));
        // Squashed from the bottom, so it flattens against the tile.
        return Opacity(
          opacity: frame.opacity,
          child: Transform.translate(
            offset: Offset(0, frame.dy),
            child: Transform.scale(
              scaleX: frame.scaleX,
              scaleY: frame.scaleY,
              alignment: Alignment.bottomCenter,
              child: child,
            ),
          ),
        );
      },
    );
  }
}
