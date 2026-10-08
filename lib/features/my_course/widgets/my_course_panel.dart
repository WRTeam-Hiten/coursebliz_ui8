// ────────────────────────────────────────────────────────────────
// MyCoursePanel
// Figma's bottom "Actions Container": a white panel under a hairline top
// border, holding the tab strip and the open tab's content, on 16 padding.
// The border and fill run edge to edge; the content is capped to the tablet
// width.
//
// The panel adds the system navigation inset to its own bottom padding, so
// the fill reaches the screen's bottom edge.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../commons/utils/spring_curve.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/theme/app_color_extension.dart';
import '../../home/widgets/home_content_width.dart';
import '../models/my_course_tab.dart';
import 'my_course_tabs.dart';

class MyCoursePanel extends StatelessWidget {
  const MyCoursePanel({
    super.key,
    required this.selectedTab,
    required this.onTabSelected,
    required this.child,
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
          top: BorderSide(color: context.appColorExtension.outlineDim),
        ),
      ),
      child: HomeContentWidth(
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(
            ThemeConstants.spacing16,
            ThemeConstants.spacing16,
            ThemeConstants.spacing16,
            ThemeConstants.spacing16 + MediaQuery.paddingOf(context).bottom,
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
                  duration: ThemeConstants.selectionDuration,
                  layoutBuilder: (current, previous) => Stack(
                    alignment: AlignmentDirectional.topStart,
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
