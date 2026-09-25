// ────────────────────────────────────────────────────────────────
// FadeSlideIn
// One-shot entrance: fades in while rising a few pixels. Vertical only,
// so it needs no RTL handling.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../core/constants/theme_constants.dart';

class FadeSlideIn extends StatelessWidget {
  const FadeSlideIn({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: ThemeConstants.entranceDuration,
      curve: ThemeConstants.entranceCurve,
      child: child,
      builder: (context, progress, child) {
        return Opacity(
          opacity: progress,
          child: Transform.translate(
            offset: Offset(0, (1 - progress) * ThemeConstants.entranceOffset),
            child: child,
          ),
        );
      },
    );
  }
}
