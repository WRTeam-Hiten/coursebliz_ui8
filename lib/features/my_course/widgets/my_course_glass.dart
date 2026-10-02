// ────────────────────────────────────────────────────────────────
// MyCourseGlass
// The frosted pill over the video (play button, timeline track): a 32%
// white fill on a blurred backdrop, clipped to a fully rounded shape.
// ────────────────────────────────────────────────────────────────
import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../core/constants/theme_constants.dart';
import '../constants/my_course_constants.dart';

class MyCourseGlass extends StatelessWidget {
  const MyCourseGlass({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(ThemeConstants.radiusPill),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: MyCourseConstants.glassBlurSigma,
          sigmaY: MyCourseConstants.glassBlurSigma,
        ),
        child: ColoredBox(
          color: MyCourseConstants.onVideo.withValues(
            alpha: MyCourseConstants.glassAlpha,
          ),
          child: child,
        ),
      ),
    );
  }
}
