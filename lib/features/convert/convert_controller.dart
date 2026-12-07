import 'package:flutter/foundation.dart';
import 'package:nile_pocket/core/currency/currency.dart';
import 'package:nile_pocket/core/currency/exchange_rates.dart';
import 'package:nile_pocket/core/currency/rates_controller.dart';

class ConvertController extends ChangeNotifier {
  ConvertController(this._rates) {
    _rates.addListener(notifyListeners);
  }

  final RatesController _rates;

  Currency from = Currency.usd;
  Currency to = Currency.egp;
  double amount = 100;

  ExchangeRates get rates => _rates.rates;

  double get result => rates.convert(amount, from, to);

  double get unitRate => rates.convert(1, from, to);

  List<({Currency currency, double value})> get otherValues => [
        for (final c in Currency.values)
          if (c != from) (currency: c, value: rates.convert(amount, from, c)),
      ];

  void setAmountFromText(String text) {
    amount = double.tryParse(text) ?? 0;
    notifyListeners();
  }

  void setFrom(Currency c) {
    if (c == to) to = from;
    from = c;
    notifyListeners();
  }

  void setTo(Currency c) {
    if (c == from) from = to;
    to = c;
    notifyListeners();
  }

  void swap() {
    final t = from;
    from = to;
    to = t;
    notifyListeners();
  }

  Future<void> updateRates({
    required double egpPerUsd,
    required double jodPerUsd,
  }) =>
      _rates.update(egpPerUsd: egpPerUsd, jodPerUsd: jodPerUsd);

  @override
  void dispose() {
    _rates.removeListener(notifyListeners);
    super.dispose();
  }
}