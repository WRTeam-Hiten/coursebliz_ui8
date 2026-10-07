// ────────────────────────────────────────────────────────────────
// PurchaseHistoryRepository
// Dummy Purchase History data, taken from the Figma design. Swapping in a real
// API only changes this file — the methods keep returning the same models.
// ────────────────────────────────────────────────────────────────
import '../models/purchase_item.dart';

class PurchaseHistoryRepository {
  const PurchaseHistoryRepository();

  List<PurchaseItem> getPurchases() => const [
    PurchaseItem(
      status: PurchaseStatus.pending,
      time: '2 Days ago',
      title: 'Basic of Illustrations Design | Crash-Course',
      price: 39.99,
      gateway: 'Rezorpay(US)',
      transactionId: '#7787JJD999SDD',
    ),
    PurchaseItem(
      status: PurchaseStatus.success,
      time: '7 Months ago',
      title: 'Basic of Illustrations Design | Crash-Course',
      price: 39.99,
      gateway: 'Rezorpay(US)',
      transactionId: '#7787JJD999SDD',
    ),
    PurchaseItem(
      status: PurchaseStatus.pending,
      time: '5 Years ago',
      title: 'Basic of Logo Design | Crash-Course',
      price: 39.99,
      gateway: 'Rezorpay(US)',
      transactionId: '#7787JJD999SDD',
    ),
  ];
}
