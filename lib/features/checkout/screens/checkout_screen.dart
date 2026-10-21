// ────────────────────────────────────────────────────────────────
// CheckoutScreen
// What Enroll Now opens, on the Primary/Fixed page background: the pinned
// "Checkout" top bar above the scrolling course card, billing details,
// payment options and order summary, with the "Pay Now" slider on the sticky
// bar at the foot once the details have loaded. Opened without a course it
// shows the error state.
// Local state: the loaded details (with the error flag and request id) and
// the selected payment method.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_load_state.dart';
import 'package:foxora/commons/widgets/app_scaffold.dart';
import 'package:foxora/commons/widgets/app_scroll_body.dart';
import 'package:foxora/commons/widgets/app_sticky_bar.dart';
import 'package:foxora/commons/widgets/app_top_bar.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/core/routes/app_navigator.dart';
import 'package:foxora/features/checkout/models/checkout_details.dart';
import 'package:foxora/features/checkout/models/checkout_payment_method.dart';
import 'package:foxora/features/checkout/repositories/data_repository.dart';
import 'package:foxora/features/checkout/widgets/checkout_billing_card.dart';
import 'package:foxora/features/checkout/widgets/checkout_course_card.dart';
import 'package:foxora/features/checkout/widgets/checkout_order_summary_card.dart';
import 'package:foxora/features/checkout/widgets/checkout_payment_card.dart';
import 'package:foxora/features/checkout/widgets/checkout_slide_to_pay.dart';
import 'package:foxora/utils/formatters.dart';
import 'package:get/get.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  static const CheckoutRepository _repository = CheckoutRepository();

  // The course Enroll Now was tapped on, read from this screen's own route
  // arguments (Get.arguments would be the top route's while another screen or
  // sheet covers this one); null when the route was opened without one.
  Course? _course;
  bool _hasReadArguments = false;

  CheckoutDetails? _details;
  bool _hasError = false;
  int _requestId = 0;
  CheckoutPaymentType? _selectedPayment;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_hasReadArguments) return;
    _hasReadArguments = true;
    final arguments = ModalRoute.settingsOf(context)?.arguments;
    _course = arguments is Course ? arguments : null;
    // A missing or wrong argument cannot be retried: it is an error at once.
    if (_course == null) {
      _hasError = true;
    } else {
      unawaited(_load());
    }
  }

  // Clears the error and loads again (the error state's Try Again).
  void _retry() {
    setState(() {
      _hasError = false;
      _details = null;
    });
    unawaited(_load());
  }

  Future<void> _load() async {
    final course = _course;
    if (course == null) return;
    final requestId = ++_requestId;
    try {
      final details = await _repository.fetchDetails(course);
      if (!mounted || requestId != _requestId) return;
      setState(() {
        _details = details;
        _selectedPayment ??= details.defaultPaymentType;
      });
    } on Exception {
      if (!mounted || requestId != _requestId) return;
      setState(() => _hasError = true);
    }
  }

  // Runs once the Pay Now slider has been slid all the way across: places the
  // order with the selected method, then opens My Course on the course that
  // was just bought, in Checkout's place, so Back does not return to a payment
  // that has been made.
  Future<void> _pay() async {
    final details = _details;
    final paymentType = _selectedPayment;
    if (details == null || paymentType == null) return;
    await _repository.placeOrder(
      course: details.course,
      summary: details.summary,
      paymentType: paymentType,
    );
    if (!mounted) return;
    unawaited(
      AppNavigator.openMyCourse(course: details.course, replace: true),
    );
  }

  @override
  Widget build(BuildContext context) {
    final details = _details;

    return AppScaffold(
      topBar: AppTopBar(title: AppStrings.checkoutTitle.tr),
      bottomBar: details == null || _hasError
          ? null
          : AppStickyBar(
              showTopLine: false,
              child: CheckoutSlideToPay(
                amountLabel: NumberFormatters.price(details.summary.total),
                onCompleted: () => unawaited(_pay()),
              ),
            ),
      body: AppLoadState<CheckoutDetails>(
        data: details,
        hasError: _hasError,
        onRetry: _course == null ? null : _retry,
        builder: (context, details) => AppScrollBody.sections(
          children: [
            CheckoutCourseCard(course: details.course),
            CheckoutBillingCard(info: details.billingInfo),
            CheckoutPaymentCard(
              methods: details.paymentMethods,
              selected: _selectedPayment ?? details.defaultPaymentType,
              onSelected: (type) => setState(() => _selectedPayment = type),
            ),
            CheckoutOrderSummaryCard(summary: details.summary),
          ],
        ),
      ),
    );
  }
}
