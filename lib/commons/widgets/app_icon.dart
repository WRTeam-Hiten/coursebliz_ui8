// ────────────────────────────────────────────────────────────────
// AppIcon
// Figma's exported SVGs carry the Default (violet) brand's and the
// light-mode neutrals' resolved colors, so each one is swapped for the
// ColorScheme role it came from — the icon then follows brand and theme.
// Icons that point along the reading direction (forward arrows, send, the
// slide-to-pay thumb) are mirrored when the app reads right to left.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/theme/app_svg_colors.dart';

/// A Figma SVG icon whose exported colors follow the theme and brand.
class AppIcon extends StatelessWidget {
  /// Draws [asset] at [size].
  const AppIcon(
    this.asset, {
    required this.size,
    super.key,
    this.height,
    this.color,
    this.recolor,
  });

  /// The SVG asset path.
  final String asset;

  /// The icon's width (and height, unless [height] is set).
  final double size;

  /// Only for icons that are not square (their `size` is then the width).
  final double? height;

  /// Draws a stroke-only icon in this color whatever it was exported in, so one
  /// asset serves a design that shows the same shape in two colors. Null keeps
  /// the exported colors, mapped to the theme.
  final Color? color;

  /// Swaps colors baked into the asset (exported color -> drawn color) for
  /// illustrations that two frames draw with a different accent. Applied over
  /// the theme mapping below; null changes nothing.
  final Map<Color, Color>? recolor;

  // The icons drawn pointing toward the end of a line.
  static const Set<String> _directionalAssets = {
    AppAssets.homeArrowRight,
    AppAssets.homeArrowRightDark,
    AppAssets.homeStartLearningArrow,
    AppAssets.myCourseArrowRight,
    AppAssets.myCourseSend,
    AppAssets.checkoutSlideIndicator,
  };

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final tint = color;

    return SvgPicture.asset(
      asset,
      width: size,
      height: height ?? size,
      matchTextDirection: _directionalAssets.contains(asset),
      colorFilter: tint == null
          ? null
          : ColorFilter.mode(tint, BlendMode.srcIn),
      colorMapper: _FigmaColorMapper({
        ...AppSvgColors.themeMap(colorScheme),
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
