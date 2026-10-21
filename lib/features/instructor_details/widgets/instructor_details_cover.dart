// ────────────────────────────────────────────────────────────────
// InstructorDetailsCover
// Figma's "Preview Media": the instructor's 16:9 preview image with the round
// white back button over its top corner.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_back_arrow.dart';
import 'package:foxora/commons/widgets/app_icon_button.dart';
import 'package:foxora/commons/widgets/app_image.dart';
import 'package:foxora/commons/widgets/app_tap_target.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/instructor_details/constants/instructor_details_constants.dart';
import 'package:get/get.dart';

class InstructorDetailsCover extends StatelessWidget {
  const InstructorDetailsCover({
    required this.imageAsset,
    required this.height,
    super.key,
  });

  /// The cover image (an AppAssets path).
  final String imageAsset;

  /// The frame's height (the content width at 16:9).
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // The image is laid out in a box taller than the frame and centered
          // in it, so the frame clips whatever of it sticks out, as in Figma.
          ClipRect(
            child: OverflowBox(
              minHeight: 0,
              maxHeight: double.infinity,
              child: AspectRatio(
                aspectRatio: InstructorDetailsConstants.coverImageAspectRatio,
                child: AppImage(imageAsset, fit: BoxFit.contain),
              ),
            ),
          ),
          // Figma's top app bar: 12 above the 40 back button, 16 in.
          PositionedDirectional(
            top: AppSpacing.s3,
            start: AppSpacing.s4,
            child: AppTapTarget(
              child: AppIconButton(
                tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                onPressed: Get.back<void>,
                color: Theme.of(context).colorScheme.surfaceContainerLowest,
                child: const AppBackArrow(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
