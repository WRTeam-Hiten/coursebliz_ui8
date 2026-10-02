// ────────────────────────────────────────────────────────────────
// HomePriceRow
// Brand-colored price followed by the struck-through original price, 6 apart
// unless `spacing` says otherwise.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../core/constants/theme_constants.dart';
import '../../../utils/number_formatters.dart';

class HomePriceRow extends StatelessWidget {
  const HomePriceRow({
    super.key,
    required this.price,
    required this.originalPrice,
    required this.priceStyle,
    required this.originalPriceStyle,
    this.spacing = ThemeConstants.spacing6,
  });

  final double price;
  final double originalPrice;
  final TextStyle? priceStyle;
  final TextStyle? originalPriceStyle;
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
