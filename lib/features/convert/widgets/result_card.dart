import 'package:flutter/material.dart';
import 'package:nile_pocket/core/theme/app_theme.dart';
import 'package:nile_pocket/core/currency/currency.dart';
import 'package:nile_pocket/core/widgets/currency_chips.dart';

class ResultCard extends StatelessWidget {
  const ResultCard({
    super.key,
    required this.valueText,
    required this.selected,
    required this.onSelected,
  });

  final String valueText;
  final Currency selected;
  final ValueChanged<Currency> onSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.brown,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'You get',
            style: TextStyle(
              color: AppColors.sand,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              valueText,
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.w800,
                color: AppColors.beige,
              ),
            ),
          ),
          const SizedBox(height: 16),
          CurrencyChips(
            selected: selected,
            onSelected: onSelected,
            onDark: true,
          ),
        ],
      ),
    );
  }
}
