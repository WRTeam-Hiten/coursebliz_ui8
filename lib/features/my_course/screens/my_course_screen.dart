// ────────────────────────────────────────────────────────────────
// MyCourseScreen
// What a finished payment opens: the status-bar strip (which stays put),
// then a scrolling page of the video player, like/share/note actions, the
// playing lesson with its lesson list, and the tabbed chapter progress panel,
// all on the bright surface.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../commons/widgets/fade_slide_in.dart';
import '../../../commons/widgets/figma_text_theme.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_content_width.dart';
import '../repositories/data_repository.dart';
import '../widgets/my_course_actions_row.dart';
import '../widgets/my_course_hairline.dart';
import '../widgets/my_course_now_playing_section.dart';
import '../widgets/my_course_player_view.dart';
import '../widgets/my_course_progress_panel.dart';
import '../widgets/my_course_status_bar.dart';

class MyCourseScreen extends StatelessWidget {
  const MyCourseScreen({super.key});

  static const MyCourseRepository _repository = MyCourseRepository();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Dark status bar icons over the bright strip (light ones in dark mode,
    // where that strip is dark).
    final overlayStyle = theme.brightness == Brightness.dark
        ? SystemUiOverlayStyle.light
        : SystemUiOverlayStyle.dark;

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
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      HomeContentWidth(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            MyCoursePlayerView(player: _repository.getPlayer()),
                            FadeSlideIn(
                              child: Padding(
                                padding: const EdgeInsetsDirectional.all(
                                  ThemeConstants.spacing16,
                                ),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  spacing: ThemeConstants.spacing16,
                                  children: [
                                    const MyCourseActionsRow(),
                                    const MyCourseHairline(),
                                    MyCourseNowPlayingSection(
                                      nowPlaying: _repository.getNowPlaying(),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      FadeSlideIn(
                        child: MyCourseProgressPanel(
                          chapters: _repository.getChapters(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
