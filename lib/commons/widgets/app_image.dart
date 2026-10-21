// ────────────────────────────────────────────────────────────────
// AppImage
// Draws an image from a bundled raster (WebP/PNG/JPG), a bundled SVG or a
// network URL, picked from the source string. While a network image loads
// it shows [placeholder]; if any image fails it shows [fallback]. Both
// default to a plain box in the theme's high container color, the size of
// the image. SVGs are drawn with their exported colors (use AppIcon for
// icons that follow the theme).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// An asset or network image with a placeholder and an error fallback.
class AppImage extends StatelessWidget {
  /// Draws [source]: a URL starting with `http`, an asset path ending in
  /// `.svg`, or any other asset path.
  const AppImage(
    this.source, {
    super.key,
    this.width,
    this.height,
    this.fit,
    this.alignment = Alignment.center,
    this.color,
    this.cacheWidth,
    this.semanticLabel,
    this.matchTextDirection = false,
    this.placeholder,
    this.fallback,
  });

  /// The asset path or URL.
  final String? source;

  /// The drawn width; null takes the image's own.
  final double? width;

  /// The drawn height; null takes the image's own.
  final double? height;

  /// How the image fills its box; null keeps each kind's default (contain
  /// for SVG, the image's own size for rasters).
  final BoxFit? fit;

  /// Where the image sits in its box.
  final AlignmentGeometry alignment;

  /// Paints every opaque pixel of an SVG in this color.
  final Color? color;

  /// Decodes a raster at this many pixels wide, to save memory on images
  /// drawn much smaller than their file.
  final int? cacheWidth;

  /// Read by screen readers; null treats the image as decorative.
  final String? semanticLabel;

  /// Mirrors the image when the app reads right to left.
  final bool matchTextDirection;

  /// Shown while a network image loads.
  final Widget? placeholder;

  /// Shown when the image cannot be loaded (or [source] is null).
  final Widget? fallback;

  @override
  Widget build(BuildContext context) {
    final source = this.source;
    if (source == null || source.isEmpty) return _fallback(context);

    if (source.startsWith('http')) {
      return Image.network(
        source,
        width: width,
        height: height,
        fit: fit,
        alignment: alignment,
        cacheWidth: cacheWidth,
        semanticLabel: semanticLabel,
        excludeFromSemantics: semanticLabel == null,
        matchTextDirection: matchTextDirection,
        loadingBuilder: (context, child, progress) =>
            progress == null ? child : placeholder ?? _box(context),
        errorBuilder: (context, error, stackTrace) => _fallback(context),
      );
    }

    if (source.endsWith('.svg')) {
      final color = this.color;
      return SvgPicture.asset(
        source,
        width: width,
        height: height,
        fit: fit ?? BoxFit.contain,
        alignment: alignment,
        matchTextDirection: matchTextDirection,
        semanticsLabel: semanticLabel,
        excludeFromSemantics: semanticLabel == null,
        colorFilter: color == null
            ? null
            : ColorFilter.mode(color, BlendMode.srcIn),
        errorBuilder: (context, error, stackTrace) => _fallback(context),
      );
    }

    return Image.asset(
      source,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      cacheWidth: cacheWidth,
      semanticLabel: semanticLabel,
      excludeFromSemantics: semanticLabel == null,
      matchTextDirection: matchTextDirection,
      errorBuilder: (context, error, stackTrace) => _fallback(context),
    );
  }

  Widget _fallback(BuildContext context) => fallback ?? _box(context);

  Widget _box(BuildContext context) => SizedBox(
    width: width,
    height: height,
    child: ColoredBox(
      color: Theme.of(context).colorScheme.surfaceContainerHigh,
    ),
  );
}
