import 'package:flutter/foundation.dart';
import 'package:nile_pocket/core/currency/currency.dart';
import 'package:nile_pocket/core/currency/rates_controller.dart';
import 'package:nile_pocket/features/prices/price_category.dart';
import 'package:nile_pocket/features/prices/price_item.dart';
import 'package:nile_pocket/features/prices/prices_data.dart';
import 'package:nile_pocket/features/prices/prices_storage.dart';

class PricesController extends ChangeNotifier {
  PricesController(this._rates, {PricesStorage? storage})
    : _storage = storage ?? PricesStorage() {
    _rates.addListener(notifyListeners);
  }

  final RatesController _rates;
  final PricesStorage _storage;

  List<PriceItem> _items = defaultPriceItems;
  bool _isLoaded = false;

  /// null = show all categories.
  PriceCategory? selected;

  bool get isLoaded => _isLoaded;

  List<PriceItem> get visibleItems => selected == null
      ? _items
      : [
          for (final i in _items)
            if (i.category == selected) i,
        ];

  /// EGP → JOD with the rates saved in the Convert tab.
  double inJod(double egp) =>
      _rates.rates.convert(egp, Currency.egp, Currency.jod);

  Future<void> load() async {
    _items = await _storage.load() ?? defaultPriceItems;
    _isLoaded = true;
    notifyListeners();
  }

  void select(PriceCategory? category) {
    if (category == selected) return;
    selected = category;
    notifyListeners();
  }

  /// Adds a new item, or replaces the one with the same id.
  Future<void> saveItem(PriceItem item) async {
    final exists = _items.any((i) => i.id == item.id);
    _items = exists
        ? [for (final i in _items) i.id == item.id ? item : i]
        : [..._items, item];
    await _persist();
  }

  Future<void> deleteItem(String id) async {
    _items = [
      for (final i in _items)
        if (i.id != id) i,
    ];
    await _persist();
  }

  /// Indexes come from ReorderableListView and point into [visibleItems].
  /// Works the same when a category filter is on.
  Future<void> reorder(int oldIndex, int newIndex) async {
    final visible = visibleItems;
    final to = newIndex > oldIndex ? newIndex - 1 : newIndex;
    if (to == oldIndex) return;

    final moved = visible[oldIndex];
    final target = visible[to];
    final items = [..._items]..removeWhere((i) => i.id == moved.id);
    final targetIndex = items.indexWhere((i) => i.id == target.id);
    items.insert(to > oldIndex ? targetIndex + 1 : targetIndex, moved);

    _items = items;
    await _persist();
  }

  Future<void> _persist() async {
    notifyListeners();
    await _storage.save(_items);
  }

  @override
  void dispose() {
    _rates.removeListener(notifyListeners);
    super.dispose();
  }
}
