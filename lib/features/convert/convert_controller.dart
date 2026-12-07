import 'package:flutter/foundation.dart';
import 'package:nile_pocket/features/convert/currency.dart';
import 'package:nile_pocket/features/convert/exchange_rates.dart';
import 'package:nile_pocket/features/convert/rates_storage.dart';

class ConvertController extends ChangeNotifier {
  ConvertController({RatesStorage? storage})
      : _storage = storage ?? RatesStorage();

  final RatesStorage _storage;

  Currency from = Currency.usd;
  Currency to = Currency.egp;
  double amount = 100;
  ExchangeRates rates = ExchangeRates.defaults;

  Future<void> init() async {
    rates = await _storage.load();
    notifyListeners();
  }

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
  }) async {
    if (egpPerUsd <= 0 || jodPerUsd <= 0) return;
    rates = ExchangeRates(jodPerUsd: jodPerUsd, egpPerUsd: egpPerUsd);
    notifyListeners();
    await _storage.save(rates);
  }
}