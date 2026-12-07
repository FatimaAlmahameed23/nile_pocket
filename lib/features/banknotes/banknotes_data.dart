import 'package:nile_pocket/core/currency/currency.dart';
import 'package:nile_pocket/features/banknotes/banknote.dart';

/// Banknotes commonly used today, smallest first.
const Map<Currency, List<int>> _noteValues = {
  Currency.egp: [5, 10, 20, 50, 100, 200],
  Currency.jod: [1, 5, 10, 20, 50],
  Currency.usd: [1, 2, 5, 10, 20, 50, 100],
};

List<Banknote> banknotesFor(Currency currency) => [
      for (final v in _noteValues[currency] ?? const <int>[])
        Banknote(currency: currency, value: v),
    ];