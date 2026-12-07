import 'package:flutter/material.dart';
import 'package:nile_pocket/core/widgets/app_bar_title.dart';
import 'package:nile_pocket/core/currency/rates_controller.dart';
import 'package:nile_pocket/core/theme/app_theme.dart';
import 'package:nile_pocket/features/prices/price_item.dart';
import 'package:nile_pocket/features/prices/prices_controller.dart';
import 'package:nile_pocket/features/prices/widgets/category_chips.dart';
import 'package:nile_pocket/features/prices/widgets/price_card.dart';
import 'package:nile_pocket/features/prices/widgets/price_sheet.dart';

class PricesScreen extends StatefulWidget {
  const PricesScreen({super.key, required this.rates});

  /// Shared rates, created once in HomeShell.
  final RatesController rates;

  @override
  State<PricesScreen> createState() => _PricesScreenState();
}

class _PricesScreenState extends State<PricesScreen> {
  late final PricesController _controller;

  @override
  void initState() {
    super.initState();
    _controller = PricesController(widget.rates);
    _controller.load();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _openSheet([PriceItem? existing]) async {
    final result = await showPriceSheet(
      context,
      existing: existing,
      initialCategory: _controller.selected,
    );
    switch (result) {
      case PriceSaved(:final item):
        await _controller.saveItem(item);
      case PriceDeleted():
        await _confirmDelete(existing!);
      case null:
        return;
    }
  }

  Future<bool> _confirm(String title, String message, String action) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(action),
          ),
        ],
      ),
    );
    return confirmed ?? false;
  }

  Future<void> _confirmDelete(PriceItem item) async {
    if (!mounted) return;
    final ok = await _confirm(
      'Delete item?',
      '"${item.name}" will be removed from the list.',
      'Delete',
    );
    if (ok) await _controller.deleteItem(item.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const AppBarTitle('Prices'),
        actions: [
          IconButton(
            tooltip: 'Add item',
            icon: const Icon(Icons.add),
            onPressed: () => _openSheet(),
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: _controller,
        builder: (context, _) {
          final c = _controller;
          if (!c.isLoaded) {
            return const Center(child: CircularProgressIndicator());
          }
          final items = c.visibleItems;

          return Column(
            children: [
              CategoryChips(selected: c.selected, onSelected: c.select),
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 0, 16, 8),
                child: Column(
                  children: [
                    SizedBox(height: 8),
                    Text(
                      'Before you buy, make sure the product isn\'t on the boycott list. For Gaza 🇵🇸',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.brown,
                        fontSize: 14,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    SizedBox(height: 8),
                    // Text(
                    //   'Big number = average price.',
                    //   // Prices checked $pricesCheckedOn.
                    //   textAlign: TextAlign.center,
                    //   style: TextStyle(color: AppColors.brown, fontSize: 14),
                    // ),
                    // Text(
                    //   'Paying above the fair range means tourist prices.',
                    //   textAlign: TextAlign.center,
                    //   style: TextStyle(color: AppColors.brown, fontSize: 10),
                    // ),
                  ],
                ),
              ),
              Expanded(
                child: items.isEmpty
                    ? const Center(
                        child: Text(
                          'No items here yet. Tap + to add one.',
                          style: TextStyle(color: AppColors.brown),
                        ),
                      )
                    : ReorderableListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                        buildDefaultDragHandles: false,
                        itemCount: items.length,
                        onReorder: c.reorder,
                        itemBuilder: (context, index) {
                          final item = items[index];
                          return PriceCard(
                            key: ValueKey(item.id),
                            item: item,
                            toJod: c.inJod,
                            index: index,
                            onTap: () => _openSheet(item),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
