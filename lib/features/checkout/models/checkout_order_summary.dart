class CheckoutOrderSummary {
  const CheckoutOrderSummary({
    required this.coursePrice,
    required this.discount,
    required this.tax,
    required this.grandTotal,
  });

  final double coursePrice;
  final double discount;
  final double tax;
  final double grandTotal;
}
