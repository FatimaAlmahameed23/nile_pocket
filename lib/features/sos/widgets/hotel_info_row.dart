import 'package:flutter/material.dart';
import 'package:nile_pocket/core/theme/app_theme.dart';
import 'package:nile_pocket/core/utils/launch_helpers.dart';
import 'package:nile_pocket/features/sos/widgets/sos_card.dart';

/// One saved hotel field. Tap to copy.
class HotelInfoRow extends StatelessWidget {
  const HotelInfoRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.isArabic = false,
  });

  final IconData icon;
  final String label;
  final String value;

  /// Bigger, right-to-left text, easy to show a taxi driver.
  final bool isArabic;

  @override
  Widget build(BuildContext context) {
    return SosCard(
      onTap: () => copyText(context, value, label: label),
      child: Row(
        spacing: 12,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.brown),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: AppColors.brown,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  textDirection: isArabic ? TextDirection.rtl : null,
                  style: TextStyle(
                    color: AppColors.darkBrown,
                    fontSize: isArabic ? 22 : 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.copy_rounded, size: 18, color: AppColors.brown),
        ],
      ),
    );
  }
}
