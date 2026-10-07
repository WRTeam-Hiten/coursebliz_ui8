// ────────────────────────────────────────────────────────────────
// MyCourseRepository
// Dummy My Course data, taken from the Figma design. Swapping in a real API
// only changes this file — the methods keep returning the same models.
// ────────────────────────────────────────────────────────────────
import '../../../core/constants/assets_constants.dart';
import '../../course_details/repositories/data_repository.dart';
import '../../home/models/home_course.dart';
import '../models/my_course_chapter.dart';
import '../models/my_course_chapter_details.dart';
import '../models/my_course_info.dart';
import '../models/my_course_lesson.dart';
import '../models/my_course_message.dart';
import '../models/my_course_message_day.dart';
import '../models/my_course_message_group.dart';
import '../models/my_course_message_part.dart';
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

  // The Motion Effects chapter's six lectures: the one playing, then the five
  // lined up behind it (the Chapter Details sheet lists all six).
  static const MyCourseLesson _playingLesson = MyCourseLesson(
    title: 'Introduction to Motion Effects',
    duration: '01:20:13',
  );
  static const List<MyCourseLesson> _upNextLessons = [
    MyCourseLesson(
      title: 'Making Interactive Elemetns',
      duration: '00:49:13',
      isUpNext: true,
    ),
    MyCourseLesson(title: 'Glitch effect', duration: '01:30:13'),
    MyCourseLesson(title: 'Surface level Interactions', duration: '00:20:13'),
    MyCourseLesson(title: 'Advance Path Tracking', duration: '00:20:13'),
    MyCourseLesson(title: 'Introduction to Hell Effects', duration: '00:20:13'),
  ];

  MyCourseNowPlaying getNowPlaying() => MyCourseNowPlaying(
    title: _playingLesson.title,
    lessons: _upNextLessons,
  );

  // The course Figma draws on the Course Info tab, for opening My Course
  // without the course that was bought.
  static const HomeCourse _defaultCourse = HomeCourse(
    imageAsset: AssetsConstants.homeCourseIllustrations,
    title: 'Basic of Illustrations Design | Crash-Course',
    rating: 4.5,
    durationDays: 12,
    students: 12300,
    price: 39.99,
    originalPrice: 60.99,
  );

  static const CourseDetailsRepository _courseDetails =
      CourseDetailsRepository();

  // The Course Info tab's card for the course that was bought: its details
  // come from the same place Course Info reads them, and the days and students
  // from the course card it was bought on.
  MyCourseInfo getInfo(HomeCourse? course) {
    final purchased = course ?? _defaultCourse;

    return MyCourseInfo(
      details: _courseDetails.getCourseDetails(purchased),
      durationDays: purchased.durationDays,
      students: purchased.students,
    );
  }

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
      details: MyCourseChapterDetails(
        lessons: [_playingLesson, ..._upNextLessons],
        assessments: 1,
      ),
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

  List<MyCourseMessageDay> getMessageDays() => const [
    MyCourseMessageDay(
      label: '2 Days Ago',
      groups: [
        MyCourseMessageGroup(
          sender: 'Dynel (Instructor)',
          time: '12:20 PM',
          messages: [
            MyCourseMessage(
              parts: [
                MyCourseMessagePart('Hello,'),
                MyCourseMessagePart('@All', isMention: true),
                MyCourseMessagePart('Good Morning'),
              ],
            ),
            MyCourseMessage(
              parts: [
                MyCourseMessagePart(
                  'Requesting all the students '
                  'Please Do not use AI for making effect cornets',
                ),
              ],
            ),
          ],
        ),
        MyCourseMessageGroup(
          sender: 'Meera Sam',
          time: '12:45 PM',
          messages: [
            MyCourseMessage(parts: [MyCourseMessagePart('Okay Sir')]),
          ],
        ),
      ],
    ),
    MyCourseMessageDay(
      label: 'Today',
      isToday: true,
      groups: [
        MyCourseMessageGroup(
          time: '12:20 PM',
          isOwn: true,
          messages: [
            MyCourseMessage(parts: [MyCourseMessagePart('Yes Sir')]),
          ],
        ),
      ],
    ),
  ];
}
