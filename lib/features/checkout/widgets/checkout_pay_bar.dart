// ────────────────────────────────────────────────────────────────
// CheckoutPayBar
// Figma's bottom action: a white bar with an upward shadow holding the
// "Pay Now" slide-to-pay slider.
//
// The bar adds the system navigation inset to its own bottom padding — a
// Scaffold strips that inset from the body once it has a bottom bar.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_content_width.dart';
import '../constants/checkout_constants.dart';
import 'checkout_slide_to_pay.dart';

class CheckoutPayBar extends StatelessWidget {
  const CheckoutPayBar({super.key, this.onPay});

  // Called once the slider has been slid all the way across.
  final VoidCallback? onPay;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(
              alpha: CheckoutConstants.shadowAlpha,
            ),
            offset: const Offset(0, -CheckoutConstants.shadowOffsetY),
            blurRadius: CheckoutConstants.shadowBlur,
          ),
        ],
      ),
      child: HomeContentWidth(
        shrinkWrapHeight: true,
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(
            ThemeConstants.spacing16,
            ThemeConstants.spacing16,
            ThemeConstants.spacing16,
            ThemeConstants.spacing16 + MediaQuery.paddingOf(context).bottom,
          ),
          child: CheckoutSlideToPay(onCompleted: onPay),
        ),
      ),
    );
  }
}
