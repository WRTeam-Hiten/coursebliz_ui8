// ────────────────────────────────────────────────────────────────
// BillingDetailsSheet
// Figma's "Billing Details" bottom sheet, opened by the Billing Details rows
// on the Profile screen: the user's name, address, mobile number and country as
// small grey keys over their values, and the "Edit" pill on its own bar at the
// foot. The close button closes it; Edit has no screen to open yet, so it only
// answers the tap.
//
// The details are the same ones Checkout shows on its billing card.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/utils/tap_feedback.dart';
import '../../../commons/widgets/spring_bottom_sheet.dart';
import '../../../commons/widgets/info_field.dart';
import '../../../commons/widgets/sheet_frame.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../checkout/models/checkout_billing_info.dart';
import '../../checkout/repositories/data_repository.dart';
import '../../course_details/widgets/course_details_pill.dart';

class BillingDetailsSheet extends StatelessWidget {
  const BillingDetailsSheet({super.key});

  static const CheckoutRepository _repository = CheckoutRepository();

  static void show() {
    SpringBottomSheet.show(const BillingDetailsSheet());
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SheetFrame(
      title: LabelKeys.profileBillingDetails.tr,
      subtitle: LabelKeys.billingDetailsSubtitle.tr,
      body: _Body(info: _repository.getBillingInfo()),
      action: CourseDetailsPill(
        label: LabelKeys.checkoutEdit.tr,
        color: colorScheme.inverseSurface,
        labelColor: colorScheme.onInverseSurface,
        onTap: pressOnly,
      ),
    );
  }
}

// Figma's "Body": 16 padding, the four info containers 12 apart.
class _Body extends StatelessWidget {
  const _Body({required this.info});

  final CheckoutBillingInfo info;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: ThemeConstants.spacing12,
        children: [
          InfoField(label: LabelKeys.checkoutYourName.tr, value: info.name),
          InfoField(label: LabelKeys.checkoutAddress.tr, value: info.address),
          InfoField(
            label: LabelKeys.checkoutMobileNumber.tr,
            value: info.mobileNumber,
          ),
          InfoField(label: LabelKeys.checkoutCountry.tr, value: info.country),
        ],
      ),
    );
  }
}
