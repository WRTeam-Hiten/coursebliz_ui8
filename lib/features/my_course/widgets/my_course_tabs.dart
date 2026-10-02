// ────────────────────────────────────────────────────────────────
// MyCourseTabs
// Figma's "Free Preview" tab strip with its three My Course tabs.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/segmented_tabs.dart';
import '../../../core/constants/label_keys.dart';
import '../constants/my_course_constants.dart';

class MyCourseTabs extends StatelessWidget {
  const MyCourseTabs({super.key});

  static const List<String> _labels = [
    LabelKeys.myCourseTabProgress,
    LabelKeys.myCourseTabDiscussion,
    LabelKeys.myCourseTabCourseInfo,
  ];

  @override
  Widget build(BuildContext context) {
    return SegmentedTabs(
      labels: [for (final label in _labels) label.tr],
      selectedIndex: MyCourseConstants.selectedTabIndex,
    );
  }
}
