// ────────────────────────────────────────────────────────────────
// CheckoutDetails
// Everything the Checkout screen shows for one purchase: the course, the
// user's billing details, the payment methods on offer (and the one picked to
// begin with) and the price breakdown.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/foundation.dart';
import 'package:foxora/core/data/models/billing_info.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/features/checkout/models/checkout_order_summary.dart';
import 'package:foxora/features/checkout/models/checkout_payment_method.dart';

@immutable
class CheckoutDetails {
  const CheckoutDetails({
    required this.course,
    required this.billingInfo,
    required this.paymentMethods,
    required this.defaultPaymentType,
    required this.summary,
  });

  final Course course;
  final BillingInfo billingInfo;

  /// The methods offered, in display order.
  final List<CheckoutPaymentMethod> paymentMethods;

  /// The method selected when Checkout opens (the user's last-used one).
  final CheckoutPaymentType defaultPaymentType;
  final CheckoutOrderSummary summary;

  CheckoutDetails copyWith({
    Course? course,
    BillingInfo? billingInfo,
    List<CheckoutPaymentMethod>? paymentMethods,
    CheckoutPaymentType? defaultPaymentType,
    CheckoutOrderSummary? summary,
  }) => CheckoutDetails(
    course: course ?? this.course,
    billingInfo: billingInfo ?? this.billingInfo,
    paymentMethods: paymentMethods ?? this.paymentMethods,
    defaultPaymentType: defaultPaymentType ?? this.defaultPaymentType,
    summary: summary ?? this.summary,
  );

  @override
  bool operator ==(Object other) =>
      other is CheckoutDetails &&
      other.course == course &&
      other.billingInfo == billingInfo &&
      listEquals(other.paymentMethods, paymentMethods) &&
      other.defaultPaymentType == defaultPaymentType &&
      other.summary == summary;

  @override
  int get hashCode => Object.hash(
    course,
    billingInfo,
    Object.hashAll(paymentMethods),
    defaultPaymentType,
    summary,
  );
}
