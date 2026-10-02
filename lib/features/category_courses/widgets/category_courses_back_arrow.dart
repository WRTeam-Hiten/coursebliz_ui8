// ────────────────────────────────────────────────────────────────
// CategoryCoursesBackArrow
// Figma builds the 24px back arrow from two SVG pieces (chevron + shaft),
// each placed by its own offset inside the 24 box. The pieces are exported
// in neutral black, so they are tinted with onSurface to follow the theme.
//
// The pieces use Positioned (left/top), not PositionedDirectional: a
// directional layout would swap the pieces' sides without flipping the
// drawing and break the arrow.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/theme_constants.dart';
import '../constants/category_courses_constants.dart';

class CategoryCoursesBackArrow extends StatelessWidget {
  const CategoryCoursesBackArrow({super.key, this.color});

  // For an arrow that sits on something that does not follow the theme (a
  // video); null tints with onSurface.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final tint = ColorFilter.mode(
      color ?? Theme.of(context).colorScheme.onSurface,
      BlendMode.srcIn,
    );

    return SizedBox.square(
      dimension: ThemeConstants.iconSize24,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: CategoryCoursesConstants.backChevronLeft,
            top: CategoryCoursesConstants.backChevronTop,
            child: SvgPicture.asset(
              AssetsConstants.categoryCoursesBackChevron,
              colorFilter: tint,
            ),
          ),
          Positioned(
            left: CategoryCoursesConstants.backShaftLeft,
            top: CategoryCoursesConstants.backShaftTop,
            child: SvgPicture.asset(
              AssetsConstants.categoryCoursesBackShaft,
              colorFilter: tint,
            ),
          ),
        ],
      ),
    );
  }
}
