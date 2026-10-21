// ────────────────────────────────────────────────────────────────
// AppThumbnail
// Square course image with Figma's 12 corner radius (8 on the instructor
// photos, via `radius`). AppThumbnail.bordered adds the 1px surface-colored
// edge the featured and recommended cards draw over it.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_image.dart';
import 'package:foxora/core/theme/app_spacing.dart';

enum _AppThumbnailVariant { plain, bordered }

/// A square, rounded, cover-fit image.
class AppThumbnail extends StatelessWidget {
  /// The image alone.
  const AppThumbnail({
    required this.asset,
    required this.size,
    super.key,
    this.radius = AppRadius.md,
  }) : _variant = _AppThumbnailVariant.plain;

  /// The image under a 1px surface-colored edge.
  const AppThumbnail.bordered({
    required this.asset,
    required this.size,
    super.key,
    this.radius = AppRadius.md,
  }) : _variant = _AppThumbnailVariant.bordered;

  /// The image's asset path.
  final String asset;

  /// The side of the square.
  final double size;

  /// The corner radius.
  final double radius;

  final _AppThumbnailVariant _variant;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(radius);
    final image = ClipRRect(
      borderRadius: borderRadius,
      child: AppImage(asset, width: size, height: size, fit: BoxFit.cover),
    );
    if (_variant == _AppThumbnailVariant.plain) return image;

    return DecoratedBox(
      position: DecorationPosition.foreground,
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        border: Border.all(color: Theme.of(context).colorScheme.surface),
      ),
      child: image,
    );
  }
}
