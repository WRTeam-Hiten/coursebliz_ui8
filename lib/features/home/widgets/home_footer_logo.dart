// ────────────────────────────────────────────────────────────────
// HomeFooterLogo
// Figma builds the 24px logo from seven single-color SVG pieces, each placed
// by percentage insets inside the 24 box. The pieces are exported in the
// neutral grey, so they are tinted with onSurfaceVariant to follow the theme.
//
// The pieces use Positioned (left/right), not PositionedDirectional: this is
// a fixed brand mark, and in RTL a directional layout would swap its pieces
// left to right and break the drawing.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/theme_constants.dart';

class HomeFooterLogo extends StatelessWidget {
  const HomeFooterLogo({super.key});

  static const double _size = ThemeConstants.iconSize24;

  // Insets as fractions of the box, from Figma's inset-[top right bottom left].
  static const List<_LogoPiece> _pieces = [
    _LogoPiece(
      AssetsConstants.homeFooterLogo1,
      top: 0,
      right: 0.0264,
      bottom: 0.7154,
      left: 0.0246,
    ),
    _LogoPiece(
      AssetsConstants.homeFooterLogo2,
      top: 0.4477,
      right: 0.5851,
      bottom: 0.1373,
      left: 0,
    ),
    _LogoPiece(
      AssetsConstants.homeFooterLogo3,
      top: 0.5951,
      right: 0.7325,
      bottom: 0.2847,
      left: 0.1474,
    ),
    _LogoPiece(
      AssetsConstants.homeFooterLogo4,
      top: 0.4477,
      right: 0.0018,
      bottom: 0.1373,
      left: 0.5833,
    ),
    _LogoPiece(
      AssetsConstants.homeFooterLogo5,
      top: 0.5951,
      right: 0.1492,
      bottom: 0.2847,
      left: 0.7307,
    ),
    _LogoPiece(
      AssetsConstants.homeFooterLogo6,
      top: 0.2672,
      right: 0.0864,
      bottom: 0.2795,
      left: 0.0846,
    ),
    _LogoPiece(
      AssetsConstants.homeFooterLogo7,
      top: 0.7404,
      right: 0.436,
      bottom: 0,
      left: 0.4342,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final tint = ColorFilter.mode(
      Theme.of(context).colorScheme.onSurfaceVariant,
      BlendMode.srcIn,
    );

    return SizedBox.square(
      dimension: _size,
      child: Stack(
        children: [
          for (final piece in _pieces)
            Positioned(
              top: _size * piece.top,
              right: _size * piece.right,
              bottom: _size * piece.bottom,
              left: _size * piece.left,
              child: SvgPicture.asset(
                piece.asset,
                fit: BoxFit.fill,
                colorFilter: tint,
              ),
            ),
        ],
      ),
    );
  }
}

class _LogoPiece {
  const _LogoPiece(
    this.asset, {
    required this.top,
    required this.right,
    required this.bottom,
    required this.left,
  });

  final String asset;
  final double top;
  final double right;
  final double bottom;
  final double left;
}
