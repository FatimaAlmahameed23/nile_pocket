import 'package:flutter/material.dart';
import 'package:nile_pocket/core/theme/app_theme.dart';
import 'package:nile_pocket/core/utils/launch_helpers.dart';
import 'package:nile_pocket/features/sos/emergency_number.dart';
import 'package:nile_pocket/features/sos/widgets/sos_card.dart';

class EmergencyNumberTile extends StatelessWidget {
  const EmergencyNumberTile({super.key, required this.item});

  final EmergencyNumber item;

  @override
  Widget build(BuildContext context) {
    return SosCard(
      onTap: () => openUri(context, phoneUri(item.number)),
      child: Row(
        spacing: 12,
        children: [
          CircleAvatar(
            backgroundColor: AppColors.sand,
            foregroundColor: AppColors.darkBrown,
            child: Icon(item.icon),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: const TextStyle(
                    color: AppColors.darkBrown,
                    fontSize: 16,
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
              ],
            ),
          ),
          Text(
            item.number,
            style: const TextStyle(
              color: AppColors.darkBrown,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
          const Icon(Icons.call, color: AppColors.brown),
        ],
      ),
    );
  }
}
