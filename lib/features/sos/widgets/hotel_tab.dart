import 'package:flutter/material.dart';
import 'package:nile_pocket/core/theme/app_theme.dart';
import 'package:nile_pocket/core/utils/launch_helpers.dart';
import 'package:nile_pocket/features/sos/hotel_info.dart';
import 'package:nile_pocket/features/sos/sos_controller.dart';
import 'package:nile_pocket/features/sos/widgets/hotel_info_row.dart';
import 'package:nile_pocket/features/sos/widgets/hotel_sheet.dart';
import 'package:nile_pocket/features/sos/widgets/section_title.dart';

class HotelTab extends StatelessWidget {
  const HotelTab({super.key, required this.controller});

  final SosController controller;

  Future<void> _edit(BuildContext context) async {
    final result = await showHotelSheet(context, controller.hotel);
    if (result == null) return;
    await controller.updateHotel(result);
  }

  /// Google Maps search link. Opens the Maps app if installed.
  Uri _mapsUri(HotelInfo h) => Uri.https('www.google.com', '/maps/search/', {
        'api': '1',
        'query': [h.name, h.address].where((s) => s.isNotEmpty).join(', '),
      });

  @override
  Widget build(BuildContext context) {
    final h = controller.hotel;
    if (h.isEmpty) return _EmptyHotel(onAdd: () => _edit(context));

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      children: [
        SectionTitle(
          title: h.name.isEmpty ? 'My hotel' : h.name,
          subtitle: 'Saved on this phone only. Tap a field to copy it.',
          action: IconButton(
            tooltip: 'Edit',
            icon: const Icon(Icons.edit_outlined, color: AppColors.brown),
            onPressed: () => _edit(context),
          ),
        ),
        Row(
          spacing: 10,
          children: [
            if (h.phone.isNotEmpty)
              Expanded(
                child: FilledButton.icon(
                  onPressed: () => openUri(context, phoneUri(h.phone)),
                  icon: const Icon(Icons.call),
                  label: const Text('Call hotel'),
                ),
              ),
            if (h.address.isNotEmpty)
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => openUri(context, _mapsUri(h)),
                  icon: const Icon(Icons.map_outlined),
                  label: const Text('Open in Maps'),
                ),
              ),
          ],
        ),
        const SizedBox(height: 14),
        if (h.room.isNotEmpty)
          HotelInfoRow(
            icon: Icons.meeting_room_outlined,
            label: 'Room number',
            value: h.room,
          ),
        if (h.addressArabic.isNotEmpty)
          HotelInfoRow(
            icon: Icons.local_taxi_outlined,
            label: 'Address in Arabic (show the driver)',
            value: h.addressArabic,
            isArabic: true,
          ),
        if (h.address.isNotEmpty)
          HotelInfoRow(
            icon: Icons.place_outlined,
            label: 'Address',
            value: h.address,
          ),
        if (h.phone.isNotEmpty)
          HotelInfoRow(
            icon: Icons.call_outlined,
            label: 'Phone',
            value: h.phone,
          ),
        if (h.notes.isNotEmpty)
          HotelInfoRow(icon: Icons.notes, label: 'Notes', value: h.notes),
      ],
    );
  }
}

class _EmptyHotel extends StatelessWidget {
  const _EmptyHotel({required this.onAdd});

  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 12,
          children: [
            const Icon(Icons.hotel, size: 56, color: AppColors.brown),
            const Text(
              'No hotel saved yet',
              style: TextStyle(
                color: AppColors.darkBrown,
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
            const Text(
              'Save your hotel name, phone, address and room number '
              'so you have them even without internet.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.brown),
            ),
            FilledButton.icon(
              onPressed: onAdd,
              icon: const Icon(Icons.add),
              label: const Text('Add hotel info'),
            ),
          ],
        ),
      ),
    );
  }
}