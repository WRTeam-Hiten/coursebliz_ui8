import 'package:get/get.dart';

import '../core/constants/label_keys.dart';

class NumberFormatters {
  NumberFormatters._();

  static const int _thousand = 1000;
  static const int _ratingDecimals = 1;
  static const int _priceDecimals = 2;

  static String rating(double value) => value.toStringAsFixed(_ratingDecimals);

  // 12300 -> "12.3k", 1000 -> "1k", 950 -> "950".
  static String compactCount(int value) {
    if (value < _thousand) return '$value';
    final thousands = (value / _thousand).toStringAsFixed(_ratingDecimals);
    final trimmed = thousands.endsWith('.0')
        ? thousands.substring(0, thousands.length - 2)
        : thousands;
    return LabelKeys.compactThousands.trParams({'count': trimmed});
  }

  static String price(double value) => LabelKeys.priceFormat.trParams({
    'amount': value.toStringAsFixed(_priceDecimals),
  });
}
