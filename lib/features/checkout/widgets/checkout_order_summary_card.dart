// ────────────────────────────────────────────────────────────────
// CheckoutOrderSummaryCard
// "Order Summery": price / discount / tax lines, a divider, then the
// dotted-underlined Grand Total line.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../utils/number_formatters.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/checkout_constants.dart';
import '../models/checkout_order_summary.dart';
import 'checkout_section_card.dart';

class CheckoutOrderSummaryCard extends StatelessWidget {
  const CheckoutOrderSummaryCard({super.key, required this.summary});

  final CheckoutOrderSummary summary;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.labelLarge?.copyWith(
      color: Theme.of(context).colorScheme.onSurface,
    );

    return CheckoutSectionCard(
      title: LabelKeys.checkoutOrderSummary.tr,
      leading: const HomeSvgIcon(
        AssetsConstants.checkoutReceipt,
        size: CheckoutConstants.receiptIconWidth,
        height: CheckoutConstants.receiptIconHeight,
      ),
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: ThemeConstants.spacing16,
          children: [
            _SummaryLine(
              label: LabelKeys.checkoutCoursePrice.tr,
              amount: summary.coursePrice,
              style: style,
            ),
            _SummaryLine(
              label: LabelKeys.checkoutDiscount.tr,
              amount: summary.discount,
              style: style,
            ),
            _SummaryLine(
              label: LabelKeys.checkoutTax.tr,
              amount: summary.tax,
              style: style,
            ),
          ],
        ),
        const Divider(
          height: ThemeConstants.hairlineThickness,
          thickness: ThemeConstants.hairlineThickness,
        ),
        _SummaryLine(
          label: LabelKeys.checkoutGrandTotal.tr,
          amount: summary.grandTotal,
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
      spacing: ThemeConstants.spacing6,
      children: [
        Expanded(child: Text(label, style: labelStyle ?? style)),
        Text(NumberFormatters.price(amount), style: style),
      ],
    );
  }
}
