// ────────────────────────────────────────────────────────────────
// MyCourseInfoTab
// The "Course Info" tab: the course card over the action rows (24 apart), then
// the closing line, with 16 between the groups and 16 under the tab strip.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_footer_note.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/my_course/models/my_course_info.dart';
import 'package:foxora/features/my_course/widgets/my_course_info_actions.dart';
import 'package:foxora/features/my_course/widgets/my_course_info_card.dart';
import 'package:get/get.dart';

class MyCourseInfoTab extends StatelessWidget {
  const MyCourseInfoTab({required this.info, super.key});

  final MyCourseInfo info;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(top: AppSpacing.s4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s4,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.s6,
            children: [
              MyCourseInfoCard(info: info),
              MyCourseInfoActions(details: info.details),
            ],
          ),
          AppFooterNote(label: AppStrings.myCourseInfoFooter.tr),
        ],
      ),
    );
  }
}
