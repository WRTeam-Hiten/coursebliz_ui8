// ────────────────────────────────────────────────────────────────
// CheckoutBillingCard
// "Billing Details": the Edit action, then name / address / mobile / country
// as small grey keys over their values. Edit opens the Billing Details sheet.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/info_field.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../billing_details/widgets/billing_details_sheet.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/checkout_constants.dart';
import '../models/checkout_billing_info.dart';
import 'checkout_section_card.dart';

class CheckoutBillingCard extends StatelessWidget {
  const CheckoutBillingCard({super.key, required this.info});

  final CheckoutBillingInfo info;

  @override
  Widget build(BuildContext context) {
    return CheckoutSectionCard(
      title: LabelKeys.checkoutBillingDetails.tr,
      trailing: const _EditAction(),
      children: [
        InfoField(label: LabelKeys.checkoutYourName.tr, value: info.name),
        InfoField(label: LabelKeys.checkoutAddress.tr, value: info.address),
        InfoField(
          label: LabelKeys.checkoutMobileNumber.tr,
          value: info.mobileNumber,
        ),
        InfoField(label: LabelKeys.checkoutCountry.tr, value: info.country),
      ],
    );
  }
}

class _EditAction extends StatelessWidget {
  const _EditAction();

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: BillingDetailsSheet.show,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: ThemeConstants.spacing6,
        children: [
          const HomeSvgIcon(
            AssetsConstants.checkoutEdit,
            size: CheckoutConstants.editIconWidth,
            height: CheckoutConstants.editIconHeight,
          ),
          Text(
            LabelKeys.checkoutEdit.tr,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
