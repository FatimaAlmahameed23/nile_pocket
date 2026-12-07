import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nile_pocket/core/theme/app_theme.dart';
import 'package:nile_pocket/features/convert/currency.dart';
import 'package:nile_pocket/features/convert/widgets/currency_chips.dart';

class AmountCard extends StatelessWidget {
  const AmountCard({
    super.key,
    required this.textController,
    required this.onChanged,
    required this.selected,
    required this.onSelected,
  });

  final TextEditingController textController;
  final ValueChanged<String> onChanged;
  final Currency selected;
  final ValueChanged<Currency> onSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.sand, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'You have',
            style: TextStyle(
              color: AppColors.brown,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: textController,
            onChanged: onChanged,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,3}')),
              LengthLimitingTextInputFormatter(12),
            ],
            style: const TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.w800,
              color: AppColors.darkBrown,
            ),
            cursorColor: AppColors.brown,
            decoration: const InputDecoration(
              isCollapsed: true,
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              hintText: '0',
              hintStyle: TextStyle(color: AppColors.sand),
            ),
          ),
          const SizedBox(height: 16),
          CurrencyChips(selected: selected, onSelected: onSelected),
        ],
      ),
    );
  }
}
