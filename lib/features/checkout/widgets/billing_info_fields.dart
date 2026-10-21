// ────────────────────────────────────────────────────────────────
// BillingInfoFields
// The user's billing details as Figma's "Info Container"s: name, address,
// mobile number and country, each a small grey key over its value, [spacing]
// apart (Checkout's billing card and the Billing Details sheet).
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_info_field.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/data/models/billing_info.dart';
import 'package:get/get.dart';

/// The four billing detail fields of [info].
class BillingInfoFields extends StatelessWidget {
  /// Lists [info]'s fields [spacing] apart.
  const BillingInfoFields({
    required this.info,
    required this.spacing,
    super.key,
  });

  /// The details to show.
  final BillingInfo info;

  /// The space between two fields.
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: spacing,
      children: [
        AppInfoField(label: AppStrings.checkoutYourName.tr, value: info.name),
        AppInfoField(label: AppStrings.checkoutAddress.tr, value: info.address),
        AppInfoField(
          label: AppStrings.checkoutMobileNumber.tr,
          value: info.mobileNumber,
        ),
        AppInfoField(label: AppStrings.checkoutCountry.tr, value: info.country),
      ],
    );
  }
}
