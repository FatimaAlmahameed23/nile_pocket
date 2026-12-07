import 'dart:convert';

import 'package:nile_pocket/features/prices/price_item.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Saves the whole list (with the user's order and edits) on the phone.
class PricesStorage {
  static const _itemsKey = 'prices_items';

  final _prefs = SharedPreferencesAsync();

  /// null means nothing saved yet, so the default list is used.
  Future<List<PriceItem>?> load() async {
    final raw = await _prefs.getString(_itemsKey);
    if (raw == null) return null;
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return [
        for (final item in list) PriceItem.fromJson(item as Map<String, dynamic>),
      ];
    } catch (_) {
      return null; // unreadable data: fall back to defaults
    }
  }

  Future<void> save(List<PriceItem> items) => _prefs.setString(
        _itemsKey,
        jsonEncode([for (final i in items) i.toJson()]),
      );
}