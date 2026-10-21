// ────────────────────────────────────────────────────────────────
// BillingRepository
// The signed-in user's saved billing details, shared by Checkout's billing card
// and the Billing Details sheet. Swapping in a real API only changes this
// file — the methods keep returning the same model.
//
// fetchBillingInfo waits the simulated network latency (AppDelays.network)
// before it answers, like a real request would.
// ────────────────────────────────────────────────────────────────
import 'package:foxora/core/data/app_delays.dart';
import 'package:foxora/core/data/models/billing_info.dart';

class BillingRepository {
  const BillingRepository();

  static const BillingInfo _info = BillingInfo(
    name: 'Noah Thompson',
    address: '367 Hayes Street, San Francisco, CA 94102',
    mobileNumber: '+1 (415) 555-0132',
    country: 'United States (California)',
  );

  /// The user's saved billing details, after the network delay.
  Future<BillingInfo> fetchBillingInfo() async {
    await Future<void>.delayed(AppDelays.network);
    return _info;
  }
}
