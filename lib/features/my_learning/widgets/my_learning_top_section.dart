// ────────────────────────────────────────────────────────────────
// MyLearningTopSection
// White header pinned above the scrolling courses: status-bar space > app bar
// (the title alone: a bottom-bar tab has nothing to go back to) > the
// Running / Completed tab strip.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_content_width.dart';
import 'package:foxora/commons/widgets/app_segmented_tabs.dart';
import 'package:foxora/core/theme/app_layout.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/utils/screen_size.dart';

class MyLearningTopSection extends StatelessWidget {
  const MyLearningTopSection({
    required this.title,
    required this.tabLabels,
    required this.selectedTab,
    super.key,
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
      AppLayout.statusBarMinHeight,
    );

    return ColoredBox(
      color: Theme.of(context).colorScheme.surfaceContainerLowest,
      child: Padding(
        padding: EdgeInsetsDirectional.only(top: topPadding),
        child: AppContentWidth(
          child: Column(
            children: [
              _AppBar(title: title),
              // Figma's "Tab Bar": 16 either side and below, none above.
              Padding(
                padding: const EdgeInsetsDirectional.only(
                  start: AppSpacing.s4,
                  end: AppSpacing.s4,
                  bottom: AppSpacing.s4,
                ),
                child: AppSegmentedTabs(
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
      height: AppLayout.appBarHeight,
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: AppSpacing.s4,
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
