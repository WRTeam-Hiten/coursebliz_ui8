// ────────────────────────────────────────────────────────────────
// CheckoutOrderSummary
// The price breakdown of one purchase. It stores only the inputs (the list
// price, the price being paid and the tax rate); discount, subtotal, tax and
// total are derived from them and rounded to cents.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/foundation.dart';
import 'package:foxora/core/data/models/course.dart';

@immutable
class CheckoutOrderSummary {
  const CheckoutOrderSummary({
    required this.originalPrice,
    required this.price,
    required this.taxRate,
  });

  /// The summary for buying [course] at [taxRate] (0.1 = 10%).
  factory CheckoutOrderSummary.forCourse(
    Course course, {
    required double taxRate,
  }) => CheckoutOrderSummary(
    originalPrice: course.originalPrice,
    price: course.price,
    taxRate: taxRate,
  );

  static const int _centsPerUnit = 100;

  /// The list price before the discount.
  final double originalPrice;

  /// The discounted price the course sells for.
  final double price;

  /// Share of the subtotal charged as tax, 0.1 = 10%.
  final double taxRate;

  double get discount => _toCents(originalPrice - price);

  double get subtotal => _toCents(originalPrice - discount);

  double get tax => _toCents(subtotal * taxRate);

  double get total => _toCents(subtotal + tax);

  CheckoutOrderSummary copyWith({
    double? originalPrice,
    double? price,
    double? taxRate,
  }) => CheckoutOrderSummary(
    originalPrice: originalPrice ?? this.originalPrice,
    price: price ?? this.price,
    taxRate: taxRate ?? this.taxRate,
  );

  @override
  bool operator ==(Object other) =>
      other is CheckoutOrderSummary &&
      other.originalPrice == originalPrice &&
      other.price == price &&
      other.taxRate == taxRate;

  @override
  int get hashCode => Object.hash(originalPrice, price, taxRate);

  static double _toCents(double value) =>
      (value * _centsPerUnit).roundToDouble() / _centsPerUnit;
}
