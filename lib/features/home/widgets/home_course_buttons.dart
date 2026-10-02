// ────────────────────────────────────────────────────────────────
// HomeCourseButtons
// Like (heart) + "Enroll Now", the action row under a course's price on the
// course-list and recommended cards.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/constants/theme_constants.dart';
import '../constants/home_constants.dart';
import '../models/home_course.dart';
import 'home_svg_icon.dart';

class HomeCourseButtons extends StatelessWidget {
  const HomeCourseButtons({super.key, required this.course});

  // The course Enroll Now opens Checkout for.
  final HomeCourse course;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: ThemeConstants.spacing12,
      children: [
        _ButtonSurface(
          color: colorScheme.surfaceContainerLow,
          padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing12),
          child: const HomeSvgIcon(
            AssetsConstants.homeHeart,
            size: ThemeConstants.iconSize18,
          ),
        ),
        Expanded(
          child: _ButtonSurface(
            color: colorScheme.primaryContainer,
            onTap: () => Get.toNamed(AppRoutes.checkout, arguments: course),
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: HomeConstants.courseButtonHorizontalPadding,
              vertical: ThemeConstants.spacing12,
            ),
            child: Center(
              // Scales down if a narrow card or larger text leaves the button
              // less than the label and its 16 padding need.
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  LabelKeys.homeEnrollNow.tr,
                  maxLines: 1,
                  softWrap: false,
                  style: Theme.of(
                    context,
                  ).textTheme.labelLarge?.copyWith(color: colorScheme.primary),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// Figma's 8-radius filled button shell shared by the like and Enroll Now
// buttons.
class _ButtonSurface extends StatelessWidget {
  const _ButtonSurface({
    required this.color,
    required this.padding,
    required this.child,
    this.onTap,
  });

  final Color color;
  final EdgeInsetsGeometry padding;
  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(ThemeConstants.radius8),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}
