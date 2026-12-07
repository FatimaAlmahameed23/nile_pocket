import 'package:flutter_test/flutter_test.dart';
import 'package:nile_pocket/app/app.dart';
import 'package:nile_pocket/core/currency/currency.dart';
import 'package:nile_pocket/core/currency/exchange_rates.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

void main() {
  test('ExchangeRates converts through USD', () {
    const rates = ExchangeRates(jodPerUsd: 0.5, egpPerUsd: 50);
    expect(rates.convert(10, Currency.usd, Currency.egp), 500);
    expect(rates.convert(1, Currency.jod, Currency.egp), 100);
  });

  testWidgets('App starts on the Convert tab', (tester) async {
    SharedPreferences.setMockInitialValues({});
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    await tester.pumpWidget(const NilePocketApp());
    await tester.pumpAndSettle();

    expect(find.text('Convert'), findsWidgets);
    expect(find.text('Banknotes'), findsWidgets);
  });
}
