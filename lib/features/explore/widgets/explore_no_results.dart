// ────────────────────────────────────────────────────────────────
// ExploreNoResults
// Figma's "No Search Found" body: the illustration, a bold title and a
// muted message, centered in whatever height the header leaves. It scrolls
// only when the keyboard leaves less room than the content needs.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_content_width.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/explore_constants.dart';

class ExploreNoResults extends StatelessWidget {
  const ExploreNoResults({
    super.key,
    required this.title,
    required this.message,
  });

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final titleStyle = textTheme.headlineSmall;

    return CustomScrollView(
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            // The search layout has no bottom bar, so the content centers
            // above the system navigation inset instead of under it.
            padding: EdgeInsetsDirectional.fromSTEB(
              ThemeConstants.spacing16,
              ThemeConstants.spacing16,
              ThemeConstants.spacing16,
              ThemeConstants.spacing16 + MediaQuery.paddingOf(context).bottom,
            ),
            child: HomeContentWidth(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: ThemeConstants.spacing14,
                children: [
                  const Center(
                    child: HomeSvgIcon(
                      AssetsConstants.exploreNoResults,
                      size: ExploreConstants.noResultsImageWidth,
                      height: ExploreConstants.noResultsImageHeight,
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: ThemeConstants.spacing6,
                    children: [
                      Text(
                        title,
                        textAlign: TextAlign.center,
                        style: titleStyle?.copyWith(
                          color: colorScheme.onSurface,
                          fontVariations: [
                            FontVariation.weight(
                              (titleStyle.fontWeight ?? FontWeight.w700).value
                                  .toDouble(),
                            ),
                            const FontVariation.opticalSize(
                              ExploreConstants.noResultsTitleOpticalSize,
                            ),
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
              ),
            ),
          ),
        ),
      ],
    );
  }
}
