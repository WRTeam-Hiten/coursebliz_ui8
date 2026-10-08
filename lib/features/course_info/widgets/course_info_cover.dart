// ────────────────────────────────────────────────────────────────
// CourseInfoCover
// The course image as a square the width of the content (shorter on a short
// screen, which crops it), square-cornered at the top where it meets the app
// bar (the back button is the app bar's own).
// Figma draws the page without an image; this is the one Course Details shows.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

class CourseInfoCover extends StatelessWidget {
  const CourseInfoCover({
    super.key,
    required this.imageAsset,
    required this.height,
  });

  final String imageAsset;

  // The frame's height; it is as wide as the content.
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: Image.asset(imageAsset, fit: BoxFit.cover),
    );
  }
}
