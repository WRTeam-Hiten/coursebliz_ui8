// ────────────────────────────────────────────────────────────────
// CourseDetailsCard
// Figma's white content card on 16 padding: radius 24 with the soft "Shadow
// - L" by default (the course card is 20, the instructor card 12 and flat).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_card.dart';
import '../constants/course_details_constants.dart';

class CourseDetailsCard extends StatelessWidget {
  const CourseDetailsCard({
    super.key,
    required this.child,
    this.radius = ThemeConstants.radius24,
    this.hasShadow = true,
    this.onTap,
  });

  final Widget child;
  final double radius;
  final bool hasShadow;

  // Makes the whole card tappable (the instructor card opens the profile).
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return HomeCard(
      radius: radius,
      onTap: onTap,
      padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing16),
      boxShadow: hasShadow
          ? [
              BoxShadow(
                color: Theme.of(context).colorScheme.shadow.withValues(
                  alpha: CourseDetailsConstants.shadowAlpha,
                ),
                offset: const Offset(0, CourseDetailsConstants.shadowOffsetY),
                blurRadius: CourseDetailsConstants.shadowBlur,
              ),
            ]
          : null,
      child: child,
    );
  }
}
