// ────────────────────────────────────────────────────────────────
// InstructorDetailsRepository
// Instructor profiles, shared by Instructor Details and Ratings & Reviews. The
// card that was tapped gives the name, photo, rating and counts; the rest of
// each profile is InstructorDetailsData, and the instructor's courses come
// from the shared course catalogue (CourseCatalogRepository). Swapping in a
// real API only changes this file — the methods keep returning the same
// models.
//
// The `fetch…` methods wait the simulated network latency (AppDelays.network)
// before they answer, like a real request would.
// ────────────────────────────────────────────────────────────────
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/data/app_delays.dart';
import 'package:foxora/core/data/course_catalog_repository.dart';
import 'package:foxora/core/data/instructor_details_data.dart';
import 'package:foxora/core/data/models/instructor.dart';
import 'package:foxora/core/data/models/instructor_details.dart';
import 'package:foxora/core/data/models/instructor_summary.dart';

class InstructorDetailsRepository {
  const InstructorDetailsRepository();

  static const CourseCatalogRepository _catalog = CourseCatalogRepository();

  /// The profile of the instructor on an All Instructors card (null: the
  /// Figma profile), after the network delay.
  Future<InstructorDetails> fetchInstructorDetails(
    InstructorSummary? instructor,
  ) async {
    await Future<void>.delayed(AppDelays.network);
    return _getInstructorDetails(instructor);
  }

  /// The profile of the instructor on a Home or Course Details card, after
  /// the network delay.
  Future<InstructorDetails> fetchInstructorDetailsFor(
    Instructor instructor,
  ) async {
    await Future<void>.delayed(AppDelays.network);
    return _getInstructorDetailsFor(instructor);
  }

  /// The profile of the instructor on an All Instructors card, at once. The
  /// defaults (Figma's profile) are for opening the route without a card.
  InstructorDetails _getInstructorDetails(InstructorSummary? instructor) =>
      _details(
        coverAsset:
            instructor?.previewAsset ?? AppAssets.allInstructorsPreview2,
        imageAsset: instructor?.imageAsset ?? AppAssets.homeInstructor1,
        name: instructor?.name ?? InstructorDetailsData.defaultName,
        rating: instructor?.rating ?? 4.7,
        coursesCount: instructor?.courses ?? 18,
        studentsCount: instructor?.students ?? 3240,
      );

  /// The profile of the instructor on a Home or Course Details card, at once.
  /// Those cards have no preview image of their own, so the profile opens on
  /// Figma's.
  InstructorDetails _getInstructorDetailsFor(Instructor instructor) => _details(
    coverAsset: AppAssets.allInstructorsPreview2,
    imageAsset: instructor.imageAsset,
    name: instructor.name,
    rating: instructor.rating,
    coursesCount: instructor.courses,
    studentsCount: instructor.students,
  );

  InstructorDetails _details({
    required String coverAsset,
    required String imageAsset,
    required String name,
    required double rating,
    required int coursesCount,
    required int studentsCount,
  }) {
    const profiles = InstructorDetailsData.profiles;
    final profile =
        profiles[name] ?? profiles[InstructorDetailsData.defaultName]!;

    return InstructorDetails(
      coverAsset: coverAsset,
      imageAsset: imageAsset,
      name: name,
      role: profile.role,
      rating: rating,
      ratingsCount: profile.ratingsCount,
      courses: _catalog.getCoursesByIds(profile.courseIds),
      coursesCount: coursesCount,
      studentsCount: studentsCount,
      about: profile.about,
      skills: profile.skills,
      reviewsCount: profile.reviewsCount,
      ratingBars: profile.ratingBars,
      reviews: profile.reviews,
    );
  }
}
