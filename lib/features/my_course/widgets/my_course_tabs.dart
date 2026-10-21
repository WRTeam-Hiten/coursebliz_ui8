// ────────────────────────────────────────────────────────────────
// MyCourseTabs
// Figma's "Free Preview" tab strip with its three My Course tabs.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_segmented_tabs.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/features/my_course/models/my_course_tab.dart';
import 'package:get/get.dart';

class MyCourseTabs extends StatelessWidget {
  const MyCourseTabs({
    required this.selectedTab,
    required this.onSelected,
    super.key,
  });

  final MyCourseTab selectedTab;
  final ValueChanged<MyCourseTab> onSelected;

  // In the strip's order: the labels line up with MyCourseTab.values.
  static const List<String> _labels = [
    AppStrings.myCourseTabProgress,
    AppStrings.myCourseTabDiscussion,
    AppStrings.myCourseTabCourseInfo,
  ];

  @override
  Widget build(BuildContext context) {
    return AppSegmentedTabs(
      labels: [for (final label in _labels) label.tr],
      selectedIndex: selectedTab.index,
      onSelected: (index) => onSelected(MyCourseTab.values[index]),
    );
  }
}
