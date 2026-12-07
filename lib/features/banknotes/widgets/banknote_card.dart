import 'package:flutter/material.dart';
import 'package:nile_pocket/core/currency/currency.dart';
import 'package:nile_pocket/core/theme/app_theme.dart';
import 'package:nile_pocket/features/banknotes/banknote.dart';
import 'package:nile_pocket/features/banknotes/widgets/banknote_image.dart';
import 'package:nile_pocket/features/banknotes/widgets/equivalent_chip.dart';

class BanknoteCard extends StatelessWidget {
  const BanknoteCard({
    super.key,
    required this.note,
    required this.equivalents,
  });

  final Banknote note;
  final List<({Currency currency, double value})> equivalents;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.sand, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BanknoteImage(note: note),
          const SizedBox(height: 12),
          Row(
            children: [
              Text(
                '${note.value} ${note.currency.code}',
                style: const TextStyle(
                  color: AppColors.darkBrown,
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Spacer(),
              Text(note.currency.flag, style: const TextStyle(fontSize: 22)),
            ],
          ),
          const SizedBox(height: 4),
          const Text(
            'Worth about',
            style: TextStyle(
              color: AppColors.brown,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            spacing: 8,
            children: [
              for (final e in equivalents)
                Expanded(
                  child: EquivalentChip(currency: e.currency, value: e.value),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
