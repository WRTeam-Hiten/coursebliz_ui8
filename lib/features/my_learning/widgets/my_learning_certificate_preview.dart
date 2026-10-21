// ────────────────────────────────────────────────────────────────
// MyLearningCertificatePreview
// Figma's "Content Background" at the top of the certificate dialog: the
// certificate on white, 16 round, with the image set a touch larger than its
// frame and clipped by it.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_image.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/my_learning/constants/my_learning_constants.dart';

class MyLearningCertificatePreview extends StatelessWidget {
  const MyLearningCertificatePreview({super.key});

  @override
  Widget build(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surfaceContainerLowest;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          child: AspectRatio(
            aspectRatio: MyLearningConstants.certificateAspectRatio,
            child: ColoredBox(
              color: surface,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return Stack(
                    children: [
                      PositionedDirectional(
                        start:
                            constraints.maxWidth *
                            MyLearningConstants.certificateImageStartFactor,
                        top: 0,
                        width:
                            constraints.maxWidth *
                            MyLearningConstants.certificateImageWidthFactor,
                        height:
                            constraints.maxHeight *
                            MyLearningConstants.certificateImageHeightFactor,
                        child: const AppImage(
                          AppAssets.myLearningCertificate,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
        // The seam falls between two device pixels, and two anti-aliased edges
        // meeting there would let the scrim show through as a hairline (and
        // fill in the dashed line's gaps). A strip of the same white across
        // the straight part of the seam, under the dashed line, covers it.
        PositionedDirectional(
          start: AppRadius.lg,
          end: AppRadius.lg,
          bottom: -MyLearningConstants.certificateSeamOverlap,
          height: 2 * MyLearningConstants.certificateSeamOverlap,
          child: ColoredBox(color: surface),
        ),
      ],
    );
  }
}
