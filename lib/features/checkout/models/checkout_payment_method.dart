// ────────────────────────────────────────────────────────────────
// CheckoutPaymentMethod
// One payment option Checkout offers: its type, its brand name and its logo.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/foundation.dart';

/// The payment methods Checkout offers.
enum CheckoutPaymentType { googlePay, paytm, phonePe }

@immutable
class CheckoutPaymentMethod {
  const CheckoutPaymentMethod({
    required this.type,
    required this.name,
    required this.iconAsset,
  });

  final CheckoutPaymentType type;

  /// A brand name, shown as is in every language.
  final String name;
  final String iconAsset;

  CheckoutPaymentMethod copyWith({
    CheckoutPaymentType? type,
    String? name,
    String? iconAsset,
  }) => CheckoutPaymentMethod(
    type: type ?? this.type,
    name: name ?? this.name,
    iconAsset: iconAsset ?? this.iconAsset,
  );

  @override
  bool operator ==(Object other) =>
      other is CheckoutPaymentMethod &&
      other.type == type &&
      other.name == name &&
      other.iconAsset == iconAsset;

  @override
  int get hashCode => Object.hash(type, name, iconAsset);
}
