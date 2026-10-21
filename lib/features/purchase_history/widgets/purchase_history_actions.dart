// ────────────────────────────────────────────────────────────────
// PurchaseHistoryActions
// The two equal card buttons under a completed purchase: "Download Invoice" on
// the brand tint and "Request Refund" outlined on the neutral one. Invoices
// and refunds need a backend, so each tap shows the demo notice.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_button.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/utils/tap_feedback.dart';
import 'package:get/get.dart';

class PurchaseHistoryActions extends StatelessWidget {
  const PurchaseHistoryActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.s3,
      children: [
        Expanded(
          child: AppButton.small(
            label: AppStrings.purchaseHistoryDownloadInvoice.tr,
            onPressed: showDemoNotice,
          ),
        ),
        Expanded(
          child: AppButton.smallOutlined(
            label: AppStrings.purchaseHistoryRequestRefund.tr,
            onPressed: showDemoNotice,
          ),
        ),
      ],
    );
  }
}
