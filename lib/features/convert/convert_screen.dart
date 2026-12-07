import 'package:flutter/material.dart';
import 'package:nile_pocket/core/widgets/app_bar_title.dart';
import 'package:nile_pocket/core/currency/rates_controller.dart';
import 'package:nile_pocket/core/theme/app_theme.dart';
import 'package:nile_pocket/core/utils/formatters.dart';
import 'package:nile_pocket/features/convert/convert_controller.dart';
import 'package:nile_pocket/features/convert/widgets/amount_card.dart';
import 'package:nile_pocket/features/convert/widgets/other_currencies_list.dart';
import 'package:nile_pocket/features/convert/widgets/rates_sheet.dart';
import 'package:nile_pocket/features/convert/widgets/result_card.dart';

class ConvertScreen extends StatefulWidget {
  const ConvertScreen({super.key, required this.rates});

  /// Shared rates, created once in HomeShell.
  final RatesController rates;

  @override
  State<ConvertScreen> createState() => _ConvertScreenState();
}

class _ConvertScreenState extends State<ConvertScreen> {
  late final ConvertController _controller;
  late final TextEditingController _amountText;

  @override
  void initState() {
    super.initState();
    _controller = ConvertController(widget.rates);
    _amountText = TextEditingController(
      text: _controller.amount.toStringAsFixed(0),
    );
  }

  @override
  void dispose() {
    _amountText.dispose();
    _controller.dispose();
    super.dispose();
  }

  Future<void> _editRates() async {
    final result = await showRatesSheet(context, _controller.rates);
    if (result == null) return;
    await _controller.updateRates(egpPerUsd: result.egp, jodPerUsd: result.jod);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const AppBarTitle('Convert'),
        actions: [
          IconButton(
            tooltip: 'Edit rates',
            icon: const Icon(Icons.tune),
            onPressed: _editRates,
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: _controller,
        builder: (context, _) {
          final c = _controller;
          final unit = c.unitRate;

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: [
              AmountCard(
                textController: _amountText,
                onChanged: c.setAmountFromText,
                selected: c.from,
                onSelected: c.setFrom,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Center(
                  child: IconButton.filled(
                    onPressed: c.swap,
                    tooltip: 'Swap',
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.gold,
                      foregroundColor: AppColors.darkBrown,
                    ),
                    icon: const Icon(Icons.swap_vert),
                  ),
                ),
              ),
              ResultCard(
                valueText:
                    '${formatAmount(c.result, c.to.decimals)} ${c.to.code}',
                selected: c.to,
                onSelected: c.setTo,
              ),
              const SizedBox(height: 16),
              Center(
                child: Text(
                  '1 ${c.from.code} = ${formatAmount(unit, unit < 1 ? 4 : 3)} ${c.to.code}',
                  style: const TextStyle(
                    color: AppColors.brown,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              OtherCurrenciesList(items: c.otherValues),
              const SizedBox(height: 12),
              const Text(
                'Rates are set manually and saved on your phone. Tap the tune icon to update them.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.brown, fontSize: 12),
              ),
            ],
          );
        },
      ),
    );
  }
}
