// ────────────────────────────────────────────────────────────────
// RatingsReviewsRateCard
// Figma's "Rate Instructor Container": a flat white radius-16 card with the
// instructor's photo, name and role, the five rating stars (three picked to
// start, as drawn; tapping one picks that many), the comment box and the black
// Submit pill. The demo has nowhere to send the review, so Submit goes back to
// the screen before and thanks the user with a snackbar.
// Local state: none (the star row keeps the picked rating).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_card.dart';
import 'package:foxora/commons/widgets/app_pill_button.dart';
import 'package:foxora/commons/widgets/app_snackbar.dart';
import 'package:foxora/commons/widgets/app_thumbnail.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/data/models/instructor_details.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/ratings_reviews/constants/ratings_reviews_constants.dart';
import 'package:foxora/features/ratings_reviews/widgets/ratings_reviews_star_picker.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:get/get.dart';

class RatingsReviewsRateCard extends StatelessWidget {
  const RatingsReviewsRateCard({required this.instructor, super.key});

  final InstructorDetails instructor;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s3,
        children: [
          _InstructorInfo(instructor: instructor),
          const RatingsReviewsStarPicker(),
          const _CommentField(),
          AppPillButton(
            label: AppStrings.ratingsReviewsSubmit.tr,
            color: colorScheme.inverseSurface,
            labelColor: colorScheme.onInverseSurface,
            onTap: _submit,
          ),
        ],
      ),
    );
  }
}

void _submit() {
  Get.back<void>();
  AppSnackbar.show(AppStrings.ratingsReviewsThanks.tr);
}

class _InstructorInfo extends StatelessWidget {
  const _InstructorInfo({required this.instructor});

  final InstructorDetails instructor;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.s3,
      children: [
        AppThumbnail(
          asset: instructor.imageAsset,
          size: RatingsReviewsConstants.instructorImageSize,
          radius: AppRadius.sm,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.sHalf,
            children: [
              Text(
                instructor.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.labelLarge?.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
              Text(
                instructor.role,
                maxLines: RatingsReviewsConstants.instructorRoleMaxLines,
                overflow: TextOverflow.ellipsis,
                style: textTheme.labelMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// Figma's multi-line "Input Field": a bordered low-surface box, at least 100
// high, the text starting at its top. The field takes the whole box inside
// the padding, so a tap anywhere there focuses it.
class _CommentField extends StatelessWidget {
  const _CommentField();

  static const double _verticalPadding = AppSpacing.s3;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final labelStyle = Theme.of(context).textTheme.labelLarge;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: context.appColors.outlineDim),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: AppSpacing.s3Half,
          vertical: _verticalPadding,
        ),
        child: TextField(
          maxLines: null,
          textAlignVertical: TextAlignVertical.top,
          keyboardType: TextInputType.multiline,
          textCapitalization: TextCapitalization.sentences,
          style: labelStyle?.copyWith(color: colorScheme.onSurface),
          decoration: InputDecoration(
            isCollapsed: true,
            border: InputBorder.none,
            constraints: const BoxConstraints(
              minHeight:
                  RatingsReviewsConstants.commentFieldMinHeight -
                  2 * _verticalPadding,
            ),
            hintText: AppStrings.ratingsReviewsCommentHint.tr,
            hintStyle: labelStyle?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}
