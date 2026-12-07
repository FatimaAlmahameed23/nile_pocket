import 'dart:convert';

import 'package:nile_pocket/features/sos/hotel_info.dart';
import 'package:nile_pocket/features/sos/personal_contact.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Saves SOS data on the phone as JSON text. No internet involved.
class SosStorage {
  static const _contactsKey = 'sos_contacts';
  static const _hotelKey = 'sos_hotel';

  final _prefs = SharedPreferencesAsync();

  Future<List<PersonalContact>> loadContacts() async {
    final raw = await _prefs.getString(_contactsKey);
    if (raw == null) return [];
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return [
        for (final item in list)
          PersonalContact.fromJson(item as Map<String, dynamic>),
      ];
    } catch (_) {
      return []; // unreadable data: start empty instead of crashing
    }
  }

  Future<void> saveContacts(List<PersonalContact> contacts) => _prefs.setString(
        _contactsKey,
        jsonEncode([for (final c in contacts) c.toJson()]),
      );

  Future<HotelInfo> loadHotel() async {
    final raw = await _prefs.getString(_hotelKey);
    if (raw == null) return HotelInfo.empty;
    try {
      return HotelInfo.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return HotelInfo.empty;
    }
  }

  Future<void> saveHotel(HotelInfo hotel) =>
      _prefs.setString(_hotelKey, jsonEncode(hotel.toJson()));
}