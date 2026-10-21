// ────────────────────────────────────────────────────────────────
// SVG color mapping
// Figma's exported SVGs carry the Default (violet) brand's and the light-mode
// neutrals' resolved colors. AppIcon swaps each one for the ColorScheme role
// it came from, so an icon follows brand and theme. The exported colors are
// named here so a widget can recolor one of them without reading the palette.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/core/theme/app_palette.dart';

abstract final class AppSvgColors {
  /// The Default brand's Primary 90 as exported (an icon's light fill).
  static const Color exportedPrimary90 = AppPaletteDefault.primary90;

  /// The amber Warning 50 as exported (illustration accents).
  static const Color exportedWarning50 = AppPalette.warning50;

  /// Exported color → drawn color, for [colorScheme].
  static Map<Color, Color> themeMap(ColorScheme colorScheme) => {
    AppPaletteDefault.primary50: colorScheme.primary,
    AppPaletteBoby.primary50: colorScheme.primary,
    AppPaletteDefault.primary90: colorScheme.onPrimary,
    AppPaletteBoby.primary90: colorScheme.primaryContainer,
    AppPaletteDefault.secondary60: AppPaletteBoby.secondary60,
    AppPalette.neutral10: colorScheme.onSurface,
    AppPalette.neutral60: colorScheme.onSurfaceVariant,
    AppPalette.neutral70: colorScheme.surfaceContainerHigh,
    AppPalette.neutral80: colorScheme.outlineVariant,
    AppPalette.neutral90: colorScheme.surfaceContainerLow,
  };
}
