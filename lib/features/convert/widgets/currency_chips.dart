import 'package:flutter/material.dart';
import 'package:nile_pocket/core/theme/app_theme.dart';
import 'package:nile_pocket/features/convert/currency.dart';

class CurrencyChips extends StatelessWidget {
  const CurrencyChips({
    super.key,
    required this.selected,
    required this.onSelected,
    this.onDark = false,
  });

  final Currency selected;
  final ValueChanged<Currency> onSelected;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final c in Currency.values)
          _CurrencyChip(
            label: '${c.flag} ${c.code}',
            selected: c == selected,
            onDark: onDark,
            onTap: () => onSelected(c),
          ),
      ],
    );
  }
}

class _CurrencyChip extends StatelessWidget {
  const _CurrencyChip({
    required this.label,
    required this.selected,
    required this.onDark,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final bool onDark;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Color bg;
    final Color fg;
    final Color border;

    if (onDark) {
      // On the brown "You get" card
      bg = selected ? AppColors.gold : AppColors.brownLight;
      fg = selected ? AppColors.darkBrown : AppColors.beige;
      border = selected ? AppColors.gold : AppColors.sand;
    } else {
      // On the beige "You have" card
      bg = selected ? AppColors.brown : Colors.transparent;
      fg = selected ? AppColors.beige : AppColors.brown;
      border = selected ? AppColors.brown : AppColors.sand;
    }

    final radius = BorderRadius.circular(12);

    return Material(
      color: bg,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: BorderSide(color: border, width: 1.5),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Text(
            label,
            style: TextStyle(
              color: fg,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}
