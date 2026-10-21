// ────────────────────────────────────────────────────────────────
// MyCoursePanel
// Figma's bottom "Actions Container": a white panel under a hairline top
// border, holding the tab strip and the open tab's content, on 16 padding.
// The border and fill run edge to edge; the content is capped to the tablet
// width.
//
// The panel adds the system navigation inset to its own bottom padding, so
// the fill reaches the screen's bottom edge.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_content_width.dart';
import 'package:foxora/core/theme/app_motion.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/my_course/models/my_course_tab.dart';
import 'package:foxora/features/my_course/widgets/my_course_tabs.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:foxora/utils/spring_curve.dart';

class MyCoursePanel extends StatelessWidget {
  const MyCoursePanel({
    required this.selectedTab,
    required this.onTabSelected,
    required this.child,
    super.key,
  });

  final MyCourseTab selectedTab;
  final ValueChanged<MyCourseTab> onTabSelected;

  // The open tab's content. Each tab keeps its own gap under the strip, as
  // Figma's two frames do.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLowest,
        border: Border(
          top: BorderSide(color: context.appColors.outlineDim),
        ),
      ),
      child: AppContentWidth(
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(
            AppSpacing.s4,
            AppSpacing.s4,
            AppSpacing.s4,
            AppSpacing.s4 + MediaQuery.paddingOf(context).bottom,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              MyCourseTabs(selectedTab: selectedTab, onSelected: onTabSelected),
              // The height springs between tabs while their content
              // cross-fades; the first tab shown is not animated in.
              AnimatedSize(
                duration: SpringCurve.spatialDefault.duration,
                curve: SpringCurve.spatialDefault,
                alignment: AlignmentDirectional.topStart,
                child: AnimatedSwitcher(
                  duration: AppDurations.selection,
                  layoutBuilder: (current, previous) => Stack(
                    children: [...previous, ?current],
                  ),
                  child: KeyedSubtree(key: ValueKey(selectedTab), child: child),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
