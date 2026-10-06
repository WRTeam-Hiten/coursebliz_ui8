// ────────────────────────────────────────────────────────────────
// CourseInfoCover
// The course image as a square the width of the content, square-cornered at
// the top where it meets the app bar (the back button is the app bar's own).
// Figma draws the page without an image; this is the one Course Details shows.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../constants/course_info_constants.dart';

class CourseInfoCover extends StatelessWidget {
  const CourseInfoCover({super.key, required this.imageAsset});

  final String imageAsset;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: CourseInfoConstants.coverAspectRatio,
      child: Image.asset(imageAsset, fit: BoxFit.cover),
    );
  }
}
