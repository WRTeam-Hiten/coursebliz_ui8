// ────────────────────────────────────────────────────────────────
// MyCourseCollapsible
// Wipes its child open and shut from the top edge, so the child stays in view
// all the way down instead of vanishing before the space under it has closed.
// The height runs on a spring that settles a hair past full (so the section
// seems to land) and the child fades on a calmer one. Once shut the child
// leaves the tree.
// Local state: none (the springs live in AppSpringBuilder).
// ────────────────────────────────────────────────────────────────
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_spring_builder.dart';
import 'package:foxora/core/constants/spring_constants.dart';

class MyCourseCollapsible extends StatelessWidget {
  const MyCourseCollapsible({
    required this.isExpanded,
    required this.child,
    super.key,
  });

  final bool isExpanded;
  final Widget child;

  // How close to its end the height must be to count as shut or fully open.
  static const double _settled = 0.002;

  @override
  Widget build(BuildContext context) {
    final target = isExpanded ? 1.0 : 0.0;

    return AppSpringBuilder(
      target: target,
      spring: SpringConstants.effectsDefault,
      child: child,
      builder: (context, opacity, child) => AppSpringBuilder(
        target: target,
        spring: SpringConstants.spatialDefault,
        child: child,
        builder: (context, openness, child) {
          if (!isExpanded && openness < _settled) {
            return const SizedBox(width: double.infinity);
          }

          final content = Opacity(
            opacity: opacity.clamp(0.0, 1.0),
            child: child,
          );
          if (isExpanded && (openness - 1).abs() < _settled) return content;

          return ClipRect(
            child: Align(
              alignment: AlignmentDirectional.topStart,
              heightFactor: math.max(0, openness),
              child: content,
            ),
          );
        },
      ),
    );
  }
}
