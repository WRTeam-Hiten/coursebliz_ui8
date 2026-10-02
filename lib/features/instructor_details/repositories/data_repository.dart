// ────────────────────────────────────────────────────────────────
// InstructorDetailsRepository
// Dummy instructor profile, taken from the Figma design. Swapping in a real
// API only changes this file — the methods keep returning the same models.
// ────────────────────────────────────────────────────────────────
import '../../../core/constants/assets_constants.dart';
import '../../all_instructors/models/all_instructor.dart';
import '../../home/models/home_course.dart';
import '../models/instructor_details.dart';

class InstructorDetailsRepository {
  const InstructorDetailsRepository();

  // The card that was tapped lends its preview image, photo, name and rating;
  // the rest is Figma's profile. The defaults are Figma's own values, for
  // opening the route without a card.
  InstructorDetails getInstructorDetails(AllInstructor? instructor) =>
      InstructorDetails(
        coverAsset:
            instructor?.previewAsset ?? AssetsConstants.allInstructorsPreview2,
        imageAsset: instructor?.imageAsset ?? AssetsConstants.homeInstructor1,
        name: instructor?.name ?? 'Mark Kevinson',
        role: 'Data Analytics and Cyber Security Head IBM and Google',
        rating: instructor?.rating ?? 4.5,
        ratingsCount: 1200,
        courses: const [
          HomeCourse(
            imageAsset: AssetsConstants.homeCourseIllustrations,
            title: 'Basic of Illustrations Design | Crash-Course',
            rating: 4.5,
            durationDays: 12,
            students: 12300,
            price: 39.99,
            originalPrice: 60.99,
          ),
          HomeCourse(
            imageAsset: AssetsConstants.homeCourseFigma,
            title: 'Basic of Figma Design | Crash-Course',
            rating: 4.5,
            durationDays: 12,
            students: 12300,
            price: 39.99,
            originalPrice: 60.99,
          ),
          HomeCourse(
            imageAsset: AssetsConstants.homeCourseLogo,
            title: 'Basic of Logo Design | Crash-Course',
            rating: 4.5,
            durationDays: 12,
            students: 12300,
            price: 39.99,
            originalPrice: 60.99,
          ),
        ],
      );
}
