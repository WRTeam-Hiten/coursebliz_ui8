import 'package:flutter/foundation.dart';

// How far a purchase has got. Drives the status chip and whether the card
// offers the invoice and refund buttons.
enum PurchaseStatus { pending, success }

// One purchase: when it was made, what was bought, what it cost and how it
// was paid.
@immutable
class PurchaseItem {
  const PurchaseItem({
    required this.status,
    required this.purchasedAt,
    required this.title,
    required this.price,
    required this.gateway,
    required this.transactionId,
  });

  final PurchaseStatus status;

  // When the purchase was made; the card shows it relative to now.
  final DateTime purchasedAt;

  // Content from the backend, not translation keys.
  final String title;
  final double price;
  final String gateway;
  final String transactionId;

  // Only a completed purchase has an invoice to download or a refund to ask
  // for.
  bool get hasActions => status == PurchaseStatus.success;

  PurchaseItem copyWith({
    PurchaseStatus? status,
    DateTime? purchasedAt,
    String? title,
    double? price,
    String? gateway,
    String? transactionId,
  }) => PurchaseItem(
    status: status ?? this.status,
    purchasedAt: purchasedAt ?? this.purchasedAt,
    title: title ?? this.title,
    price: price ?? this.price,
    gateway: gateway ?? this.gateway,
    transactionId: transactionId ?? this.transactionId,
  );

  @override
  bool operator ==(Object other) =>
      other is PurchaseItem &&
      other.status == status &&
      other.purchasedAt == purchasedAt &&
      other.title == title &&
      other.price == price &&
      other.gateway == gateway &&
      other.transactionId == transactionId;

  @override
  int get hashCode =>
      Object.hash(status, purchasedAt, title, price, gateway, transactionId);
}
