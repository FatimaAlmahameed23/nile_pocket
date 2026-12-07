import 'package:flutter/material.dart';
import 'package:nile_pocket/features/prices/price_category.dart';

/// "All" + one chip per category. null means All.
class CategoryChips extends StatelessWidget {
  const CategoryChips({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final PriceCategory? selected;
  final ValueChanged<PriceCategory?> onSelected;

  @override
  Widget build(BuildContext context) {
    final options = <(String, IconData, PriceCategory?)>[
      ('All', Icons.apps, null),
      for (final c in PriceCategory.values) (c.label, c.icon, c),
    ];

    return SizedBox(
      height: 56,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        children: [
          for (final (label, icon, category) in options)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                showCheckmark: false,
                avatar: Icon(icon, size: 18),
                label: Text(label),
                selected: selected == category,
                onSelected: (_) => onSelected(category),
              ),
            ),
        ],
      ),
    );
  }
}
