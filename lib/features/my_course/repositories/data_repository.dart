// ────────────────────────────────────────────────────────────────
// MyCourseRepository
// Dummy My Course data, taken from the Figma design. Swapping in a real API
// only changes this file — the methods keep returning the same models.
// ────────────────────────────────────────────────────────────────
import '../../../core/constants/assets_constants.dart';
import '../models/my_course_chapter.dart';
import '../models/my_course_lesson.dart';
import '../models/my_course_now_playing.dart';
import '../models/my_course_player.dart';

class MyCourseRepository {
  const MyCourseRepository();

  // Figma fills 44 of the 237 wide timeline.
  MyCoursePlayer getPlayer() => const MyCoursePlayer(
    previewAsset: AssetsConstants.myCourseVideoPreview,
    position: '11:02:00',
    duration: '01:23:33',
    progress: 44 / 237,
  );

  MyCourseNowPlaying getNowPlaying() => const MyCourseNowPlaying(
    title: 'Introduction to Motion Effects',
    lessons: [
      MyCourseLesson(
        title: 'Making Interactive Elemetns',
        duration: '00:49:13',
        isUpNext: true,
      ),
      MyCourseLesson(title: 'Glitch effect', duration: '01:30:13'),
      MyCourseLesson(title: 'Surface level Interactions', duration: '00:20:13'),
      MyCourseLesson(title: 'Advance Path Tracking', duration: '00:20:13'),
      MyCourseLesson(
        title: 'Introduction to Hell Effects',
        duration: '00:20:13',
      ),
    ],
  );

  List<MyCourseChapter> getChapters() => const [
    MyCourseChapter(
      title: 'Introduction to Haptics',
      lectures: 12,
      assessments: 3,
      status: MyCourseChapterStatus.completed,
    ),
    MyCourseChapter(
      title: 'Motion Effects',
      lectures: 12,
      assessments: 3,
      status: MyCourseChapterStatus.inProgress,
    ),
    MyCourseChapter(
      title: 'User Behavior Science',
      lectures: 12,
      assessments: 3,
      status: MyCourseChapterStatus.locked,
    ),
    MyCourseChapter(
      title: 'The Tech Behind the scenee',
      lectures: 12,
      assessments: 3,
      status: MyCourseChapterStatus.locked,
    ),
  ];
}
