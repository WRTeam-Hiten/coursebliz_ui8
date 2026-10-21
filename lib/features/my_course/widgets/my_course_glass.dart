// ────────────────────────────────────────────────────────────────
// MyCourseGlass
// The frosted pill over the video (play button, timeline track): a 32%
// white fill on a blurred backdrop, clipped to a fully rounded shape. The
// white is the theme's fixed on-color, the same in both themes.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/my_course/constants/my_course_constants.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';

class MyCourseGlass extends StatelessWidget {
  const MyCourseGlass({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.pill),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: MyCourseConstants.glassBlurSigma,
          sigmaY: MyCourseConstants.glassBlurSigma,
        ),
        child: ColoredBox(
          color: context.appColors.onFixed.withValues(
            alpha: MyCourseConstants.glassAlpha,
          ),
          child: child,
        ),
      ),
    );
  }
}
