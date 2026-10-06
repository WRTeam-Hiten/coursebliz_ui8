// ────────────────────────────────────────────────────────────────
// CourseDetailsCertificate
// Figma's "Certificate Preview": a dark brand panel with two stacked sheets,
// a brand-colored envelope front with a lock on its notch, and the
// "This Course Certify you as" heading over the certificate badge.
//
// Its colors are brand tones of the illustration, and the heading is white,
// whatever the theme.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/course_details_constants.dart';

class CourseDetailsCertificate extends StatelessWidget {
  const CourseDetailsCertificate({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(ThemeConstants.radius16),
      child: ColoredBox(
        color: CourseDetailsConstants.certificateBackground,
        child: SizedBox(
          height: CourseDetailsConstants.certificateHeight,
          child: Stack(
            children: [
              const _Sheet(
                top: CourseDetailsConstants.certificateBackSheetTop,
                width: CourseDetailsConstants.certificateBackSheetWidth,
                height: CourseDetailsConstants.certificateBackSheetHeight,
                color: CourseDetailsConstants.certificateSheetBack,
                nudge: CourseDetailsConstants.certificateCenterNudge,
              ),
              const _Sheet(
                top: CourseDetailsConstants.certificateFrontSheetTop,
                width: CourseDetailsConstants.certificateFrontSheetWidth,
                height: CourseDetailsConstants.certificateFrontSheetHeight,
                color: CourseDetailsConstants.certificateSheetFront,
              ),
              const _EnvelopeFront(),
              _Caption(title: title),
              const _Lock(),
            ],
          ),
        ),
      ),
    );
  }
}

// A rounded sheet centered at `top`, `nudge` past the exact middle (toward the
// end side).
class _Sheet extends StatelessWidget {
  const _Sheet({
    required this.top,
    required this.width,
    required this.height,
    required this.color,
    this.nudge = 0,
  });

  final double top;
  final double width;
  final double height;
  final Color color;
  final double nudge;

  @override
  Widget build(BuildContext context) {
    return PositionedDirectional(
      top: top,
      start: nudge,
      end: -nudge,
      child: Center(
        child: SizedBox(
          width: width,
          height: height,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(ThemeConstants.radius12),
            ),
          ),
        ),
      ),
    );
  }
}

// The envelope front runs the card's whole width at the bottom; the export
// stretches (preserveAspectRatio none), so it follows a wider card.
class _EnvelopeFront extends StatelessWidget {
  const _EnvelopeFront();

  @override
  Widget build(BuildContext context) {
    return const Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      height: CourseDetailsConstants.certificateArtHeight,
      child: FittedBox(
        fit: BoxFit.fill,
        child: HomeSvgIcon(
          AssetsConstants.courseDetailsCertificate,
          size: CourseDetailsConstants.certificateArtWidth,
          height: CourseDetailsConstants.certificateArtHeight,
        ),
      ),
    );
  }
}

class _Caption extends StatelessWidget {
  const _Caption({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    // Figma sets the caption half a pixel past the middle, like the back sheet.
    return PositionedDirectional(
      bottom: CourseDetailsConstants.certificateTextBottom,
      start: CourseDetailsConstants.certificateCenterNudge,
      end: -CourseDetailsConstants.certificateCenterNudge,
      child: Center(
        child: SizedBox(
          width: CourseDetailsConstants.certificateTextWidth,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: ThemeConstants.spacing6,
            children: [
              Text(
                LabelKeys.courseDetailsCertificateHeading.tr,
                textAlign: TextAlign.center,
                style: textTheme.titleLarge?.copyWith(
                  color: CourseDetailsConstants.onCertificate,
                ),
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  color: CourseDetailsConstants.certificateBadge,
                  borderRadius: BorderRadius.circular(ThemeConstants.radius6),
                ),
                child: Padding(
                  padding: const EdgeInsetsDirectional.symmetric(
                    horizontal: ThemeConstants.spacing12,
                    vertical: ThemeConstants.spacing6,
                  ),
                  // A long certificate title scales down instead of
                  // overflowing the badge.
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      title,
                      maxLines: 1,
                      style: textTheme.labelMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onPrimary,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Lock extends StatelessWidget {
  const _Lock();

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: CourseDetailsConstants.certificateLockTop,
      left: 0,
      right: 0,
      child: Center(
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainerLowest,
            shape: BoxShape.circle,
          ),
          child: const Padding(
            padding: EdgeInsetsDirectional.all(ThemeConstants.spacing8),
            child: HomeSvgIcon(
              AssetsConstants.myCourseLock,
              size: ThemeConstants.iconSize18,
            ),
          ),
        ),
      ),
    );
  }
}
