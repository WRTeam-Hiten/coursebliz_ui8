// ────────────────────────────────────────────────────────────────
// HomeThumbnail
// Square course image with Figma's 12 corner radius; `bordered` adds the
// 1px surface-colored edge the featured cards draw around it.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../core/constants/theme_constants.dart';

class HomeThumbnail extends StatelessWidget {
  const HomeThumbnail({
    super.key,
    required this.asset,
    required this.size,
    this.bordered = false,
  });

  final String asset;
  final double size;
  final bool bordered;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(ThemeConstants.radius12);
    final image = ClipRRect(
      borderRadius: radius,
      child: Image.asset(asset, width: size, height: size, fit: BoxFit.cover),
    );
    if (!bordered) return image;

    return DecoratedBox(
      position: DecorationPosition.foreground,
      decoration: BoxDecoration(
        borderRadius: radius,
        border: Border.all(color: Theme.of(context).colorScheme.surface),
      ),
      child: image,
    );
  }
}
