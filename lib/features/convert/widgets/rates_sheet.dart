import 'package:flutter/material.dart';
import 'package:nile_pocket/core/theme/app_theme.dart';
import 'package:nile_pocket/features/convert/exchange_rates.dart';

/// Returns the new rates, or null if the user dismissed the sheet.
Future<({double egp, double jod})?> showRatesSheet(
  BuildContext context,
  ExchangeRates current,
) {
  return showModalBottomSheet<({double egp, double jod})>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.card,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => _RatesSheet(current: current),
  );
}

class _RatesSheet extends StatefulWidget {
  const _RatesSheet({required this.current});

  final ExchangeRates current;

  @override
  State<_RatesSheet> createState() => _RatesSheetState();
}

class _RatesSheetState extends State<_RatesSheet> {
  late final TextEditingController _egp;
  late final TextEditingController _jod;
  String? _error;

  @override
  void initState() {
    super.initState();
    _egp = TextEditingController(text: widget.current.egpPerUsd.toString());
    _jod = TextEditingController(text: widget.current.jodPerUsd.toString());
  }

  @override
  void dispose() {
    _egp.dispose();
    _jod.dispose();
    super.dispose();
  }

  void _save() {
    final egp = double.tryParse(_egp.text);
    final jod = double.tryParse(_jod.text);
    if (egp == null || egp <= 0 || jod == null || jod <= 0) {
      setState(() => _error = 'Please enter valid rates');
      return;
    }
    Navigator.pop(context, (egp: egp, jod: jod));
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        20,
        20,
        MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Exchange rates',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.darkBrown,
                ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Set what 1 USD buys. Use the rate from your bank or exchange office.',
            style: TextStyle(color: AppColors.brown),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _egp,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(labelText: '1 USD = ? EGP'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _jod,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(labelText: '1 USD = ? JOD'),
          ),
          if (_error != null) ...[
            const SizedBox(height: 8),
            Text(_error!, style: const TextStyle(color: Colors.red)),
          ],
          const SizedBox(height: 20),
          FilledButton(onPressed: _save, child: const Text('Save')),
        ],
      ),
    );
  }
}