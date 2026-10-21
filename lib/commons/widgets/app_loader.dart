// ────────────────────────────────────────────────────────────────
// AppLoader
// The app's progress spinner, colored by the theme's progress indicator
// theme. The default constructor centers it in the space it is given (a
// loading page); AppLoader.inline draws a small one in line with text (a
// button that is busy).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:get/get.dart';

enum _AppLoaderVariant { page, inline }

/// A themed, centered progress spinner.
class AppLoader extends StatelessWidget {
  /// A spinner centered in the available space.
  const AppLoader({super.key, this.color}) : _variant = _AppLoaderVariant.page;

  /// A small spinner, as tall as a line of label text, for inside a button.
  const AppLoader.inline({super.key, this.color})
    : _variant = _AppLoaderVariant.inline;

  /// The spinner's color; null takes the progress indicator theme's.
  final Color? color;

  final _AppLoaderVariant _variant;

  static const double _inlineSize = AppIconSize.s18;
  static const double _inlineStroke = 2;

  @override
  Widget build(BuildContext context) {
    final label = AppStrings.commonLoading.tr;
    return switch (_variant) {
      _AppLoaderVariant.page => Center(
        child: CircularProgressIndicator(color: color, semanticsLabel: label),
      ),
      _AppLoaderVariant.inline => SizedBox.square(
        dimension: _inlineSize,
        child: CircularProgressIndicator(
          color: color,
          strokeWidth: _inlineStroke,
          semanticsLabel: label,
        ),
      ),
    };
  }
}
