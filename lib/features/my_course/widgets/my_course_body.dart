// ────────────────────────────────────────────────────────────────
// MyCourseBody
// The loaded My Course page under the status-bar strip.
// Layout: video player → like/share/note actions → playing lesson and its
// lesson list → tabbed panel, scrolling together; on a short screen (a phone
// on its side) the player stays in view on one side while the rest scrolls
// beside it. The Discussion tab's message bar grows up from the bottom edge.
// The panel's tabs swap what is under them: My Progress shows the chapters
// with the video controls and the lesson list open; Discussion the chat with
// the video plain and the lesson list closed; Course Info the course card and
// its actions with the video plain and the lesson list closed. The round
// button beside the playing lesson opens or closes the list from there.
// Local state: the open tab and whether the lesson list is open.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_content_width.dart';
import 'package:foxora/commons/widgets/app_fade_slide_in.dart';
import 'package:foxora/commons/widgets/app_hairline.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/my_course/models/my_course_content.dart';
import 'package:foxora/features/my_course/models/my_course_tab.dart';
import 'package:foxora/features/my_course/widgets/my_course_actions_row.dart';
import 'package:foxora/features/my_course/widgets/my_course_discussion_tab.dart';
import 'package:foxora/features/my_course/widgets/my_course_info_tab.dart';
import 'package:foxora/features/my_course/widgets/my_course_message_box.dart';
import 'package:foxora/features/my_course/widgets/my_course_now_playing_section.dart';
import 'package:foxora/features/my_course/widgets/my_course_panel.dart';
import 'package:foxora/features/my_course/widgets/my_course_player_view.dart';
import 'package:foxora/features/my_course/widgets/my_course_progress_tab.dart';
import 'package:foxora/utils/screen_size.dart';
import 'package:foxora/utils/spring_curve.dart';

class MyCourseBody extends StatefulWidget {
  const MyCourseBody({required this.content, super.key});

  final MyCourseContent content;

  @override
  State<MyCourseBody> createState() => _MyCourseBodyState();
}

class _MyCourseBodyState extends State<MyCourseBody> {
  // On a short screen the video and the lessons share the width in this ratio.
  static const int _shortPlayerFlex = 5;
  static const int _shortDetailsFlex = 6;

  // Progress is what the page opens on; Discussion is one tap away.
  MyCourseTab _tab = MyCourseTab.progress;
  bool _isLessonsExpanded = true;

  // Each tab opens with the lesson list as Figma shows it (open on Progress,
  // closed on the others); the user's own toggle holds until the next switch.
  void _selectTab(MyCourseTab tab) {
    setState(() {
      _tab = tab;
      _isLessonsExpanded = tab == MyCourseTab.progress;
    });
  }

  void _toggleLessons() =>
      setState(() => _isLessonsExpanded = !_isLessonsExpanded);

  @override
  Widget build(BuildContext context) {
    final content = widget.content;
    final isDiscussion = _tab == MyCourseTab.discussion;

    final player = MyCoursePlayerView(
      player: content.player,
      hasControls: _tab == MyCourseTab.progress,
    );
    final lessons = AppFadeSlideIn(
      child: Padding(
        padding: const EdgeInsetsDirectional.all(AppSpacing.s4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.s4,
          children: [
            const MyCourseActionsRow(),
            const AppHairline(),
            MyCourseNowPlayingSection(
              nowPlaying: content.nowPlaying,
              isExpanded: _isLessonsExpanded,
              onToggle: _toggleLessons,
            ),
          ],
        ),
      ),
    );
    final panel = AppFadeSlideIn(
      child: MyCoursePanel(
        selectedTab: _tab,
        onTabSelected: _selectTab,
        child: switch (_tab) {
          MyCourseTab.progress => MyCourseProgressTab(
            chapters: content.chapters,
            course: content.info.course,
          ),
          MyCourseTab.discussion => MyCourseDiscussionTab(
            days: content.messageDays,
          ),
          MyCourseTab.courseInfo => MyCourseInfoTab(info: content.info),
        },
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          // Under the message bar the page ends above the system navigation
          // inset, which the bar pads for itself; without the bar the panel
          // pads for it.
          child: MediaQuery.removePadding(
            context: context,
            removeBottom: isDiscussion,
            child: ScreenSize.isShort(context)
                ? SafeArea(
                    top: false,
                    bottom: false,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: _shortPlayerFlex,
                          child: Center(child: player),
                        ),
                        Expanded(
                          flex: _shortDetailsFlex,
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [lessons, panel],
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                : SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AppContentWidth(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [player, lessons],
                          ),
                        ),
                        panel,
                      ],
                    ),
                  ),
          ),
        ),
        AnimatedSize(
          duration: SpringCurve.spatialDefault.duration,
          curve: SpringCurve.spatialDefault,
          alignment: AlignmentDirectional.bottomStart,
          child: isDiscussion
              ? const MyCourseMessageBox()
              : const SizedBox(width: double.infinity),
        ),
      ],
    );
  }
}
