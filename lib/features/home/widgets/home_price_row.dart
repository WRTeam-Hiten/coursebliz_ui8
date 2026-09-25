// ────────────────────────────────────────────────────────────────
// HomePriceRow
// Brand-colored price followed by the struck-through original price.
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
  });

  final double price;
  final double originalPrice;
  final TextStyle? priceStyle;
  final TextStyle? originalPriceStyle;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      spacing: ThemeConstants.spacing6,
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
