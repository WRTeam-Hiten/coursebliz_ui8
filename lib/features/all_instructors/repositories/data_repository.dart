// ────────────────────────────────────────────────────────────────
// AllInstructorsRepository
// Demo instructor data, taken from the Figma design. Swapping in a real API
// only changes this file; the method keeps returning the same models.
// ────────────────────────────────────────────────────────────────
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/data/app_delays.dart';
import 'package:foxora/core/data/models/instructor_summary.dart';

class AllInstructorsRepository {
  const AllInstructorsRepository();

  /// Every instructor card, in display order (the same people and numbers
  /// as Home's Top Instructors), after the network delay (AppDelays.network).
  /// A real API throws when the list cannot be loaded.
  Future<List<InstructorSummary>> fetchInstructors() async {
    await Future<void>.delayed(AppDelays.network);
    return _instructors;
  }

  static const List<InstructorSummary> _instructors = [
    InstructorSummary(
      previewAsset: AppAssets.allInstructorsPreview1,
      imageAsset: AppAssets.homeInstructor1,
      name: 'Mark Kevinson',
      role: 'Data Analytics and Cyber Security Head',
      about:
          'Teaches Figma and UX the way product teams use them, from the core design engineering to the psychology behind every screen',
      rating: 4.7,
      courses: 18,
      students: 3240,
    ),
    InstructorSummary(
      previewAsset: AppAssets.allInstructorsPreview2,
      imageAsset: AppAssets.homeInstructor2,
      name: 'Dr. Smith Johnsen',
      role: 'Bio Tech & Mechanical Engineer',
      about:
          'Turns years of lab and studio work into friendly courses on illustration, graphics and logo design for complete beginners',
      rating: 4.5,
      courses: 11,
      students: 1870,
    ),
  ];
}
