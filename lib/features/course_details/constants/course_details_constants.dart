// ────────────────────────────────────────────────────────────────
// Course Details constants
// Geometry and colors that only the Course Details screen uses (the shared
// spacing scale is in core/constants/theme_constants.dart).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/painting.dart';

import '../../../core/constants/app_colors.dart';

class CourseDetailsConstants {
  CourseDetailsConstants._();

  // ── Cover ──
  // The cover is a square the width of the content. The cards start this far
  // above its bottom edge (Figma's Main Container overlaps the Media by 42,
  // and its 16 padding then leaves the first card 26 over the image).
  static const double coverOverlap = 42;

  // ── Cards ──
  // Figma's "Shadow - L" under the white cards and, mirrored, above the
  // bottom bar (blur 42 is already Flutter's blurRadius).
  static const double shadowAlpha = 0.04;
  static const double shadowOffsetY = 8;
  static const double shadowBlur = 42;

  // ── Instructor ──
  static const double instructorImageSize = 52;
  // Figma's name box is 4 short of the info column, so the rating sits that
  // far in from the end.
  static const double instructorRatingEndInset = 4;

  // ── Chapters ──
  static const double chapterStatusIconSize = 24;
  static const double chapterActionPadding = 8;
  static const double connectorHeight = 32;
  static const int connectorBarCount = 5;
  static const double connectorBarWidth = 2;

  // ── Certificate ──
  // Brand tones of the certificate illustration (the Boby mode the app runs
  // on, as the Home header does); the text on it is white whatever the theme.
  static const Color certificateBackground = AppColorsBoby.primary40;
  static const Color certificateSheetBack = AppColorsBoby.primary80;
  static const Color certificateSheetFront = AppColorsBoby.primary90;
  static const Color certificateBadge = AppColorsBoby.primary60;
  static const Color onCertificate = AppColors.neutral100;
  static const double certificateHeight = 220;
  // The envelope front's export, as drawn in Figma's 358 wide card.
  static const double certificateArtWidth = 358;
  static const double certificateArtHeight = 168;
  static const double certificateBackSheetTop = 22;
  static const double certificateBackSheetWidth = 261;
  static const double certificateBackSheetHeight = 129;
  static const double certificateFrontSheetTop = 35;
  static const double certificateFrontSheetWidth = 294;
  static const double certificateFrontSheetHeight = 145;
  // Figma puts the back sheet and the caption at 50% + 0.5, half a pixel past
  // the exact middle (the front sheet, the art and the lock are centered).
  static const double certificateCenterNudge = 0.5;
  static const double certificateLockTop = 64.5;
  static const double certificateTextBottom = 24;
  static const double certificateTextWidth = 215;

  // ── Outcomes ──
  // The tab that is drawn selected in Figma.
  static const int selectedTabIndex = 0;

  // ── Ratings ──
  static const double ratingStarSize = 24;
  static const double ratingBarHeight = 5;
  static const double reviewerAvatarSize = 33;
  // A review this old or older reads "N Month ago" instead of "N Day's ago".
  static const int daysPerMonth = 30;

  // ── Review dots ──
  static const double dotActiveWidth = 24;
  static const double dotIdleWidth = 6;
  static const double dotHeight = 6;
  static const double dotAlpha = 0.8;
}
