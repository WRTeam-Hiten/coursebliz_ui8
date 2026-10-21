// ────────────────────────────────────────────────────────────────
// MyCourseData
// The demo content My Course shows for every bought course, taken from the
// Figma design: the player, the Motion Effects chapter's lectures, the
// chapter list and the class chat. MyCourseRepository serves it.
// ────────────────────────────────────────────────────────────────
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/features/my_course/models/my_course_chapter.dart';
import 'package:foxora/features/my_course/models/my_course_chapter_details.dart';
import 'package:foxora/features/my_course/models/my_course_lesson.dart';
import 'package:foxora/features/my_course/models/my_course_message.dart';
import 'package:foxora/features/my_course/models/my_course_message_day.dart';
import 'package:foxora/features/my_course/models/my_course_message_group.dart';
import 'package:foxora/features/my_course/models/my_course_message_part.dart';
import 'package:foxora/features/my_course/models/my_course_now_playing.dart';
import 'package:foxora/features/my_course/models/my_course_player.dart';

abstract final class MyCourseData {
  // The lecture in the player, 7:52 into its 42:18.
  static const MyCoursePlayer player = MyCoursePlayer(
    previewAsset: AppAssets.myCourseVideoPreview,
    position: Duration(minutes: 7, seconds: 52),
    duration: Duration(minutes: 42, seconds: 18),
  );

  // The Motion Effects chapter's six lectures: the one playing, then the five
  // lined up behind it (the Chapter Details sheet lists all six).
  static const MyCourseLesson _playingLesson = MyCourseLesson(
    title: 'Introduction to Motion Effects',
    duration: Duration(minutes: 42, seconds: 18),
  );
  static const List<MyCourseLesson> _upNextLessons = [
    MyCourseLesson(
      title: 'Making Interactive Elements',
      duration: Duration(minutes: 27, seconds: 5),
      isUpNext: true,
    ),
    MyCourseLesson(
      title: 'Glitch Effect',
      duration: Duration(minutes: 16, seconds: 40),
    ),
    MyCourseLesson(
      title: 'Surface Level Interactions',
      duration: Duration(minutes: 23, seconds: 52),
    ),
    MyCourseLesson(
      title: 'Advance Path Tracking',
      duration: Duration(minutes: 31, seconds: 9),
    ),
    MyCourseLesson(
      title: 'Introduction to Hover Effects',
      duration: Duration(minutes: 12, seconds: 47),
    ),
  ];

  static final MyCourseNowPlaying nowPlaying = MyCourseNowPlaying(
    title: _playingLesson.title,
    lessons: _upNextLessons,
  );

  static const List<MyCourseChapter> chapters = [
    MyCourseChapter(
      title: 'Introduction to Haptics',
      lectures: 8,
      assessments: 2,
      status: MyCourseChapterStatus.completed,
    ),
    MyCourseChapter(
      title: 'Motion Effects',
      lectures: 6,
      assessments: 2,
      status: MyCourseChapterStatus.inProgress,
      details: MyCourseChapterDetails(
        lessons: [_playingLesson, ..._upNextLessons],
        assessments: 2,
      ),
    ),
    MyCourseChapter(
      title: 'User Behavior Science',
      lectures: 9,
      assessments: 3,
      status: MyCourseChapterStatus.locked,
    ),
    MyCourseChapter(
      title: 'The Tech Behind the Scenes',
      lectures: 7,
      assessments: 2,
      status: MyCourseChapterStatus.locked,
    ),
  ];

  static const int _instructorDaysAgo = 2;
  static const int _noonHour = 12;
  static const int _instructorMinute = 20;
  static const int _replyMinute = 45;
  static const int _ownMinute = 20;

  /// The class chat, dated back from [now]: the instructor's notice and a
  /// reply two days ago, and the user's own answer today.
  static List<MyCourseMessageDay> messageDays(DateTime now) {
    final earlier = DateTime(now.year, now.month, now.day - _instructorDaysAgo);
    final today = DateTime(now.year, now.month, now.day);

    return [
      MyCourseMessageDay(
        date: earlier,
        groups: [
          MyCourseMessageGroup(
            sender: 'Mark (Instructor)',
            sentAt: earlier.add(
              const Duration(hours: _noonHour, minutes: _instructorMinute),
            ),
            messages: const [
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
                    'Requesting all the students: '
                    'please do not use AI to make your effect concepts',
                  ),
                ],
              ),
            ],
          ),
          MyCourseMessageGroup(
            sender: 'Meera Sam',
            sentAt: earlier.add(
              const Duration(hours: _noonHour, minutes: _replyMinute),
            ),
            messages: const [
              MyCourseMessage(parts: [MyCourseMessagePart('Okay Sir')]),
            ],
          ),
        ],
      ),
      MyCourseMessageDay(
        date: today,
        groups: [
          MyCourseMessageGroup(
            sentAt: today.add(
              const Duration(hours: _noonHour, minutes: _ownMinute),
            ),
            isOwn: true,
            messages: const [
              MyCourseMessage(parts: [MyCourseMessagePart('Yes Sir')]),
            ],
          ),
        ],
      ),
    ];
  }
}
