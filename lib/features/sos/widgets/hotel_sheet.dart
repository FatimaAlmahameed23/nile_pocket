import 'package:flutter/material.dart';
import 'package:nile_pocket/features/sos/hotel_info.dart';
import 'package:nile_pocket/features/sos/widgets/sheet_frame.dart';

/// Returns the edited hotel info, or null if the sheet was closed.
Future<HotelInfo?> showHotelSheet(BuildContext context, HotelInfo current) {
  return showModalBottomSheet<HotelInfo>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _HotelForm(current: current),
  );
}

class _HotelForm extends StatefulWidget {
  const _HotelForm({required this.current});

  final HotelInfo current;

  @override
  State<_HotelForm> createState() => _HotelFormState();
}

class _HotelFormState extends State<_HotelForm> {
  late final _name = TextEditingController(text: widget.current.name);
  late final _phone = TextEditingController(text: widget.current.phone);
  late final _address = TextEditingController(text: widget.current.address);
  late final _addressArabic =
      TextEditingController(text: widget.current.addressArabic);
  late final _room = TextEditingController(text: widget.current.room);
  late final _notes = TextEditingController(text: widget.current.notes);

  @override
  void dispose() {
    for (final c in [_name, _phone, _address, _addressArabic, _room, _notes]) {
      c.dispose();
    }
    super.dispose();
  }

  void _save() {
    Navigator.pop(
      context,
      HotelInfo(
        name: _name.text.trim(),
        phone: _phone.text.trim(),
        address: _address.text.trim(),
        addressArabic: _addressArabic.text.trim(),
        room: _room.text.trim(),
        notes: _notes.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SheetFrame(
      title: 'Hotel info',
      children: [
        TextField(
          controller: _name,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(
            labelText: 'Hotel name',
            prefixIcon: Icon(Icons.hotel),
          ),
        ),
        TextField(
          controller: _phone,
          keyboardType: TextInputType.phone,
          decoration: const InputDecoration(
            labelText: 'Phone',
            hintText: '+20 2 1234 5678',
            prefixIcon: Icon(Icons.call_outlined),
          ),
        ),
        TextField(
          controller: _address,
          minLines: 1,
          maxLines: 3,
          decoration: const InputDecoration(
            labelText: 'Address',
            hintText: 'Street, area, city',
            prefixIcon: Icon(Icons.place_outlined),
          ),
        ),
        TextField(
          controller: _addressArabic,
          minLines: 1,
          maxLines: 3,
          textDirection: TextDirection.rtl,
          decoration: const InputDecoration(
            labelText: 'Address in Arabic (optional)',
            hintText: 'For taxi drivers',
            prefixIcon: Icon(Icons.local_taxi_outlined),
          ),
        ),
        TextField(
          controller: _room,
          decoration: const InputDecoration(
            labelText: 'Room number',
            prefixIcon: Icon(Icons.meeting_room_outlined),
          ),
        ),
        TextField(
          controller: _notes,
          minLines: 2,
          maxLines: 4,
          textCapitalization: TextCapitalization.sentences,
          decoration: const InputDecoration(
            labelText: 'Notes (optional)',
            hintText: 'Check-out time, Wi-Fi password, booking number',
            prefixIcon: Icon(Icons.notes),
          ),
        ),
        FilledButton(onPressed: _save, child: const Text('Save')),
      ],
    );
  }
}