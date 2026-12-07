/// 1234567.891 -> "1,234,567.89" (with the given decimals)
String formatAmount(double value, int decimals) {
  final parts = value.toStringAsFixed(decimals).split('.');
  final whole = parts[0].replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (m) => ',',
  );
  return decimals == 0 ? whole : '$whole.${parts[1]}';
}