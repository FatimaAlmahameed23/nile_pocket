import 'package:flutter/material.dart';
import 'package:nile_pocket/core/currency/currency.dart';
import 'package:nile_pocket/core/theme/app_theme.dart';
import 'package:nile_pocket/core/utils/formatters.dart';
import 'package:nile_pocket/features/prices/price_item.dart';

String _egp(double v) => formatAmount(v, 0);
String _jod(double v) => formatAmount(v, Currency.jod.decimals);

class PriceCard extends StatelessWidget {
  const PriceCard({
    super.key,
    required this.item,
    required this.toJod,
    required this.index,
    required this.onTap,
  });

  final PriceItem item;

  /// Converts an EGP amount to JOD with the current rates.
  final double Function(double egp) toJod;

  /// Position in the list, needed by the drag handle.
  final int index;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: AppColors.card,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: AppColors.sand, width: 1.5),
        ),
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 4, 12),
            // One row, centered vertically: the average price sits at the
            // right middle; the fair range is at the bottom of the left text.
            child: Row(
              spacing: 12,
              children: [
                CircleAvatar(
                  backgroundColor: AppColors.sand,
                  foregroundColor: AppColors.darkBrown,
                  child: Icon(item.category.icon),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.name,
                        style: const TextStyle(
                          color: AppColors.darkBrown,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if (item.note.isNotEmpty)
                        Text(
                          item.note,
                          style: const TextStyle(
                            color: AppColors.brown,
                            fontSize: 12,
                          ),
                        ),
                      if (item.hasRange) ...[
                        const SizedBox(height: 8),
                        Text(
                          'Fair: ${_egp(item.low)}–${_egp(item.high)} EGP',
                          style: const TextStyle(
                            color: AppColors.brown,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '≈ ${_jod(toJod(item.low))}–${_jod(toJod(item.high))} JOD',
                          style: const TextStyle(
                            color: AppColors.brown,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    // Average price: big in EGP, small in JOD under it.
                    Text(
                      '${_egp(item.average)} EGP',
                      style: const TextStyle(
                        color: AppColors.darkBrown,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      '≈ ${_jod(toJod(item.average))} JOD',
                      style: const TextStyle(
                        color: AppColors.brown,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                ReorderableDragStartListener(
                  index: index,
                  child: const Padding(
                    padding: EdgeInsets.all(8),
                    child: Icon(Icons.drag_handle, color: AppColors.brown),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
