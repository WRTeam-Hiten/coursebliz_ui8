// ────────────────────────────────────────────────────────────────
// MyCourseScreen
// What a finished payment opens: the status-bar strip (which stays put),
// then a scrolling page of the video player, like/share/note actions, the
// playing lesson and the tabbed panel, all on the bright surface.
//
// The panel's tabs swap what is under them. My Progress shows the chapter
// progress with the video controls and the lesson list open; Discussion shows
// the chat with the video plain, the lesson list closed and the message bar
// pinned to the bottom; Course Info shows the card of the course that was
// bought (tapping it opens that course's Course Info page) and its actions
// with the video plain and the lesson list closed, and no message bar. The
// lesson list starts that way on each tab, and the round button beside the
// playing lesson opens or closes it from there.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../commons/utils/screen_size.dart';
import '../../../commons/utils/spring_curve.dart';
import '../../../commons/widgets/fade_slide_in.dart';
import '../../../commons/widgets/figma_text_theme.dart';
import '../../../commons/widgets/hairline.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/models/home_course.dart';
import '../../home/widgets/home_content_width.dart';
import '../models/my_course_info.dart';
import '../models/my_course_tab.dart';
import '../repositories/data_repository.dart';
import '../widgets/my_course_actions_row.dart';
import '../widgets/my_course_discussion_tab.dart';
import '../widgets/my_course_info_tab.dart';
import '../widgets/my_course_message_box.dart';
import '../widgets/my_course_now_playing_section.dart';
import '../widgets/my_course_panel.dart';
import '../widgets/my_course_player_view.dart';
import '../widgets/my_course_progress_tab.dart';
import '../widgets/my_course_status_bar.dart';

class MyCourseScreen extends StatefulWidget {
  const MyCourseScreen({super.key});

  @override
  State<MyCourseScreen> createState() => _MyCourseScreenState();
}

class _MyCourseScreenState extends State<MyCourseScreen> {
  static const MyCourseRepository _repository = MyCourseRepository();

  // On a short screen the video and the lessons share the width in this ratio.
  static const int _shortPlayerFlex = 5;
  static const int _shortDetailsFlex = 6;

  // Progress is what the screen opens on; Discussion is one tap away.
  MyCourseTab _tab = MyCourseTab.progress;
  bool _isLessonsExpanded = true;

  // The course that was bought, read once on opening: the route's arguments
  // would be the next screen's while it covers this one.
  late final MyCourseInfo _info;

  @override
  void initState() {
    super.initState();
    final arguments = Get.arguments;
    _info = _repository.getInfo(arguments is HomeCourse ? arguments : null);
  }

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
    final theme = Theme.of(context);
    final isProgress = _tab == MyCourseTab.progress;
    final isDiscussion = _tab == MyCourseTab.discussion;
    // Dark status bar icons over the bright strip (light ones in dark mode,
    // where that strip is dark).
    final overlayStyle = theme.brightness == Brightness.dark
        ? SystemUiOverlayStyle.light
        : SystemUiOverlayStyle.dark;

    final player = MyCoursePlayerView(
      player: _repository.getPlayer(),
      showControls: isProgress,
    );
    final lessons = FadeSlideIn(
      child: Padding(
        padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: ThemeConstants.spacing16,
          children: [
            const MyCourseActionsRow(),
            const Hairline(),
            MyCourseNowPlayingSection(
              nowPlaying: _repository.getNowPlaying(),
              isExpanded: _isLessonsExpanded,
              onToggle: _toggleLessons,
            ),
          ],
        ),
      ),
    );
    final panel = FadeSlideIn(
      child: MyCoursePanel(
        selectedTab: _tab,
        onTabSelected: _selectTab,
        child: switch (_tab) {
          MyCourseTab.progress => MyCourseProgressTab(
            chapters: _repository.getChapters(),
          ),
          MyCourseTab.discussion => MyCourseDiscussionTab(
            days: _repository.getMessageDays(),
          ),
          MyCourseTab.courseInfo => MyCourseInfoTab(info: _info),
        },
      ),
    );

    return FigmaTextTheme(
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: overlayStyle.copyWith(statusBarColor: Colors.transparent),
        child: Scaffold(
          // Sits on the bright surface, not the theme's plain surface.
          backgroundColor: theme.colorScheme.surfaceBright,
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const MyCourseStatusBar(),
              Expanded(
                // Under the message bar the page ends above the system
                // navigation inset, which the bar pads for itself; without the
                // bar the panel pads for it.
                child: MediaQuery.removePadding(
                  context: context,
                  removeBottom: isDiscussion,
                  child: ScreenSize.isShort(context)
                      // A short screen (a phone on its side) has no height for
                      // the video above the lessons: the video stays in view
                      // on one side while the lessons and tabs scroll beside it.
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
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
                              HomeContentWidth(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [player, lessons],
                                ),
                              ),
                              panel,
                            ],
                          ),
                        ),
                ),
              ),
              // The message bar grows up from the bottom edge as Discussion
              // opens.
              AnimatedSize(
                duration: SpringCurve.spatialDefault.duration,
                curve: SpringCurve.spatialDefault,
                alignment: AlignmentDirectional.bottomStart,
                child: isDiscussion
                    ? const MyCourseMessageBox()
                    : const SizedBox(width: double.infinity),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
