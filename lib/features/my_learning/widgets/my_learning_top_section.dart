// ────────────────────────────────────────────────────────────────
// MyLearningTopSection
// White header pinned above the scrolling courses: status-bar space > app bar
// (the title alone) > the Running / Completed tab strip.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../commons/utils/screen_size.dart';
import '../../../commons/widgets/segmented_tabs.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_content_width.dart';
import '../constants/my_learning_constants.dart';

class MyLearningTopSection extends StatelessWidget {
  const MyLearningTopSection({
    super.key,
    required this.title,
    required this.tabLabels,
    required this.selectedTab,
    this.onTabSelected,
  });

  final String title;
  final List<String> tabLabels;
  final int selectedTab;

  // Called with the tapped tab's index; null leaves the strip display-only.
  final ValueChanged<int>? onTabSelected;

  @override
  Widget build(BuildContext context) {
    final topPadding = ScreenSize.topInset(
      context,
      MyLearningConstants.statusBarMinHeight,
    );

    return ColoredBox(
      color: Theme.of(context).colorScheme.surfaceContainerLowest,
      child: Padding(
        padding: EdgeInsetsDirectional.only(top: topPadding),
        child: HomeContentWidth(
          child: Column(
            children: [
              _AppBar(title: title),
              // Figma's "Tab Bar": 16 either side and below, none above.
              Padding(
                padding: const EdgeInsetsDirectional.only(
                  start: ThemeConstants.spacing16,
                  end: ThemeConstants.spacing16,
                  bottom: ThemeConstants.spacing16,
                ),
                child: SegmentedTabs(
                  labels: tabLabels,
                  selectedIndex: selectedTab,
                  onSelected: onTabSelected,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AppBar extends StatelessWidget {
  const _AppBar({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MyLearningConstants.appBarHeight,
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: ThemeConstants.spacing16,
        ),
        child: Align(
          alignment: AlignmentDirectional.centerStart,
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}
