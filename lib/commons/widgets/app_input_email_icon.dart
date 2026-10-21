// ────────────────────────────────────────────────────────────────
// AppInputEmailIcon
// Figma's "sms" icon of the Input Field component: two vector layers
// (envelope and flap) placed at their exact Figma offsets inside a 24 box,
// drawn in one color the field picks for its state.
//
// The layers use Positioned (left/top), not PositionedDirectional: the
// envelope is symmetric, and a directional layout would move the flap
// without flipping it.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_image.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/theme/app_spacing.dart';

/// The 24 email (envelope) icon of an input field, in [color].
class AppInputEmailIcon extends StatelessWidget {
  /// Draws the icon in [color].
  const AppInputEmailIcon({required this.color, super.key});

  /// The icon's color.
  final Color color;

  // The layers' offsets in Figma's 24 frame.
  static const double _bodyLeft = 1.25;
  static const double _bodyTop = 2.75;
  static const double _flapLeft = 6.25;
  static const double _flapTop = 9.25;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: AppIconSize.s24,
      child: Stack(
        children: [
          Positioned(
            left: _bodyLeft,
            top: _bodyTop,
            child: AppImage(AppAssets.inputSmsBody, color: color),
          ),
          Positioned(
            left: _flapLeft,
            top: _flapTop,
            child: AppImage(AppAssets.inputSmsFlap, color: color),
          ),
        ],
      ),
    );
  }
}
