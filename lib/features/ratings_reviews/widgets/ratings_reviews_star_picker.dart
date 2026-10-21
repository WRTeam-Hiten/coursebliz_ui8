// ────────────────────────────────────────────────────────────────
// RatingsReviewsStarPicker
// Figma's "Rating Slider": five equal buttons 12 apart, the picked ones on
// the warning tint with an amber star, the rest on a low surface with a grey
// one. Tapping a star picks that many; each button reads as "n stars" and as
// selected while it is lit.
// Local state: the picked rating (three to start, as drawn).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_tap_surface.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_motion.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/ratings_reviews/constants/ratings_reviews_constants.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:get/get.dart';

class RatingsReviewsStarPicker extends StatefulWidget {
  const RatingsReviewsStarPicker({super.key});

  @override
  State<RatingsReviewsStarPicker> createState() =>
      _RatingsReviewsStarPickerState();
}

class _RatingsReviewsStarPickerState extends State<RatingsReviewsStarPicker> {
  int _rating = RatingsReviewsConstants.initialStarCount;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: AppSpacing.s3,
      children: [
        for (var i = 0; i < RatingsReviewsConstants.starCount; i++)
          Expanded(
            child: _StarButton(
              stars: i + 1,
              isSelected: i < _rating,
              onTap: () => setState(() => _rating = i + 1),
            ),
          ),
      ],
    );
  }
}

class _StarButton extends StatelessWidget {
  const _StarButton({
    required this.stars,
    required this.isSelected,
    required this.onTap,
  });

  // The rating this button picks (1 to 5).
  final int stars;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppTapSurface.chip(
      selected: isSelected,
      onTap: onTap,
      fill: isSelected
          ? context.appColors.warningContainer
          : context.colors.surfaceContainerLow,
      borderRadius: BorderRadius.circular(AppRadius.md),
      semanticsLabel: AppStrings.ratingsReviewsStarCount.trParams({
        'count': '$stars',
      }),
      child: Padding(
        padding: const EdgeInsetsDirectional.all(AppSpacing.s2),
        child: Center(
          child: AnimatedSwitcher(
            duration: AppDurations.selection,
            child: AppIcon(
              isSelected
                  ? AppAssets.courseDetailsRatingStar
                  : AppAssets.ratingsReviewsStarEmpty,
              key: ValueKey(isSelected),
              size: RatingsReviewsConstants.starIconSize,
            ),
          ),
        ),
      ),
    );
  }
}
