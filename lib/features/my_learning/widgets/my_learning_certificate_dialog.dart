// ────────────────────────────────────────────────────────────────
// MyLearningCertificateDialog
// Figma's "Certificate" card, opened by a finished course's "Claim
// Certificate" in the middle of the screen: the certificate's preview over a
// dashed seam, the networks to share it on, and the Download pill with "I'll
// Do it later" under it. Two white pieces stacked with no gap inside one
// 24-radius clip, so the corners where they meet (at the dashed seam) are
// notched like a ticket. Figma draws only the card, so it keeps 16 clear of
// the sides. Download and the share targets only answer a tap with the press
// squeeze, as there is nothing to download or share to yet;
// "I'll Do it later" (or a tap outside) closes it.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/utils/tap_feedback.dart';
import '../../../commons/widgets/dashed_line.dart';
import '../../../commons/widgets/figma_text_theme.dart';
import '../../../commons/widgets/press_area.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../course_details/widgets/course_details_pill.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/my_learning_constants.dart';
import '../models/my_learning_share_target.dart';
import '../repositories/data_repository.dart';

class MyLearningCertificateDialog extends StatelessWidget {
  const MyLearningCertificateDialog({super.key});

  static const MyLearningRepository _repository = MyLearningRepository();

  static void show() {
    Get.dialog(const MyLearningCertificateDialog());
  }

  @override
  Widget build(BuildContext context) {
    // The dialog is built under the route, outside the screen's own text theme
    // and without a Material (which the text and the ripple need).
    return Material(
      type: MaterialType.transparency,
      child: FigmaTextTheme(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: MyLearningConstants.certificateMaxWidth,
            ),
            child: Padding(
              padding: const EdgeInsetsDirectional.all(
                ThemeConstants.spacing16,
              ),
              // The card scrolls when a short screen leaves it too little room.
              child: SingleChildScrollView(
                child: _Card(targets: _repository.getShareTargets()),
              ),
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
      borderRadius: BorderRadius.circular(ThemeConstants.radius24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const _Preview(),
          // Figma's 330 line inside the 358 card.
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: ThemeConstants.spacing14,
            ),
            child: DashedLine(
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

// Figma's "Content Background": the certificate on white, 16 round, with the
// image set a touch larger than its frame and clipped by it.
class _Preview extends StatelessWidget {
  const _Preview();

  @override
  Widget build(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surfaceContainerLowest;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(ThemeConstants.radius16),
          child: AspectRatio(
            aspectRatio: MyLearningConstants.certificateAspectRatio,
            child: ColoredBox(
              color: surface,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return Stack(
                    children: [
                      PositionedDirectional(
                        start:
                            constraints.maxWidth *
                            MyLearningConstants.certificateImageStartFactor,
                        top: 0,
                        width:
                            constraints.maxWidth *
                            MyLearningConstants.certificateImageWidthFactor,
                        height:
                            constraints.maxHeight *
                            MyLearningConstants.certificateImageHeightFactor,
                        child: Image.asset(
                          AssetsConstants.myLearningCertificate,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
        // The seam falls between two device pixels, and two anti-aliased edges
        // meeting there would let the scrim show through as a hairline (and
        // fill in the dashed line's gaps). A strip of the same white across
        // the straight part of the seam, under the dashed line, covers it.
        PositionedDirectional(
          start: ThemeConstants.radius16,
          end: ThemeConstants.radius16,
          bottom: -MyLearningConstants.certificateSeamOverlap,
          height: 2 * MyLearningConstants.certificateSeamOverlap,
          child: ColoredBox(color: surface),
        ),
      ],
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
        borderRadius: BorderRadius.circular(ThemeConstants.radius16),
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
      padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: ThemeConstants.spacing14,
        children: [
          for (final target in targets)
            Expanded(child: _ShareTarget(target: target)),
        ],
      ),
    );
  }
}

class _ShareTarget extends StatelessWidget {
  const _ShareTarget({required this.target});

  final MyLearningShareTarget target;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return PressArea(
      onTap: pressOnly,
      child: Row(
        spacing: ThemeConstants.spacing12,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(ThemeConstants.radius12),
            ),
            child: Padding(
              padding: const EdgeInsetsDirectional.all(
                ThemeConstants.spacing12,
              ),
              child: SizedBox.square(
                dimension: ThemeConstants.iconSize24,
                child: Center(
                  child: HomeSvgIcon(
                    target.iconAsset,
                    size: MyLearningConstants.shareLogoSize,
                  ),
                ),
              ),
            ),
          ),
          // A narrow card or a larger text size scales the two lines down
          // instead of wrapping them.
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: ThemeConstants.spacing2,
                children: [
                  Text(
                    LabelKeys.myLearningShareOn.tr,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  Text(
                    target.name,
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
            ),
          ),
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
        start: ThemeConstants.spacing16,
        top: ThemeConstants.spacing12,
        end: ThemeConstants.spacing16,
        bottom: ThemeConstants.spacing16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: ThemeConstants.spacing16,
        children: [
          CourseDetailsPill(
            label: LabelKeys.myLearningDownload.tr,
            color: colorScheme.inverseSurface,
            labelColor: colorScheme.onInverseSurface,
            trailing: HomeSvgIcon(
              AssetsConstants.myLearningDownload,
              size: ThemeConstants.iconSize20,
              color: colorScheme.onInverseSurface,
            ),
            onTap: pressOnly,
          ),
          Material(
            type: MaterialType.transparency,
            child: InkWell(
              onTap: Get.back,
              child: Padding(
                padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: ThemeConstants.spacing16,
                ),
                child: Center(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      spacing: ThemeConstants.spacing10,
                      children: [
                        Text(
                          LabelKeys.myLearningLater.tr,
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: colorScheme.onSurface,
                          ),
                        ),
                        const HomeSvgIcon(
                          AssetsConstants.homeArrowRight,
                          size: ThemeConstants.iconSize18,
                        ),
                      ],
                    ),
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
