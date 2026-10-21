// ────────────────────────────────────────────────────────────────
// AppAuthLogo
// The fox mark and the brand name above the card of the sign-in screens
// (login, create account, reset link sent), centered in a strip [height] high.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_image.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:get/get.dart';

/// The brand mark and name of the sign-in screens.
class AppAuthLogo extends StatelessWidget {
  /// Draws the logo in a strip [height] high, the name in [color].
  const AppAuthLogo({
    required this.color,
    super.key,
    this.height = stripHeight,
  });

  /// The brand name's color; the screen passes its own on-surface.
  final Color color;

  /// The strip's height.
  final double height;

  /// Figma's logo strip.
  static const double stripHeight = 100;
  static const double _markSize = 48;
  static const double _gap = 16;

  @override
  Widget build(BuildContext context) {
    // At least [height] tall; taller only if large text needs it.
    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: height),
      child: Center(
        heightFactor: 1,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: _gap,
          children: [
            const AppImage(
              AppAssets.loginLogo,
              width: _markSize,
              height: _markSize,
            ),
            Text(
              AppStrings.splashBrandName.tr,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
