// ────────────────────────────────────────────────────────────────
// PurchaseHistoryRepository
// Demo Purchase History, laid out like the Figma design: the courses in My
// Learning, plus one payment still being processed, timed back from the
// moment they are fetched. Swapping in a real API only changes this file; the
// method keeps returning the same models.
// ────────────────────────────────────────────────────────────────
import 'package:foxora/core/data/app_delays.dart';
import 'package:foxora/features/purchase_history/models/purchase_item.dart';

class PurchaseHistoryRepository {
  const PurchaseHistoryRepository();

  /// The user's purchases, newest first, after the network delay. An empty
  /// list means nothing was bought yet. Throws when the server cannot be
  /// reached.
  Future<List<PurchaseItem>> fetchPurchases() async {
    await Future<void>.delayed(AppDelays.network);
    final now = DateTime.now();
    DateTime ago({int minutes = 0, int days = 0}) =>
        now.subtract(Duration(minutes: minutes, days: days));

    return [
      PurchaseItem(
        status: PurchaseStatus.pending,
        purchasedAt: ago(minutes: 12),
        title: 'Basic of Art Design | Beginner Friendly',
        price: 49.99,
        gateway: 'Stripe (US)',
        transactionId: '#4821KQD730PLM',
      ),
      PurchaseItem(
        status: PurchaseStatus.success,
        purchasedAt: ago(days: 3),
        title: 'Product Design Basics | From Idea to Interface',
        price: 54.99,
        gateway: 'PayPal (US)',
        transactionId: '#9035RTX218HVA',
      ),
      PurchaseItem(
        status: PurchaseStatus.success,
        purchasedAt: ago(days: 21),
        title: 'Advance UX Design Crash Course | Figma',
        price: 49.99,
        gateway: 'Stripe (US)',
        transactionId: '#2674BNW905QZE',
      ),
      PurchaseItem(
        status: PurchaseStatus.success,
        purchasedAt: ago(days: 61),
        title: 'Basic of Illustrations Design | Crash-Course',
        price: 34.99,
        gateway: 'Razorpay (IN)',
        transactionId: '#7150MCJ463YTU',
      ),
      PurchaseItem(
        status: PurchaseStatus.success,
        purchasedAt: ago(days: 152),
        title: 'Advance Graphic Design Crash Course',
        price: 59.99,
        gateway: 'Stripe (US)',
        transactionId: '#3398HFL172GKS',
      ),
      PurchaseItem(
        status: PurchaseStatus.success,
        purchasedAt: ago(days: 243),
        title: 'Basic Of Graphics and Assets Design',
        price: 24.99,
        gateway: 'PayPal (US)',
        transactionId: '#6512ZPE847WNC',
      ),
      PurchaseItem(
        status: PurchaseStatus.success,
        purchasedAt: ago(days: 370),
        title: 'Advance Marketing and Social Engagement Skills',
        price: 44.99,
        gateway: 'Razorpay (IN)',
        transactionId: '#8247VGA391DRT',
      ),
    ];
  }
}
