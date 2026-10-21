// ────────────────────────────────────────────────────────────────
// CheckoutSlideThumb
// The Pay Now slider's round indicator: the dark circle with the forward
// arrow, which gives way to a check as [paid] goes from 0 to 1 (a disc in the
// circle's color covers the arrow as it fades in, and the check grows on it).
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/core/theme/app_svg_colors.dart';
import 'package:foxora/features/checkout/constants/checkout_constants.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';

/// The slider's indicator, turning from an arrow into a check.
class CheckoutSlideThumb extends StatelessWidget {
  /// Draws the indicator [paid] of the way to the check.
  const CheckoutSlideThumb({required this.paid, super.key});

  /// 0 shows the arrow, 1 the check.
  final double paid;

  // The check starts at this share of its size and grows as the arrow gives
  // way to it.
  static const double _checkStartScale = 0.6;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isDark = context.isDark;
    // The circle follows onSurface, which is near-white in dark mode, and the
    // arrow's light tint (onPrimary) would vanish on it, so there the arrow and
    // the check that replaces it take the page black instead.
    final onIndicator = isDark ? colors.surface : colors.onPrimary;

    return SizedBox.square(
      dimension: CheckoutConstants.slideIndicatorSize,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AppIcon(
            AppAssets.checkoutSlideIndicator,
            size: CheckoutConstants.slideIndicatorSize,
            recolor: isDark
                ? {AppSvgColors.exportedPrimary90: colors.surface}
                : null,
          ),
          Opacity(
            opacity: paid,
            child: DecoratedBox(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: colors.onSurface,
              ),
              child: const SizedBox.square(
                dimension: CheckoutConstants.slideIndicatorSize,
              ),
            ),
          ),
          Opacity(
            opacity: paid,
            child: Transform.scale(
              scale: _checkStartScale + (1 - _checkStartScale) * paid,
              child: AppIcon(
                AppAssets.myStreakCheck,
                size: AppIconSize.s24,
                color: onIndicator,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
