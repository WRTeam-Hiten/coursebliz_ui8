// ────────────────────────────────────────────────────────────────
// MyCourseRepository
// What My Course shows for a bought course. The lessons, chapters and chat
// are demo data (MyCourseData); the Course Info card's details come from
// CourseDetailsRepository, the same place Course Info reads them. Swapping in
// a real API only changes the method bodies — they keep returning the same
// models.
// ────────────────────────────────────────────────────────────────
import 'package:foxora/core/data/app_delays.dart';
import 'package:foxora/core/data/course_details_repository.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/features/my_course/models/my_course_content.dart';
import 'package:foxora/features/my_course/models/my_course_info.dart';
import 'package:foxora/features/my_course/repositories/my_course_data.dart';

class MyCourseRepository {
  const MyCourseRepository();

  static const CourseDetailsRepository _courseDetails =
      CourseDetailsRepository();

  /// The player, lessons, chapters, chat and Course Info card for the bought
  /// [course], after the network delay (AppDelays.network). Throws when the
  /// content cannot be loaded.
  Future<MyCourseContent> fetchContent(Course course) async {
    // The course's details load alongside the rest, in one wait.
    final (_, details) = await (
      Future<void>.delayed(AppDelays.network),
      _courseDetails.fetchCourseDetails(course),
    ).wait;

    return MyCourseContent(
      player: MyCourseData.player,
      nowPlaying: MyCourseData.nowPlaying,
      chapters: MyCourseData.chapters,
      messageDays: MyCourseData.messageDays(DateTime.now()),
      info: MyCourseInfo(course: course, details: details),
    );
  }
}
