String formatPrice(double price) {
  final amount = price == price.roundToDouble()
      ? price.toInt().toString()
      : price.toStringAsFixed(2);
  return '$amount ر.ق';
}
