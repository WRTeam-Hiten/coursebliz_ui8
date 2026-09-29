class CheckoutPaymentMethod {
  const CheckoutPaymentMethod({
    required this.name,
    required this.iconAsset,
    this.isSelected = false,
  });

  final String name;
  final String iconAsset;
  final bool isSelected;
}
