// ────────────────────────────────────────────────────────────────
// BillingDetailsSheet
// Figma's "Billing Details" bottom sheet (AppSheetFrame), opened by the
// Billing Details row on the Profile screen and Edit on Checkout's billing
// card: the user's name, address, mobile number and country as small grey
// keys over their values (BillingInfoFields, the same block the billing card
// shows), and the "Edit" pill on its own bar at the foot. The close button
// closes it; Edit shows the demo notice.
// Local state: the loaded details (with the error flag and request id).
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_bottom_sheet.dart';
import 'package:foxora/commons/widgets/app_load_state.dart';
import 'package:foxora/commons/widgets/app_pill_button.dart';
import 'package:foxora/commons/widgets/app_sheet_frame.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/data/billing_repository.dart';
import 'package:foxora/core/data/models/billing_info.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/checkout/widgets/billing_info_fields.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:foxora/utils/tap_feedback.dart';
import 'package:get/get.dart';

class BillingDetailsSheet extends StatefulWidget {
  const BillingDetailsSheet({super.key});

  /// Opens the sheet; completes when it is closed.
  static Future<void> show() =>
      AppBottomSheet.show<void>(const BillingDetailsSheet());

  @override
  State<BillingDetailsSheet> createState() => _BillingDetailsSheetState();
}

class _BillingDetailsSheetState extends State<BillingDetailsSheet> {
  static const BillingRepository _repository = BillingRepository();

  BillingInfo? _info;
  bool _hasError = false;
  int _requestId = 0;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  // Clears the error and loads again (the error state's Try Again).
  void _retry() {
    setState(() {
      _hasError = false;
      _info = null;
    });
    unawaited(_load());
  }

  Future<void> _load() async {
    final requestId = ++_requestId;
    try {
      final info = await _repository.fetchBillingInfo();
      if (!mounted || requestId != _requestId) return;
      setState(() => _info = info);
    } on Exception {
      if (!mounted || requestId != _requestId) return;
      setState(() => _hasError = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return AppSheetFrame(
      title: AppStrings.profileBillingDetails.tr,
      subtitle: AppStrings.billingDetailsSubtitle.tr,
      body: AppLoadState<BillingInfo>(
        data: _info,
        hasError: _hasError,
        onRetry: _retry,
        // Figma's "Body": 16 padding, the four info containers 12 apart.
        builder: (context, info) => SingleChildScrollView(
          padding: const EdgeInsetsDirectional.all(AppSpacing.s4),
          child: BillingInfoFields(info: info, spacing: AppSpacing.s3),
        ),
      ),
      action: AppPillButton(
        label: AppStrings.checkoutEdit.tr,
        color: colors.inverseSurface,
        labelColor: colors.onInverseSurface,
        onTap: showDemoNotice,
      ),
    );
  }
}
