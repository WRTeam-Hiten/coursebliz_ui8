// ────────────────────────────────────────────────────────────────
// MyLearningCertificateDialog
// Figma's "Certificate" card, opened by a finished course's "Claim
// Certificate" in the middle of the screen: the certificate's preview over a
// dashed seam, the networks to share it on, and the Download pill with "I'll
// Do it later" under it. Two white pieces stacked with no gap inside one
// 24-radius clip, so the corners where they meet (at the dashed seam) are
// notched like a ticket. Figma draws only the card, so it keeps 16 clear of
// the sides. Download and the share targets are demo actions (a tap shows
// the demo notice); "I'll Do it later" (or a tap outside) closes it.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_dashed_divider.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_pill_button.dart';
import 'package:foxora/commons/widgets/app_tap_target.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/my_learning/constants/my_learning_constants.dart';
import 'package:foxora/features/my_learning/models/my_learning_share_target.dart';
import 'package:foxora/features/my_learning/widgets/my_learning_certificate_preview.dart';
import 'package:foxora/features/my_learning/widgets/my_learning_share_target_tile.dart';
import 'package:foxora/utils/tap_feedback.dart';
import 'package:get/get.dart';

class MyLearningCertificateDialog extends StatelessWidget {
  const MyLearningCertificateDialog({required this.targets, super.key});

  /// The networks the certificate can be shared on.
  final List<MyLearningShareTarget> targets;

  /// Opens the dialog over the current screen; completes when it closes.
  static Future<void> show(List<MyLearningShareTarget> targets) =>
      Get.dialog<void>(MyLearningCertificateDialog(targets: targets));

  @override
  Widget build(BuildContext context) {
    // A dialog route has no Material of its own, which the text and the
    // ripple need.
    return Material(
      type: MaterialType.transparency,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: MyLearningConstants.certificateMaxWidth,
          ),
          child: Padding(
            padding: const EdgeInsetsDirectional.all(
              AppSpacing.s4,
            ),
            // The card scrolls when a short screen leaves it too little room.
            child: SingleChildScrollView(
              child: _Card(targets: targets),
            ),
          ),
        ),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.targets});

  final List<MyLearningShareTarget> targets;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.xxl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const MyLearningCertificatePreview(),
          // Figma's 330 line inside the 358 card.
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: AppSpacing.s3Half,
            ),
            child: AppDashedDivider(
              color: Theme.of(context).colorScheme.outline,
              dash: MyLearningConstants.certificateDash,
            ),
          ),
          _Details(targets: targets),
        ],
      ),
    );
  }
}

// Figma's "Grid" and "PopUp Action" are two white pieces with no gap between
// them, so they are drawn as one 16-radius surface (two adjacent anti-aliased
// edges would show a hairline between them).
class _Details extends StatelessWidget {
  const _Details({required this.targets});

  final List<MyLearningShareTarget> targets;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _ShareGrid(targets: targets),
          const _Actions(),
        ],
      ),
    );
  }
}

// Figma's "Grid": the two share targets side by side, 14 apart, 16 round them.
class _ShareGrid extends StatelessWidget {
  const _ShareGrid({required this.targets});

  final List<MyLearningShareTarget> targets;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.all(AppSpacing.s4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.s3Half,
        children: [
          for (final target in targets)
            Expanded(child: MyLearningShareTargetTile(target: target)),
        ],
      ),
    );
  }
}

// Figma's "PopUp Action": the Download pill and "I'll Do it later" 16 apart,
// 12 under the grid.
class _Actions extends StatelessWidget {
  const _Actions();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Padding(
      padding: const EdgeInsetsDirectional.only(
        start: AppSpacing.s4,
        top: AppSpacing.s3,
        end: AppSpacing.s4,
        bottom: AppSpacing.s4,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s4,
        children: [
          AppPillButton(
            label: AppStrings.myLearningDownload.tr,
            color: colorScheme.inverseSurface,
            labelColor: colorScheme.onInverseSurface,
            trailing: AppIcon(
              AppAssets.myLearningDownload,
              size: AppIconSize.s20,
              color: colorScheme.onInverseSurface,
            ),
            onTap: showDemoNotice,
          ),
          // Answers taps across 44 high without growing the line.
          AppTapTarget(
            child: Material(
              type: MaterialType.transparency,
              child: InkWell(
                onTap: () => Navigator.of(context).pop(),
                child: Padding(
                  padding: const EdgeInsetsDirectional.symmetric(
                    horizontal: AppSpacing.s4,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: AppSpacing.s2Half,
                    children: [
                      Flexible(
                        child: Text(
                          AppStrings.myLearningLater.tr,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: colorScheme.onSurface,
                          ),
                        ),
                      ),
                      const AppIcon(
                        AppAssets.homeArrowRight,
                        size: AppIconSize.s18,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
