// ────────────────────────────────────────────────────────────────
// CheckoutBillingCard
// "Billing Details": the Edit action, then name / address / mobile / country
// as small grey keys over their values. Edit opens the Billing Details sheet.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_tap_target.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/data/models/billing_info.dart';
import 'package:foxora/core/routes/app_navigator.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/checkout/widgets/billing_info_fields.dart';
import 'package:foxora/features/checkout/widgets/checkout_section_card.dart';
import 'package:get/get.dart';

class CheckoutBillingCard extends StatelessWidget {
  const CheckoutBillingCard({required this.info, super.key});

  final BillingInfo info;

  @override
  Widget build(BuildContext context) {
    return CheckoutSectionCard(
      title: AppStrings.checkoutBillingDetails.tr,
      trailing: const _EditAction(),
      children: [BillingInfoFields(info: info, spacing: AppSpacing.s4)],
    );
  }
}

// The pencil and "Edit", tappable across 44 × 44.
class _EditAction extends StatelessWidget {
  const _EditAction();

  static const double _iconWidth = 16;
  static const double _iconHeight = 14;

  @override
  Widget build(BuildContext context) {
    return AppTapTarget(
      child: InkWell(
        onTap: () => unawaited(AppNavigator.showBillingDetails()),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: AppSpacing.s1Half,
          children: [
            const AppIcon(
              AppAssets.checkoutEdit,
              size: _iconWidth,
              height: _iconHeight,
            ),
            Text(
              AppStrings.checkoutEdit.tr,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
