// ────────────────────────────────────────────────────────────────
// MyCourseTabs
// Figma's "Free Preview" tab strip with its three My Course tabs.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/segmented_tabs.dart';
import '../../../core/constants/label_keys.dart';
import '../models/my_course_tab.dart';

class MyCourseTabs extends StatelessWidget {
  const MyCourseTabs({
    super.key,
    required this.selectedTab,
    required this.onSelected,
  });

  final MyCourseTab selectedTab;
  final ValueChanged<MyCourseTab> onSelected;

  // In the strip's order: the first labels line up with MyCourseTab.values.
  static const List<String> _labels = [
    LabelKeys.myCourseTabProgress,
    LabelKeys.myCourseTabDiscussion,
    LabelKeys.myCourseTabCourseInfo,
  ];

  @override
  Widget build(BuildContext context) {
    return SegmentedTabs(
      labels: [for (final label in _labels) label.tr],
      selectedIndex: selectedTab.index,
      // Course Info has no screen yet, so tapping it keeps the open tab.
      onSelected: (index) {
        if (index < MyCourseTab.values.length) {
          onSelected(MyCourseTab.values[index]);
        }
      },
    );
  }
}
