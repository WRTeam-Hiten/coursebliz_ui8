// ────────────────────────────────────────────────────────────────
// MyCourseUpNextCheck
// The check mark beside "Up-Next" in the lesson list. Figma draws it inside a
// 16 x 14 icon box, offset by an inset, so the exported glyph (stroke
// overhang included) is placed by its own offset in that box.
//
// The glyph uses Positioned (left/top), not PositionedDirectional: a check
// mark is not mirrored in right-to-left layouts.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/core/constants/app_assets.dart';

class MyCourseUpNextCheck extends StatelessWidget {
  const MyCourseUpNextCheck({super.key});

  // The icon box, and the glyph inside it (the inset 16.67% / 26.43% less
  // the stroke's half-width overhang).
  static const double _boxWidth = 16;
  static const double _boxHeight = 14;
  static const double _glyphWidth = 11.7048;
  static const double _glyphHeight = 7.52043;
  static const double _glyphLeft = 2;
  static const double _glyphTop = 3.0332;

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: _boxWidth,
      height: _boxHeight,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: _glyphLeft,
            top: _glyphTop,
            child: AppIcon(
              AppAssets.myCourseCheckSmall,
              size: _glyphWidth,
              height: _glyphHeight,
            ),
          ),
        ],
      ),
    );
  }
}
