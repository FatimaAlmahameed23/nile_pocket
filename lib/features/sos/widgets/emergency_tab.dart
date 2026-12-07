import 'package:flutter/material.dart';
import 'package:nile_pocket/features/sos/emergency_numbers_data.dart';
import 'package:nile_pocket/features/sos/widgets/emergency_number_tile.dart';
import 'package:nile_pocket/features/sos/widgets/section_title.dart';

class EmergencyTab extends StatelessWidget {
  const EmergencyTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      children: [
        const SectionTitle(
          title: 'Egypt emergency numbers',
          subtitle: 'Tap to call. Calls use the mobile network, not internet.',
        ),
        for (final item in egyptEmergencyNumbers)
          EmergencyNumberTile(item: item),
      ],
    );
  }
}
