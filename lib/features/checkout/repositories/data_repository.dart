// ────────────────────────────────────────────────────────────────
// CheckoutRepository
// Demo checkout data, taken from the Figma design. Every method waits the
// simulated network latency (AppDelays.network); swapping in a real API only
// changes this file — the methods keep returning the same models.
// ────────────────────────────────────────────────────────────────
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/data/app_delays.dart';
import 'package:foxora/core/data/billing_repository.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/features/checkout/models/checkout_details.dart';
import 'package:foxora/features/checkout/models/checkout_order_summary.dart';
import 'package:foxora/features/checkout/models/checkout_payment_method.dart';

class CheckoutRepository {
  const CheckoutRepository();

  // Share of the subtotal charged as tax.
  static const double _taxRate = 0.10;

  static const BillingRepository _billing = BillingRepository();

  static const List<CheckoutPaymentMethod> _paymentMethods = [
    CheckoutPaymentMethod(
      type: CheckoutPaymentType.googlePay,
      name: 'Google Pay',
      iconAsset: AppAssets.checkoutGooglePay,
    ),
    CheckoutPaymentMethod(
      type: CheckoutPaymentType.paytm,
      name: 'Paytm',
      iconAsset: AppAssets.checkoutPaytm,
    ),
    CheckoutPaymentMethod(
      type: CheckoutPaymentType.phonePe,
      name: 'Phone Pe',
      iconAsset: AppAssets.checkoutPhonePe,
    ),
  ];

  /// Everything Checkout shows for buying [course]: the user's billing
  /// details (shared with the Billing Details sheet), the payment methods in
  /// display order with the user's last-used one picked, and the price
  /// breakdown, tax included. A real API throws when any of it fails to load.
  Future<CheckoutDetails> fetchDetails(Course course) async {
    // The billing details wait the network latency themselves.
    final billingInfo = await _billing.fetchBillingInfo();
    return CheckoutDetails(
      course: course,
      billingInfo: billingInfo,
      paymentMethods: _paymentMethods,
      defaultPaymentType: CheckoutPaymentType.paytm,
      summary: CheckoutOrderSummary.forCourse(course, taxRate: _taxRate),
    );
  }

  /// Charges [summary]'s total to [paymentType] for [course]. The demo
  /// accepts every payment; a real gateway throws when the charge fails.
  Future<void> placeOrder({
    required Course course,
    required CheckoutOrderSummary summary,
    required CheckoutPaymentType paymentType,
  }) async {
    await Future<void>.delayed(AppDelays.network);
  }
}
