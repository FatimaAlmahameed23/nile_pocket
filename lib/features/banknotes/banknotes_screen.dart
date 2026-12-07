import 'package:flutter/material.dart';
import 'package:nile_pocket/core/currency/rates_controller.dart';
import 'package:nile_pocket/core/theme/app_theme.dart';
import 'package:nile_pocket/core/utils/formatters.dart';
import 'package:nile_pocket/core/widgets/currency_chips.dart';
import 'package:nile_pocket/features/banknotes/banknotes_controller.dart';
import 'package:nile_pocket/features/banknotes/widgets/banknote_card.dart';

class BanknotesScreen extends StatefulWidget {
  const BanknotesScreen({super.key, required this.rates});

  final RatesController rates;

  @override
  State<BanknotesScreen> createState() => _BanknotesScreenState();
}

class _BanknotesScreenState extends State<BanknotesScreen> {
  late final BanknotesController _controller;

  @override
  void initState() {
    super.initState();
    _controller = BanknotesController(widget.rates);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Banknotes')),
      body: ListenableBuilder(
        listenable: _controller,
        builder: (context, _) {
          final c = _controller;
          final r = c.rates;

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: [
              Center(
                child: CurrencyChips(
                  selected: c.selected,
                  onSelected: c.select,
                ),
              ),
              const SizedBox(height: 8),
              // Center(
              //   child: Text(
              //     '1 USD = ${formatAmount(r.egpPerUsd, 2)} EGP · ${formatAmount(r.jodPerUsd, 3)} JOD',
              //     style: const TextStyle(
              //       color: AppColors.brown,
              //       fontWeight: FontWeight.w600,
              //     ),
              //   ),
              // ),
              // const SizedBox(height: 16),
              Text(
                '${c.selected.name} notes',
                style: const TextStyle(
                  color: AppColors.darkBrown,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              for (final note in c.notes)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: BanknoteCard(
                    note: note,
                    equivalents: c.equivalentsOf(note),
                  ),
                ),
              const Text(
                'Values use the rates from the Convert tab. Change them there with the tune icon.',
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
