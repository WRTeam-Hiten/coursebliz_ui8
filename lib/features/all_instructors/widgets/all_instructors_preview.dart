// ────────────────────────────────────────────────────────────────
// AllInstructorsPreview
// Figma's "Preview Media": a 16:9 rounded frame holding the preview image
// under a 32% dark scrim, with a round play button in the middle.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/all_instructors_constants.dart';

class AllInstructorsPreview extends StatelessWidget {
  const AllInstructorsPreview({super.key, required this.asset});

  final String asset;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ClipRRect(
      borderRadius: BorderRadius.circular(ThemeConstants.radius14),
      child: AspectRatio(
        aspectRatio: AllInstructorsConstants.previewAspectRatio,
        child: ColoredBox(
          color: colorScheme.surfaceContainer,
          child: Stack(
            fit: StackFit.expand,
            children: [
              // The image is taller than the frame and centered in it, so the
              // frame clips its top and bottom, as in Figma.
              OverflowBox(
                minHeight: 0,
                maxHeight: double.infinity,
                child: AspectRatio(
                  aspectRatio: AllInstructorsConstants.previewImageAspectRatio,
                  child: Image.asset(asset, fit: BoxFit.cover),
                ),
              ),
              ColoredBox(
                color: colorScheme.scrim.withValues(
                  alpha: AllInstructorsConstants.previewScrimAlpha,
                ),
              ),
              const Center(child: _PlayButton()),
            ],
          ),
        ),
      ),
    );
  }
}

// Figma gives the button a 16 backdrop blur, but its fill (surface-bright) is
// fully opaque, so the blur could never show and is left out.
class _PlayButton extends StatelessWidget {
  const _PlayButton();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Theme.of(context).colorScheme.surfaceBright,
      ),
      child: const Padding(
        padding: EdgeInsetsDirectional.all(ThemeConstants.spacing8),
        child: HomeSvgIcon(
          AssetsConstants.allInstructorsPlay,
          size: ThemeConstants.iconSize24,
        ),
      ),
    );
  }
}
