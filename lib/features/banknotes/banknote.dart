import 'package:nile_pocket/core/currency/currency.dart';

class Banknote {
  const Banknote({required this.currency, required this.value});

  final Currency currency;
  final int value;

  /// e.g. egp_200.jpg
  String get fileName => '${currency.code.toLowerCase()}_$value.jpg';

  String get imagePath => 'assets/banknotes/$fileName';
}
