// How far a purchase has got. Drives the status chip and whether the card
// offers the invoice and refund buttons.
enum PurchaseStatus { pending, success }

// One purchase: when it was made, what was bought, what it cost and how it
// was paid.
class PurchaseItem {
  const PurchaseItem({
    required this.status,
    required this.time,
    required this.title,
    required this.price,
    required this.gateway,
    required this.transactionId,
  });

  final PurchaseStatus status;

  // Content from the backend, not translation keys; `time` is the label the
  // server (or the repository) already formatted ("2 Days ago").
  final String time;
  final String title;
  final double price;
  final String gateway;
  final String transactionId;

  // Only a completed purchase has an invoice to download or a refund to ask
  // for.
  bool get hasActions => status == PurchaseStatus.success;
}
