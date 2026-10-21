// ────────────────────────────────────────────────────────────────
// HomeFooterLogo
// Figma builds the 24px logo from seven single-color SVG pieces, each placed
// by percentage insets inside the 24 box. The pieces are exported in the
// neutral grey, so they are tinted with onSurfaceVariant to follow the theme.
//
// The pieces use Positioned (left/right), not PositionedDirectional: this is
// a fixed brand mark, and in RTL a directional layout would swap its pieces
// left to right and break the drawing.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_image.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/theme/app_spacing.dart';

class HomeFooterLogo extends StatelessWidget {
  const HomeFooterLogo({super.key});

  static const double _size = AppIconSize.s24;

  // Insets as fractions of the box, from Figma's inset-[top right bottom left].
  static const List<_LogoPiece> _pieces = [
    _LogoPiece(
      AppAssets.homeFooterLogo1,
      top: 0,
      right: 0.0264,
      bottom: 0.7154,
      left: 0.0246,
    ),
    _LogoPiece(
      AppAssets.homeFooterLogo2,
      top: 0.4477,
      right: 0.5851,
      bottom: 0.1373,
      left: 0,
    ),
    _LogoPiece(
      AppAssets.homeFooterLogo3,
      top: 0.5951,
      right: 0.7325,
      bottom: 0.2847,
      left: 0.1474,
    ),
    _LogoPiece(
      AppAssets.homeFooterLogo4,
      top: 0.4477,
      right: 0.0018,
      bottom: 0.1373,
      left: 0.5833,
    ),
    _LogoPiece(
      AppAssets.homeFooterLogo5,
      top: 0.5951,
      right: 0.1492,
      bottom: 0.2847,
      left: 0.7307,
    ),
    _LogoPiece(
      AppAssets.homeFooterLogo6,
      top: 0.2672,
      right: 0.0864,
      bottom: 0.2795,
      left: 0.0846,
    ),
    _LogoPiece(
      AppAssets.homeFooterLogo7,
      top: 0.7404,
      right: 0.436,
      bottom: 0,
      left: 0.4342,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final tint = Theme.of(context).colorScheme.onSurfaceVariant;

    return SizedBox.square(
      dimension: _size,
      child: Stack(
        children: [
          for (final piece in _pieces)
            // A fixed brand mark: not mirrored in right-to-left layouts.
            Positioned(
              top: _size * piece.top,
              right: _size * piece.right,
              bottom: _size * piece.bottom,
              left: _size * piece.left,
              child: AppImage(piece.asset, fit: BoxFit.fill, color: tint),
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
