// ────────────────────────────────────────────────────────────────
// HomeSvgIcon
// Figma's exported SVGs carry the Default (violet) brand's and the
// light-mode neutrals' resolved colors, so each one is swapped for the
// ColorScheme role it came from — the icon then follows brand and theme.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/constants/app_colors.dart';

class HomeSvgIcon extends StatelessWidget {
  const HomeSvgIcon(
    this.asset, {
    super.key,
    required this.size,
    this.height,
    this.color,
    this.recolor,
  });

  final String asset;
  final double size;

  // Only for icons that are not square (their `size` is then the width).
  final double? height;

  // Draws a stroke-only icon in this color whatever it was exported in, so one
  // asset serves a design that shows the same shape in two colors. Null keeps
  // the exported colors, mapped to the theme.
  final Color? color;

  // Swaps colors baked into the asset (exported color -> drawn color) for
  // illustrations that two frames draw with a different accent. Applied over
  // the theme mapping below; null changes nothing.
  final Map<Color, Color>? recolor;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final tint = color;

    return SvgPicture.asset(
      asset,
      width: size,
      height: height ?? size,
      colorFilter: tint == null
          ? null
          : ColorFilter.mode(tint, BlendMode.srcIn),
      colorMapper: _FigmaColorMapper({
        AppColorsDefault.primary50: colorScheme.primary,
        AppColorsBoby.primary50: colorScheme.primary,
        AppColorsDefault.primary90: colorScheme.onPrimary,
        AppColorsBoby.primary90: colorScheme.primaryContainer,
        AppColorsDefault.secondary60: AppColorsBoby.secondary60,
        AppColors.neutral10: colorScheme.onSurface,
        AppColors.neutral60: colorScheme.onSurfaceVariant,
        AppColors.neutral70: colorScheme.surfaceContainerHigh,
        AppColors.neutral80: colorScheme.outlineVariant,
        AppColors.neutral90: colorScheme.surfaceContainerLow,
        ...?recolor,
      }),
    );
  }
}

// Colors not in the map (e.g. the amber rating star) are kept as exported.
//
// flutter_svg keys its parsed-picture cache on this mapper, so it needs a
// real value hashCode: every build makes a new instance, and one whose hash
// changed per instance would add a fresh cache entry each time an icon is
// mounted (scrolling a ListView does that constantly) until the 100-entry
// cache overflows and asserts.
@immutable
class _FigmaColorMapper extends ColorMapper {
  const _FigmaColorMapper(this.substitutions);

  final Map<Color, Color> substitutions;

  @override
  Color substitute(
    String? id,
    String elementName,
    String attributeName,
    Color color,
  ) {
    return substitutions[color] ?? color;
  }

  @override
  bool operator ==(Object other) =>
      other is _FigmaColorMapper &&
      mapEquals(other.substitutions, substitutions);

  // Hashes each key/value pair, not the MapEntry objects: `entries` builds
  // new ones on every call and MapEntry hashes by identity.
  @override
  int get hashCode => Object.hashAllUnordered([
    for (final entry in substitutions.entries)
      Object.hash(entry.key, entry.value),
  ]);
}
