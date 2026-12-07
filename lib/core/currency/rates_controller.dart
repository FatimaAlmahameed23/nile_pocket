import 'package:flutter/foundation.dart';
import 'package:nile_pocket/core/currency/exchange_rates.dart';
import 'package:nile_pocket/core/currency/rates_storage.dart';

/// One instance for the whole app. Convert edits it, Banknotes reads it.
class RatesController extends ChangeNotifier {
  RatesController({RatesStorage? storage})
      : _storage = storage ?? RatesStorage();

  final RatesStorage _storage;
  ExchangeRates _rates = ExchangeRates.defaults;

  ExchangeRates get rates => _rates;

  Future<void> load() async {
    _rates = await _storage.load();
    notifyListeners();
  }

  Future<void> update({
    required double egpPerUsd,
    required double jodPerUsd,
  }) async {
    if (egpPerUsd <= 0 || jodPerUsd <= 0) return;
    _rates = ExchangeRates(jodPerUsd: jodPerUsd, egpPerUsd: egpPerUsd);
    notifyListeners();
    await _storage.save(_rates);
  }
}