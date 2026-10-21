// ────────────────────────────────────────────────────────────────
// AppEmptyStateMessage
// The content of an empty state on its own, for a list that shows it in
// place of its items: Figma's "No Search Found" illustration over a bold
// title and a muted message, 14 apart; the title and message 6 apart.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/theme/app_spacing.dart';

/// The illustration, title and message of an empty state.
class AppEmptyStateMessage extends StatelessWidget {
  /// Shows [title] over [message] (both already translated).
  const AppEmptyStateMessage({
    required this.title,
    required this.message,
    super.key,
  });

  /// The bold line under the illustration.
  final String title;

  /// The muted explanation under the title.
  final String message;

  // Figma's illustration frame.
  static const double _imageWidth = 293.539;
  static const double _imageHeight = 200;

  // The title is drawn at the optical size of a 16 font, as Figma's frame
  // sets it, which keeps the large bold letters as tight as the design.
  static const double _titleOpticalSize = 16;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final titleStyle = textTheme.headlineSmall;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s3Half,
      children: [
        const Center(
          child: AppIcon(
            AppAssets.exploreNoResults,
            size: _imageWidth,
            height: _imageHeight,
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.s1Half,
          children: [
            Text(
              title,
              textAlign: TextAlign.center,
              style: titleStyle?.copyWith(
                color: colorScheme.onSurface,
                fontVariations: [
                  FontVariation.weight(
                    (titleStyle.fontWeight ?? FontWeight.w700).value.toDouble(),
                  ),
                  const FontVariation.opticalSize(_titleOpticalSize),
                ],
              ),
            ),
            Text(
              message,
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
