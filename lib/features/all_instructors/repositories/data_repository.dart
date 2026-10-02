// ────────────────────────────────────────────────────────────────
// AllInstructorsRepository
// Dummy instructor data, taken from the Figma design. Swapping in a real API
// only changes this file — the methods keep returning the same models.
// ────────────────────────────────────────────────────────────────
import '../../../core/constants/assets_constants.dart';
import '../models/all_instructor.dart';

class AllInstructorsRepository {
  const AllInstructorsRepository();

  // Figma's two cards carry the same name, role and copy; only the preview
  // and the profile photo differ.
  List<AllInstructor> getInstructors() => const [
    AllInstructor(
      previewAsset: AssetsConstants.allInstructorsPreview1,
      imageAsset: AssetsConstants.homeInstructor1,
      name: 'Mark Kevinson',
      role: 'Data Analytics and Cyber Security Head',
      about:
          'The Ultimate Course for Figma Advance understanding of Designers to understand the core design engineering and phycology fundamentals',
      rating: 4.5,
      courses: 18,
      students: 3000,
    ),
    AllInstructor(
      previewAsset: AssetsConstants.allInstructorsPreview2,
      imageAsset: AssetsConstants.homeInstructor2,
      name: 'Mark Kevinson',
      role: 'Data Analytics and Cyber Security Head',
      about:
          'The Ultimate Course for Figma Advance understanding of Designers to understand the core design engineering and phycology fundamentals',
      rating: 4.5,
      courses: 18,
      students: 3000,
    ),
  ];
}
