import 'package:flutter/foundation.dart';
import 'package:nile_pocket/core/currency/currency.dart';
import 'package:nile_pocket/core/currency/exchange_rates.dart';
import 'package:nile_pocket/core/currency/rates_controller.dart';
import 'package:nile_pocket/features/banknotes/banknote.dart';
import 'package:nile_pocket/features/banknotes/banknotes_data.dart';

class BanknotesController extends ChangeNotifier {
  BanknotesController(this._rates) {
    _rates.addListener(notifyListeners);
  }

  final RatesController _rates;

  Currency selected = Currency.egp;

  ExchangeRates get rates => _rates.rates;

  List<Banknote> get notes => banknotesFor(selected);

  /// What one note is worth in each of the other currencies.
  List<({Currency currency, double value})> equivalentsOf(Banknote note) => [
        for (final c in Currency.values)
          if (c != note.currency)
            (
              currency: c,
              value: rates.convert(note.value.toDouble(), note.currency, c),
            ),
      ];

  void select(Currency c) {
    if (c == selected) return;
    selected = c;
    notifyListeners();
  }

  @override
  void dispose() {
    _rates.removeListener(notifyListeners);
    super.dispose();
  }
}