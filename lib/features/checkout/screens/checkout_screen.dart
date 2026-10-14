// ────────────────────────────────────────────────────────────────
// CheckoutScreen
// What Enroll Now opens: a pinned white top section above the scrolling
// course card, billing details, payment options and order summary, with the
// "Pay Now" bar fixed to the bottom, on the Primary/Fixed page background.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/fade_slide_in.dart';
import '../../../commons/widgets/figma_text_theme.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/routes/app_routes.dart';
import '../../home/models/home_course.dart';
import '../../home/widgets/home_content_width.dart';
import '../repositories/data_repository.dart';
import '../widgets/checkout_billing_card.dart';
import '../widgets/checkout_course_card.dart';
import '../widgets/checkout_order_summary_card.dart';
import '../widgets/checkout_pay_bar.dart';
import '../widgets/checkout_payment_card.dart';
import '../widgets/checkout_top_section.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  static const CheckoutRepository _repository = CheckoutRepository();

  // Runs once the Pay Now slider has been slid all the way across; My Course
  // opens on the course that was just bought, in Checkout's place, so Back does
  // not return to a payment that has been made.
  static void _openMyCourse(HomeCourse course) {
    Get.offNamed(AppRoutes.myCourse, arguments: course);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // The course Enroll Now was tapped on; the default only covers opening
    // the route without one.
    // This screen's own route arguments: Get.arguments would be the top
    // route's while another screen or sheet covers this one.
    final arguments = ModalRoute.settingsOf(context)?.arguments;
    final course = arguments is HomeCourse
        ? arguments
        : _repository.getCourse();
    // Dark status bar icons over the white top section (light ones in dark
    // mode, where that section is dark).
    final overlayStyle = theme.brightness == Brightness.dark
        ? SystemUiOverlayStyle.light
        : SystemUiOverlayStyle.dark;

    return FigmaTextTheme(
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: overlayStyle.copyWith(statusBarColor: Colors.transparent),
        child: Scaffold(
          // Sits on Primary/Fixed, not the theme's plain surface.
          backgroundColor: theme.colorScheme.primaryFixed,
          bottomNavigationBar: CheckoutPayBar(
            onPay: () => _openMyCourse(course),
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const CheckoutTopSection(),
              Expanded(
                child: SingleChildScrollView(
                  child: HomeContentWidth(
                    child: Padding(
                      padding: const EdgeInsetsDirectional.all(
                        ThemeConstants.spacing16,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        spacing: ThemeConstants.spacing14,
                        children: [
                          FadeSlideIn(
                            child: CheckoutCourseCard(course: course),
                          ),
                          FadeSlideIn(
                            child: CheckoutBillingCard(
                              info: _repository.getBillingInfo(),
                            ),
                          ),
                          FadeSlideIn(
                            child: CheckoutPaymentCard(
                              methods: _repository.getPaymentMethods(),
                            ),
                          ),
                          FadeSlideIn(
                            child: CheckoutOrderSummaryCard(
                              summary: _repository.getOrderSummary(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
