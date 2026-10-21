// ────────────────────────────────────────────────────────────────
// AppBackArrow
// Figma builds the 24px back arrow from two SVG pieces (chevron + shaft),
// each placed by its own offset inside the 24 box. The pieces are exported
// in neutral black, so they are tinted with onSurface to follow the theme.
//
// The pieces use Positioned (left/top), not PositionedDirectional: a
// directional layout would swap the pieces' sides without flipping the
// drawing and break the arrow. The whole arrow is mirrored instead when the
// app reads right to left, so it points toward the start of the line.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_image.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/theme/app_spacing.dart';

/// Figma's 24 back arrow, mirrored in right-to-left layouts.
class AppBackArrow extends StatelessWidget {
  /// Draws the arrow in [color], or onSurface.
  const AppBackArrow({super.key, this.color});

  /// For an arrow that sits on something that does not follow the theme (a
  /// video); null tints with onSurface.
  final Color? color;

  static const double _backChevronLeft = 2.7492;
  static const double _backChevronTop = 5.1804;
  static const double _backShaftLeft = 2.9196;
  static const double _backShaftTop = 11.25;

  @override
  Widget build(BuildContext context) {
    final tint = color ?? Theme.of(context).colorScheme.onSurface;

    return Transform.flip(
      flipX: Directionality.of(context) == TextDirection.rtl,
      child: SizedBox.square(
        dimension: AppIconSize.s24,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: AppBackArrow._backChevronLeft,
              top: AppBackArrow._backChevronTop,
              child: AppImage(
                AppAssets.categoryCoursesBackChevron,
                color: tint,
              ),
            ),
            Positioned(
              left: AppBackArrow._backShaftLeft,
              top: AppBackArrow._backShaftTop,
              child: AppImage(
                AppAssets.categoryCoursesBackShaft,
                color: tint,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
