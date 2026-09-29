// ────────────────────────────────────────────────────────────────
// CheckoutRepository
// Dummy checkout data, taken from the Figma design. Swapping in a real API
// only changes this file — the methods keep returning the same models.
// ────────────────────────────────────────────────────────────────
import '../../../core/constants/assets_constants.dart';
import '../../home/models/home_course.dart';
import '../models/checkout_billing_info.dart';
import '../models/checkout_order_summary.dart';
import '../models/checkout_payment_method.dart';

class CheckoutRepository {
  const CheckoutRepository();

  HomeCourse getCourse() => const HomeCourse(
    imageAsset: AssetsConstants.homeCourseFigma,
    title: 'Basic of Illustrations Design | Crash-Course',
    rating: 4.5,
    durationDays: 12,
    students: 12300,
    price: 39.99,
    originalPrice: 60.99,
  );

  CheckoutBillingInfo getBillingInfo() => const CheckoutBillingInfo(
    name: 'Jimmy Logen',
    address: '367 Logen House Silicon valley Road, San Francisco - USA',
    mobileNumber: '+1 923456787',
    country: 'United State - (California)',
  );

  List<CheckoutPaymentMethod> getPaymentMethods() => const [
    CheckoutPaymentMethod(
      name: 'Google Pay',
      iconAsset: AssetsConstants.checkoutGooglePay,
    ),
    CheckoutPaymentMethod(
      name: 'Paytm',
      iconAsset: AssetsConstants.checkoutPaytm,
      isSelected: true,
    ),
    CheckoutPaymentMethod(
      name: 'Phone Pe',
      iconAsset: AssetsConstants.checkoutPhonePe,
    ),
  ];

  CheckoutOrderSummary getOrderSummary() => const CheckoutOrderSummary(
    coursePrice: 60.99,
    discount: 29,
    tax: 10,
    grandTotal: 39,
  );
}
