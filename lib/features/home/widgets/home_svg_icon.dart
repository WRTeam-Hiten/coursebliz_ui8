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
  const HomeSvgIcon(this.asset, {super.key, required this.size});

  final String asset;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SvgPicture.asset(
      asset,
      width: size,
      height: size,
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
      }),
    );
  }
}

// Colors not in the map (e.g. the amber rating star) are kept as exported.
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

  @override
  int get hashCode => Object.hashAll(substitutions.entries);
}
