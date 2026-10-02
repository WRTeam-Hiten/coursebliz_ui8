// ────────────────────────────────────────────────────────────────
// MyCourseCheckIcon
// Figma draws each check mark inside a fixed icon box and offsets it by an
// inset, so the exported glyph (stroke overhang included) is placed by its
// own offset in that box. Two sizes: the "Up-Next" status mark and the
// completed-chapter action mark.
//
// The glyph uses Positioned (left/top), not PositionedDirectional: a check
// is not mirrored in right-to-left layouts.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/my_course_constants.dart';

class MyCourseCheckIcon extends StatelessWidget {
  const MyCourseCheckIcon.upNext({super.key})
    : asset = AssetsConstants.myCourseCheckSmall,
      boxWidth = MyCourseConstants.upNextCheckBoxWidth,
      boxHeight = MyCourseConstants.upNextCheckBoxHeight,
      glyphWidth = MyCourseConstants.upNextCheckWidth,
      glyphHeight = MyCourseConstants.upNextCheckHeight,
      glyphLeft = MyCourseConstants.upNextCheckLeft,
      glyphTop = MyCourseConstants.upNextCheckTop;

  const MyCourseCheckIcon.chapter({super.key})
    : asset = AssetsConstants.myCourseCheck,
      boxWidth = ThemeConstants.iconSize18,
      boxHeight = ThemeConstants.iconSize18,
      glyphWidth = MyCourseConstants.chapterCheckWidth,
      glyphHeight = MyCourseConstants.chapterCheckHeight,
      glyphLeft = MyCourseConstants.chapterCheckLeft,
      glyphTop = MyCourseConstants.chapterCheckTop;

  final String asset;
  final double boxWidth;
  final double boxHeight;
  final double glyphWidth;
  final double glyphHeight;
  final double glyphLeft;
  final double glyphTop;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: boxWidth,
      height: boxHeight,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: glyphLeft,
            top: glyphTop,
            child: HomeSvgIcon(asset, size: glyphWidth, height: glyphHeight),
          ),
        ],
      ),
    );
  }
}
