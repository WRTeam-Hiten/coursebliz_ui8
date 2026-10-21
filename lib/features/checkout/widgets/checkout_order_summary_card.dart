// ────────────────────────────────────────────────────────────────
// CheckoutOrderSummaryCard
// "Order Summery": list price / discount / tax lines, a divider, then the
// dotted-underlined Grand Total line. Every amount comes from the
// CheckoutOrderSummary getters; the card only formats them.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/checkout/models/checkout_order_summary.dart';
import 'package:foxora/features/checkout/widgets/checkout_section_card.dart';
import 'package:foxora/utils/formatters.dart';
import 'package:get/get.dart';

class CheckoutOrderSummaryCard extends StatelessWidget {
  const CheckoutOrderSummaryCard({required this.summary, super.key});

  final CheckoutOrderSummary summary;

  static const double _receiptWidth = 20.571;
  static const double _receiptHeight = 18;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.labelLarge?.copyWith(
      color: Theme.of(context).colorScheme.onSurface,
    );

    return CheckoutSectionCard(
      title: AppStrings.checkoutOrderSummary.tr,
      leading: const AppIcon(
        AppAssets.checkoutReceipt,
        size: _receiptWidth,
        height: _receiptHeight,
      ),
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.s4,
          children: [
            _SummaryLine(
              label: AppStrings.checkoutCoursePrice.tr,
              amount: summary.originalPrice,
              style: style,
            ),
            _SummaryLine(
              label: AppStrings.checkoutDiscount.tr,
              amount: summary.discount,
              style: style,
            ),
            _SummaryLine(
              label: AppStrings.checkoutTax.tr,
              amount: summary.tax,
              style: style,
            ),
          ],
        ),
        const Divider(
          height: AppStroke.hairline,
          thickness: AppStroke.hairline,
        ),
        _SummaryLine(
          label: AppStrings.checkoutGrandTotal.tr,
          amount: summary.total,
          style: style,
          labelStyle: style?.copyWith(
            decoration: TextDecoration.underline,
            decorationStyle: TextDecorationStyle.dotted,
            decorationColor: style.color,
          ),
        ),
      ],
    );
  }
}

class _SummaryLine extends StatelessWidget {
  const _SummaryLine({
    required this.label,
    required this.amount,
    required this.style,
    this.labelStyle,
  });

  final String label;
  final double amount;
  final TextStyle? style;
  final TextStyle? labelStyle;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.s1Half,
      children: [
        Expanded(child: Text(label, style: labelStyle ?? style)),
        Text(NumberFormatters.price(amount), style: style),
      ],
    );
  }
}
