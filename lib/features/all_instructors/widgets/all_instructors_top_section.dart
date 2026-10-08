// ────────────────────────────────────────────────────────────────
// AllInstructorsTopSection
// White header pinned above the list: status-bar space > app bar (round back
// button, title, bare filter icon). Shares the back button with the category
// listing.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/utils/screen_size.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../category_courses/constants/category_courses_constants.dart';
import '../../category_courses/widgets/category_courses_back_arrow.dart';
import '../../category_courses/widgets/category_courses_icon_button.dart';
import '../../home/widgets/home_content_width.dart';
import '../../home/widgets/home_svg_icon.dart';

class AllInstructorsTopSection extends StatelessWidget {
  const AllInstructorsTopSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final topPadding = ScreenSize.topInset(
      context,
      CategoryCoursesConstants.statusBarMinHeight,
    );

    return ColoredBox(
      color: theme.colorScheme.surfaceContainerLowest,
      child: Padding(
        padding: EdgeInsetsDirectional.only(top: topPadding),
        child: HomeContentWidth(
          // Figma's app bar is 12 above and below the 40 back button (64).
          child: Padding(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: ThemeConstants.spacing16,
              vertical: ThemeConstants.spacing12,
            ),
            child: Row(
              spacing: ThemeConstants.spacing16,
              children: [
                CategoryCoursesIconButton(
                  tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                  onPressed: Get.back,
                  child: const CategoryCoursesBackArrow(),
                ),
                Expanded(
                  child: Text(
                    LabelKeys.allInstructorsTitle.tr,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                ),
                const HomeSvgIcon(
                  AssetsConstants.categoryCoursesFilter,
                  size: ThemeConstants.iconSize24,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
