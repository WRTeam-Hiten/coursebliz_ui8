// ────────────────────────────────────────────────────────────────
// AuthLogo
// The fox mark and the brand name above the card of the sign-in screens
// (login, create account, reset link sent), centered in a strip [height] high.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../core/constants/label_keys.dart';

class AuthLogo extends StatelessWidget {
  const AuthLogo({super.key, required this.color, this.height = stripHeight});

  // The brand name's color; the screen passes its own (Boby) on-surface.
  final Color color;
  final double height;

  // Figma's logo strip.
  static const double stripHeight = 100;
  static const double _markSize = 48;
  static const double _gap = 16;

  // The mark's asset is the one login has always used.
  static const String _asset = 'assets/images/login_logo.svg';

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: _gap,
          children: [
            SvgPicture.asset(_asset, width: _markSize, height: _markSize),
            Text(
              LabelKeys.splashBrandName.tr,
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
