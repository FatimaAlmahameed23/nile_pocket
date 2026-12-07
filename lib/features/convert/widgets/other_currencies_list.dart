import 'package:flutter/material.dart';
import 'package:nile_pocket/core/theme/app_theme.dart';
import 'package:nile_pocket/core/utils/formatters.dart';
import 'package:nile_pocket/features/convert/currency.dart';

class OtherCurrenciesList extends StatelessWidget {
  const OtherCurrenciesList({super.key, required this.items});

  final List<({Currency currency, double value})> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Same amount in',
          style: TextStyle(
            color: AppColors.darkBrown,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        for (final item in items)
          Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: AppColors.sand.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Text(item.currency.flag, style: const TextStyle(fontSize: 24)),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    item.currency.name,
                    style: const TextStyle(color: AppColors.darkBrown),
                  ),
                ),
                Text(
                  '${formatAmount(item.value, item.currency.decimals)} ${item.currency.code}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    color: AppColors.darkBrown,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}