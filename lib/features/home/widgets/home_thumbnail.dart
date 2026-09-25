// ────────────────────────────────────────────────────────────────
// HomeThumbnail
// Square course image with Figma's 12 corner radius (8 on the instructor
// photos, via `radius`); `bordered` adds the 1px surface-colored edge the
// featured cards draw around it.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../core/constants/theme_constants.dart';

class HomeThumbnail extends StatelessWidget {
  const HomeThumbnail({
    super.key,
    required this.asset,
    required this.size,
    this.bordered = false,
    this.radius = ThemeConstants.radius12,
  });

  final String asset;
  final double size;
  final bool bordered;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(radius);
    final image = ClipRRect(
      borderRadius: borderRadius,
      child: Image.asset(asset, width: size, height: size, fit: BoxFit.cover),
    );
    if (!bordered) return image;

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
