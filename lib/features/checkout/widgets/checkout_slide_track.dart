// ────────────────────────────────────────────────────────────────
// CheckoutSlideTrack
// What the Pay Now slider draws behind its indicator, [progress] of the way
// along a track [maxExtent] long: the brand fill up to the indicator, and the
// centered "Pay Now" label, which fades as the indicator covers it and gives
// way to "Paid" as [paid] goes from 0 to 1. Fills its parent (a Stack).
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/checkout/constants/checkout_constants.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:get/get.dart';

/// The fill and the label behind the slider's indicator.
class CheckoutSlideTrack extends StatelessWidget {
  /// Draws the track with the indicator [progress] of the way along.
  const CheckoutSlideTrack({
    required this.progress,
    required this.paid,
    required this.maxExtent,
    super.key,
  });

  /// 0 = indicator at the start, 1 = at the far end (a little past while it
  /// settles).
  final double progress;

  /// How far "Pay Now" has given way to "Paid", 0 to 1.
  final double paid;

  /// How far the indicator travels from start to end.
  final double maxExtent;

  // The "Pay Now" label fades this many times faster than the indicator moves,
  // so it is gone before the indicator reaches it.
  static const double _labelFadeSpeed = 1.6;

  // The fill is clear until the indicator has moved this fraction of the track
  // out, 1 / this, and then fades up.
  static const double _fillFadeSpeed = 8;

  // The 1px outline is drawn inside the slider's 8 padding, as Figma's stroke
  // is; the fill reaches out into the padding up to the outline.
  static const double _fillInset = AppSpacing.s2 - AppStroke.thin;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final labelStyle = context.text.labelLarge;
    final offset = progress * maxExtent;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        // The brand color fills the track up to the indicator, and as far past
        // it as the track does at rest: out into the padding, inside the
        // outline.
        PositionedDirectional(
          start: -_fillInset,
          top: -_fillInset,
          bottom: -_fillInset,
          width: math.max(
            0,
            offset + CheckoutConstants.slideIndicatorSize + 2 * _fillInset,
          ),
          child: Opacity(
            opacity: (progress * _fillFadeSpeed).clamp(0.0, 1.0),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: colors.primary,
                borderRadius: BorderRadius.circular(AppRadius.pill),
              ),
            ),
          ),
        ),
        // Figma's label box ends one indicator width short of the slider's
        // end, which puts the text slightly off-center.
        Positioned.fill(
          child: Padding(
            padding: const EdgeInsetsDirectional.only(
              start: CheckoutConstants.slideIndicatorSize + AppSpacing.s3,
              end: CheckoutConstants.slideIndicatorSize,
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Opacity(
                  opacity: (1 - progress * _labelFadeSpeed).clamp(0.0, 1.0),
                  child: Text(
                    AppStrings.checkoutPayNow.tr,
                    style: labelStyle?.copyWith(color: colors.onSurface),
                  ),
                ),
                Opacity(
                  opacity: paid,
                  child: Text(
                    AppStrings.checkoutPaid.tr,
                    style: labelStyle?.copyWith(color: colors.onPrimary),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
