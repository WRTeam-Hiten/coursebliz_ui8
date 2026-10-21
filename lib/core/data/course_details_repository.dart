// ────────────────────────────────────────────────────────────────
// CourseDetailsRepository
// The full details behind a course card (cover, description, instructor,
// chapters, outcomes, requirements, ratings and reviews), shared by Course
// Details, Course Info and My Course's info tab. The data is
// CourseDetailsData; swapping in a real API only changes this file — the
// methods keep returning the same model.
//
// fetchCourseDetails waits the simulated network latency (AppDelays.network)
// before it answers, like a real request would.
// ────────────────────────────────────────────────────────────────
import 'package:foxora/core/data/app_delays.dart';
import 'package:foxora/core/data/course_details_data.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/core/data/models/course_details.dart';

class CourseDetailsRepository {
  const CourseDetailsRepository();

  /// The details of [course] (null: the featured demo course's), after the
  /// network delay.
  Future<CourseDetails> fetchCourseDetails(Course? course) async {
    await Future<void>.delayed(AppDelays.network);
    return _getCourseDetails(course);
  }

  /// The details of [course], at once. A course with its own entry gets it;
  /// any other (the Featured and course list cards a user can still buy) gets
  /// the default content under its own image, title, rating and prices, so it
  /// stays the course that was tapped. Null gets the default course's
  /// details.
  CourseDetails _getCourseDetails(Course? course) {
    final known = CourseDetailsData.courses[course?.id];
    if (known != null) return known;

    final fallback =
        CourseDetailsData.courses[CourseDetailsData.defaultCourseId]!;
    return course == null ? fallback : fallback.forCourse(course);
  }
}
