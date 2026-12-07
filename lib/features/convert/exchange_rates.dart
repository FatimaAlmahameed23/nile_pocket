import 'package:nile_pocket/features/convert/currency.dart';

/// How many units of each currency equal 1 USD.
class ExchangeRates {
  const ExchangeRates({required this.jodPerUsd, required this.egpPerUsd});

  /// JOD is pegged (~0.709). EGP is a placeholder: set the real rate in the app.
  static const defaults = ExchangeRates(jodPerUsd: 0.709, egpPerUsd: 54.02);

  final double jodPerUsd;
  final double egpPerUsd;

  double perUsd(Currency c) => switch (c) {
    Currency.usd => 1.0,
    Currency.jod => jodPerUsd,
    Currency.egp => egpPerUsd,
  };

  /// Converts through USD as the base currency.
  double convert(double amount, Currency from, Currency to) =>
      amount / perUsd(from) * perUsd(to);
}
