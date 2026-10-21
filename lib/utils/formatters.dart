import 'package:foxora/core/constants/app_strings.dart';
import 'package:get/get.dart';

class NumberFormatters {
  NumberFormatters._();

  static const int _thousand = 1000;
  static const int _ratingDecimals = 1;
  static const int _priceDecimals = 2;
  static const int _groupSize = 3;

  static String rating(double value) => value.toStringAsFixed(_ratingDecimals);

  // 12300 -> "12.3k", 1000 -> "1k", 950 -> "950".
  static String compactCount(int value) {
    if (value < _thousand) return '$value';
    final thousands = (value / _thousand).toStringAsFixed(_ratingDecimals);
    final trimmed = thousands.endsWith('.0')
        ? thousands.substring(0, thousands.length - 2)
        : thousands;
    return AppStrings.compactThousands.trParams({'count': trimmed});
  }

  static String price(double value) => AppStrings.priceFormat.trParams({
    'amount': value.toStringAsFixed(_priceDecimals),
  });

  // 1256 -> "1,256", 1234567 -> "1,234,567".
  static String grouped(int value) {
    final digits = '$value';
    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % _groupSize == 0) buffer.write(',');
      buffer.write(digits[i]);
    }
    return buffer.toString();
  }

  // 90 -> "90%".
  static String percent(int value) =>
      AppStrings.percentFormat.trParams({'count': '$value'});
}
