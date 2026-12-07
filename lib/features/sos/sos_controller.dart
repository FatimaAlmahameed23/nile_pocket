import 'package:flutter/foundation.dart';
import 'package:nile_pocket/features/sos/hotel_info.dart';
import 'package:nile_pocket/features/sos/personal_contact.dart';
import 'package:nile_pocket/features/sos/sos_storage.dart';

class SosController extends ChangeNotifier {
  SosController({SosStorage? storage}) : _storage = storage ?? SosStorage();

  final SosStorage _storage;

  List<PersonalContact> _contacts = const [];
  HotelInfo _hotel = HotelInfo.empty;
  bool _isLoaded = false;

  List<PersonalContact> get contacts => _contacts;
  HotelInfo get hotel => _hotel;
  bool get isLoaded => _isLoaded;

  Future<void> load() async {
    _contacts = await _storage.loadContacts();
    _hotel = await _storage.loadHotel();
    _isLoaded = true;
    notifyListeners();
  }

  /// Adds a new contact, or replaces the one with the same id.
  Future<void> saveContact(PersonalContact contact) async {
    final exists = _contacts.any((c) => c.id == contact.id);
    _contacts = exists
        ? [for (final c in _contacts) c.id == contact.id ? contact : c]
        : [..._contacts, contact];
    notifyListeners();
    await _storage.saveContacts(_contacts);
  }

  Future<void> deleteContact(String id) async {
    _contacts = [
      for (final c in _contacts)
        if (c.id != id) c,
    ];
    notifyListeners();
    await _storage.saveContacts(_contacts);
  }

  Future<void> updateHotel(HotelInfo hotel) async {
    _hotel = hotel;
    notifyListeners();
    await _storage.saveHotel(hotel);
  }
}
