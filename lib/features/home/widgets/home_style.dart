// ────────────────────────────────────────────────────────────────
// Home style helpers
// Boby color scheme for the Home screen + an SVG icon widget that
// maps Figma's exported colors onto that scheme
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../core/constants/label_keys.dart';
import '../../../core/theme/app_brand.dart';
import '../../../core/theme/app_color_extension.dart';
import '../../../core/theme/color_tokens.dart';

// Figma resolves the Home screen's Primary/Fixed variables to the Boby
// (blue) brand mode, not the app's default brand — see splash_screen.dart.
ColorScheme homeColorScheme(BuildContext context) {
  return Theme.of(context).brightness == Brightness.dark
      ? ColorTokens.darkScheme(AppBrand.boby)
      : ColorTokens.lightScheme(AppBrand.boby);
}

// Boby tones the Home design uses that have no ColorScheme role.
class HomeColors {
  HomeColors._();

  // Figma "Primary/70" — greeting text on the blue header.
  static const Color primary70 = Color(0xFFC3CFFD);

  // Figma "Secondary/60" — streak flame.
  static const Color secondary60 = Color(0xFFF8BB54);
}

// Figma type styles used on Home, in Figma's Google Sans Flex.
//  * `opsz` follows the font size, as Figma's "Auto" optical size does —
//    without it small text renders ~5% narrower than the design.
//  * Letter spacing and line height are set explicitly so the Material 3
//    defaults don't leak in; 1.252 is the font's own "Auto" line height
//    (ascent + descent / em), giving Figma's 12→15, 16→20, 28→35 boxes.
class HomeTextStyles {
  HomeTextStyles._();

  static const String _fontFamily = 'GoogleSansFlex';
  static const double _autoLineHeight = 1.252;

  static const TextStyle labelSmall = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 11,
    fontWeight: FontWeight.w500,
    fontVariations: [FontVariation.weight(500), FontVariation.opticalSize(11)],
    letterSpacing: 0,
    height: _autoLineHeight,
  );
  static const TextStyle labelMedium = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    fontVariations: [FontVariation.weight(500), FontVariation.opticalSize(12)],
    letterSpacing: 0,
    height: _autoLineHeight,
  );
  static const TextStyle labelLarge = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    fontVariations: [FontVariation.weight(500), FontVariation.opticalSize(14)],
    letterSpacing: 0,
    height: _autoLineHeight,
  );
  static const TextStyle bodySmall = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    fontVariations: [FontVariation.weight(400), FontVariation.opticalSize(12)],
    letterSpacing: 0,
    height: _autoLineHeight,
  );
  static const TextStyle bodyMedium = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    fontVariations: [FontVariation.weight(400), FontVariation.opticalSize(14)],
    letterSpacing: 0.25,
    height: _autoLineHeight,
  );
  static const TextStyle titleSmall = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    fontVariations: [FontVariation.weight(600), FontVariation.opticalSize(14)],
    letterSpacing: 0.1,
    height: _autoLineHeight,
  );
  static const TextStyle titleMedium = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    fontVariations: [FontVariation.weight(700), FontVariation.opticalSize(16)],
    letterSpacing: 0.15,
    height: _autoLineHeight,
  );
  static const TextStyle headlineSmall = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 24,
    fontWeight: FontWeight.w700,
    fontVariations: [FontVariation.weight(700), FontVariation.opticalSize(24)],
    letterSpacing: 0,
    height: _autoLineHeight,
  );
  static const TextStyle headlineMedium = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 28,
    fontWeight: FontWeight.w700,
    fontVariations: [FontVariation.weight(700), FontVariation.opticalSize(28)],
    letterSpacing: 0,
    height: _autoLineHeight,
  );
}

// Figma "Category Heading": a section title + optional "View All" link,
// reused above every section on Home (category grid, course lists,
// instructors, recommendations, ...). Figma draws the link's arrow in the
// brand color on some sections and in plain on-surface on others, hence
// `viewAllIcon`.
class HomeSectionHeading extends StatelessWidget {
  const HomeSectionHeading({
    super.key,
    required this.title,
    this.showViewAll = true,
    this.viewAllIcon = 'assets/images/home_arrow_right.svg',
    this.onViewAll,
  });

  final String title;
  final bool showViewAll;
  final String viewAllIcon;
  final VoidCallback? onViewAll;

  @override
  Widget build(BuildContext context) {
    final colorScheme = homeColorScheme(context);

    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: HomeTextStyles.titleMedium.copyWith(
              color: colorScheme.onSurface,
            ),
          ),
        ),
        if (showViewAll)
          GestureDetector(
            onTap: onViewAll,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  LabelKeys.homeViewAll.tr,
                  style: HomeTextStyles.labelLarge.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(width: 8),
                HomeSvgIcon(viewAllIcon, size: 18),
              ],
            ),
          ),
      ],
    );
  }
}

class HomeSvgIcon extends StatelessWidget {
  const HomeSvgIcon(this.asset, {super.key, required this.size});

  final String asset;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colorScheme = homeColorScheme(context);
    return SvgPicture.asset(
      asset,
      width: size,
      height: size,
      colorMapper: _HomeColorMapper(
        primary: colorScheme.primary,
        onPrimary: colorScheme.onPrimary,
        primaryContainer: colorScheme.primaryContainer,
        onSurface: colorScheme.onSurface,
        onSurfaceVariant: colorScheme.onSurfaceVariant,
        surfaceContainerLow: colorScheme.surfaceContainerLow,
        surfaceContainerHigh: colorScheme.surfaceContainerHigh,
        outlineDim: context.appColorExtension.outlineDim,
      ),
    );
  }
}

// Figma exports SVGs with the Default (violet) brand's resolved colors and
// the light-mode neutrals, so each exported color is swapped for the Boby
// scheme role it came from. Colors not listed (e.g. the amber star) are kept.
@immutable
class _HomeColorMapper extends ColorMapper {
  const _HomeColorMapper({
    required this.primary,
    required this.onPrimary,
    required this.primaryContainer,
    required this.onSurface,
    required this.onSurfaceVariant,
    required this.surfaceContainerLow,
    required this.surfaceContainerHigh,
    required this.outlineDim,
  });

  final Color primary;
  final Color onPrimary;
  final Color primaryContainer;
  final Color onSurface;
  final Color onSurfaceVariant;
  final Color surfaceContainerLow;
  final Color surfaceContainerHigh;
  final Color outlineDim;

  @override
  Color substitute(
    String? id,
    String elementName,
    String attributeName,
    Color color,
  ) {
    return switch (color.toARGB32()) {
      0xFF742DD2 || 0xFF6E8CFB => primary,
      0xFFF4EEFB => onPrimary,
      0xFFF4F6FF => primaryContainer,
      0xFFF4C8FF => HomeColors.secondary60,
      0xFF0A0A0A => onSurface,
      0xFFA6A6A6 => onSurfaceVariant,
      0xFFF5F5F5 => surfaceContainerLow,
      0xFFCACACA => surfaceContainerHigh,
      0xFFE4E4E4 => outlineDim,
      _ => color,
    };
  }

  @override
  bool operator ==(Object other) =>
      other is _HomeColorMapper &&
      other.primary == primary &&
      other.onPrimary == onPrimary &&
      other.primaryContainer == primaryContainer &&
      other.onSurface == onSurface &&
      other.onSurfaceVariant == onSurfaceVariant &&
      other.surfaceContainerLow == surfaceContainerLow &&
      other.surfaceContainerHigh == surfaceContainerHigh &&
      other.outlineDim == outlineDim;

  @override
  int get hashCode => Object.hash(
    primary,
    onPrimary,
    primaryContainer,
    onSurface,
    onSurfaceVariant,
    surfaceContainerLow,
    surfaceContainerHigh,
    outlineDim,
  );
}
