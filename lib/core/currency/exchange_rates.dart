import 'package:nile_pocket/core/currency/currency.dart';

/// How many units of each currency equal 1 USD.
/// USD is the base, so every conversion goes through it.
class ExchangeRates {
  const ExchangeRates({required this.jodPerUsd, required this.egpPerUsd});

  /// Used until the user saves their own rates in the Convert tab.
  /// JOD is pegged to USD; EGP floats, so update it from your exchange office.
  static const defaults = ExchangeRates(jodPerUsd: 0.709, egpPerUsd: 54.02);

  final double jodPerUsd;
  final double egpPerUsd;

  /// Units of [c] that 1 USD buys.
  double perUsd(Currency c) => switch (c) {
        Currency.usd => 1.0,
        Currency.jod => jodPerUsd,
        Currency.egp => egpPerUsd,
      };

  /// amount in [from] → USD → [to]
  double convert(double amount, Currency from, Currency to) =>
      amount / perUsd(from) * perUsd(to);
}