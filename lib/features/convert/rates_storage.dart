import 'package:shared_preferences/shared_preferences.dart';
import 'package:nile_pocket/features/convert/exchange_rates.dart';

class RatesStorage {
  static const _jodKey = 'jod_per_usd';
  static const _egpKey = 'egp_per_usd';

  Future<ExchangeRates> load() async {
    final prefs = await SharedPreferences.getInstance();
    return ExchangeRates(
      jodPerUsd: prefs.getDouble(_jodKey) ?? ExchangeRates.defaults.jodPerUsd,
      egpPerUsd: prefs.getDouble(_egpKey) ?? ExchangeRates.defaults.egpPerUsd,
    );
  }

  Future<void> save(ExchangeRates rates) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_jodKey, rates.jodPerUsd);
    await prefs.setDouble(_egpKey, rates.egpPerUsd);
  }
}