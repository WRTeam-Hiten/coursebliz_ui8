// ────────────────────────────────────────────────────────────────
// StreakRewardSheet
// Figma's "Reword Bottom sheet", opened by a reward card in the Goal Rewards.
// Layout: the course's square cover with the close button over its corner →
// its rating, title and price with the discount → the "View Course" and
// "Claim Reward" pills side by side on the bottom bar. The sheet is as high as
// its content and never taller than the screen below the status bar; the body
// scrolls when that leaves it too little room.
// The close button closes it with no result; each pill closes it with its
// StreakRewardAction, which the opener carries out.
// The cover has no heading above it (the close button sits on the image), so
// this does not use AppSheetFrame.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_bottom_sheet.dart';
import 'package:foxora/commons/widgets/app_button.dart';
import 'package:foxora/commons/widgets/app_content_width.dart';
import 'package:foxora/commons/widgets/app_image.dart';
import 'package:foxora/commons/widgets/app_info_divider.dart';
import 'package:foxora/commons/widgets/app_price_row.dart';
import 'package:foxora/commons/widgets/app_rating_count_row.dart';
import 'package:foxora/commons/widgets/app_sheet_bottom_action.dart';
import 'package:foxora/commons/widgets/app_sheet_close_button.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/my_streak/models/streak_reward_action.dart';
import 'package:foxora/features/my_streak/models/streak_reward_details.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:get/get.dart';

class StreakRewardSheet extends StatelessWidget {
  const StreakRewardSheet({required this.details, super.key});

  final StreakRewardDetails details;

  /// Opens the sheet for [details]; completes with the pill the user picked,
  /// or null when the sheet was closed another way.
  static Future<StreakRewardAction?> show(StreakRewardDetails details) =>
      AppBottomSheet.show<StreakRewardAction>(
        StreakRewardSheet(details: details),
      );

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);

    return AppContentWidth(
      shrinkWrapHeight: true,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: media.size.height - media.padding.top,
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceBright,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(AppRadius.xxl),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Flexible(
                child: SingleChildScrollView(child: _Content(details: details)),
              ),
              const AppSheetBottomAction(child: _Actions()),
            ],
          ),
        ),
      ),
    );
  }
}

// Figma's "Container": 16 padding, the cover and the header 12 apart.
class _Content extends StatelessWidget {
  const _Content({required this.details});

  final StreakRewardDetails details;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.all(AppSpacing.s4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s3,
        children: [
          _Cover(imageAsset: details.imageAsset),
          _Header(details: details),
        ],
      ),
    );
  }
}

// The square cover, 12 radius, with the close button 12 in from its top corner.
class _Cover extends StatelessWidget {
  const _Cover({required this.imageAsset});

  final String imageAsset;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.md),
          child: AspectRatio(
            aspectRatio: 1,
            child: AppImage(imageAsset, fit: BoxFit.cover),
          ),
        ),
        const PositionedDirectional(
          top: AppSpacing.s3,
          end: AppSpacing.s3,
          child: AppSheetCloseButton(),
        ),
      ],
    );
  }
}

// Figma's "Course Header": the rating and the title, then the price line,
// 14 apart.
class _Header extends StatelessWidget {
  const _Header({required this.details});

  final StreakRewardDetails details;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s3Half,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.s3,
          children: [
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: AppRatingCountRow(
                rating: details.rating,
                ratingsCount: details.ratingsCount,
              ),
            ),
            Text(
              details.title,
              style: theme.textTheme.titleMedium?.copyWith(
                color: theme.colorScheme.onSurface,
              ),
            ),
          ],
        ),
        _Price(details: details),
      ],
    );
  }
}

// Price, struck-through original, a divider and the discount in the success
// green, 12 apart.
class _Price extends StatelessWidget {
  const _Price({required this.details});

  final StreakRewardDetails details;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: IntrinsicHeight(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: AppSpacing.s3,
          children: [
            AppPriceRow(
              price: details.price,
              originalPrice: details.originalPrice,
              priceStyle: textTheme.titleMedium,
              originalPriceStyle: textTheme.labelLarge,
              spacing: AppSpacing.s2,
            ),
            const AppInfoDivider(),
            Text(
              AppStrings.myStreakPercentOff.trParams({
                'count': '${details.discountPercent}',
              }),
              style: textTheme.labelLarge?.copyWith(
                color: context.appColors.success,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Figma's two equal pills 12 apart: "View Course" on the grey surface under a
// thin line, "Claim Reward" on the inverse surface. Each closes the sheet with
// its action.
class _Actions extends StatelessWidget {
  const _Actions();

  @override
  Widget build(BuildContext context) {
    void close(StreakRewardAction action) => Navigator.of(context).pop(action);

    return Row(
      spacing: AppSpacing.s3,
      children: [
        Expanded(
          child: AppButton.secondary(
            label: AppStrings.homeViewCourse.tr,
            onPressed: () => close(StreakRewardAction.viewCourse),
          ),
        ),
        Expanded(
          child: AppButton.dark(
            label: AppStrings.myStreakClaimReword.tr,
            onPressed: () => close(StreakRewardAction.claim),
          ),
        ),
      ],
    );
  }
}
