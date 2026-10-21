// ────────────────────────────────────────────────────────────────
// CourseDetailsCover
// Figma's "Media": the course image, a square on a tall screen (a short
// screen, a phone on its side, gets a shorter frame, which crops the image).
// Variants:
//   default — rounded top corners and the round white back button over the
//             top start corner (Course Details, which has no top bar).
//   .plain  — square corners where it meets the top bar, no back button
//             (Course Info, whose top bar has the back button).
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_back_arrow.dart';
import 'package:foxora/commons/widgets/app_icon_button.dart';
import 'package:foxora/commons/widgets/app_image.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:get/get.dart';

enum _CourseDetailsCoverVariant { withBack, plain }

class CourseDetailsCover extends StatelessWidget {
  const CourseDetailsCover({
    required this.imageAsset,
    required this.height,
    super.key,
  }) : _variant = _CourseDetailsCoverVariant.withBack;

  const CourseDetailsCover.plain({
    required this.imageAsset,
    required this.height,
    super.key,
  }) : _variant = _CourseDetailsCoverVariant.plain;

  final String imageAsset;

  // The frame's height; it is as wide as the content.
  final double height;

  final _CourseDetailsCoverVariant _variant;

  @override
  Widget build(BuildContext context) {
    final image = AppImage(imageAsset, fit: BoxFit.cover);

    return SizedBox(
      width: double.infinity,
      height: height,
      child: switch (_variant) {
        _CourseDetailsCoverVariant.plain => image,
        _CourseDetailsCoverVariant.withBack => Stack(
          fit: StackFit.expand,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(AppRadius.xxl),
              ),
              child: image,
            ),
            PositionedDirectional(
              top: AppSpacing.s3,
              start: AppSpacing.s4,
              child: AppIconButton(
                tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                onPressed: Get.back<void>,
                color: Theme.of(context).colorScheme.surfaceContainerLowest,
                child: const AppBackArrow(),
              ),
            ),
          ],
        ),
      },
    );
  }
}
