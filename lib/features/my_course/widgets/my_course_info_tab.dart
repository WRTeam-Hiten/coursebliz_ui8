// ────────────────────────────────────────────────────────────────
// MyCourseInfoTab
// The "Course Info" tab: the course card over the action rows (24 apart), then
// the closing line, with 16 between the groups and 16 under the tab strip.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../models/my_course_info.dart';
import 'my_course_footer.dart';
import 'my_course_info_actions.dart';
import 'my_course_info_card.dart';

class MyCourseInfoTab extends StatelessWidget {
  const MyCourseInfoTab({super.key, required this.info});

  final MyCourseInfo info;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(top: ThemeConstants.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: ThemeConstants.spacing16,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: ThemeConstants.spacing24,
            children: [
              MyCourseInfoCard(info: info),
              MyCourseInfoActions(details: info.details),
            ],
          ),
          MyCourseFooter(label: LabelKeys.myCourseInfoFooter.tr),
        ],
      ),
    );
  }
}
