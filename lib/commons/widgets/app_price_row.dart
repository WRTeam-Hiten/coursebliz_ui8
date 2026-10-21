// ────────────────────────────────────────────────────────────────
// AppPriceRow
// Brand-colored price followed by the struck-through original price, 6 apart
// unless `spacing` says otherwise.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/utils/formatters.dart';

/// A price in the brand color beside the struck-through original price.
class AppPriceRow extends StatelessWidget {
  /// Shows [price] and [originalPrice].
  const AppPriceRow({
    required this.price,
    required this.originalPrice,
    required this.priceStyle,
    required this.originalPriceStyle,
    super.key,
    this.spacing = AppSpacing.s1Half,
  });

  /// The price paid.
  final double price;

  /// The price before the discount.
  final double originalPrice;

  /// The price's text style (colored by the row).
  final TextStyle? priceStyle;

  /// The original price's text style (colored and struck through by the row).
  final TextStyle? originalPriceStyle;

  /// The gap between the two.
  final double spacing;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      spacing: spacing,
      children: [
        Text(
          NumberFormatters.price(price),
          style: priceStyle?.copyWith(color: colorScheme.primary),
        ),
        Text(
          NumberFormatters.price(originalPrice),
          style: originalPriceStyle?.copyWith(
            color: colorScheme.onSurfaceVariant,
            decoration: TextDecoration.lineThrough,
            decorationColor: colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
