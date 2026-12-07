import 'package:flutter/material.dart';
import 'package:nile_pocket/core/widgets/sheet_frame.dart';
import 'package:nile_pocket/features/prices/price_category.dart';
import 'package:nile_pocket/features/prices/price_item.dart';

/// What the sheet returns: a saved item, or a request to delete.
sealed class PriceSheetResult {
  const PriceSheetResult();
}

class PriceSaved extends PriceSheetResult {
  const PriceSaved(this.item);

  final PriceItem item;
}

class PriceDeleted extends PriceSheetResult {
  const PriceDeleted();
}

/// Add (existing == null) or edit an item. null if the sheet was closed.
Future<PriceSheetResult?> showPriceSheet(
  BuildContext context, {
  PriceItem? existing,
  PriceCategory? initialCategory,
}) {
  return showModalBottomSheet<PriceSheetResult>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) =>
        _PriceForm(existing: existing, initialCategory: initialCategory),
  );
}

class _PriceForm extends StatefulWidget {
  const _PriceForm({this.existing, this.initialCategory});

  final PriceItem? existing;
  final PriceCategory? initialCategory;

  @override
  State<_PriceForm> createState() => _PriceFormState();
}

class _PriceFormState extends State<_PriceForm> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.existing?.name);
  late final _average = TextEditingController(
    text: _text(widget.existing?.average),
  );
  late final _low = TextEditingController(text: _text(widget.existing?.low));
  late final _high = TextEditingController(text: _text(widget.existing?.high));
  late final _note = TextEditingController(text: widget.existing?.note);
  late PriceCategory _category =
      widget.existing?.category ??
      widget.initialCategory ??
      PriceCategory.other;
  String? _rangeError;

  static const _numberKeyboard = TextInputType.numberWithOptions(decimal: true);

  /// 15.0 → "15", 12.5 → "12.5"
  static String? _text(double? v) {
    if (v == null) return null;
    return v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toString();
  }

  static double? _parse(String? text) =>
      double.tryParse((text ?? '').trim().replaceAll(',', '.'));

  @override
  void dispose() {
    for (final c in [_name, _average, _low, _high, _note]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _validateName(String? v) =>
      (v == null || v.trim().isEmpty) ? 'Required' : null;

  String? _validateAverage(String? v) {
    final n = _parse(v);
    return (n == null || n <= 0) ? 'Enter a price' : null;
  }

  /// Range fields are optional. Empty means "same as average".
  String? _validateOptional(String? v) {
    if (v == null || v.trim().isEmpty) return null;
    final n = _parse(v);
    return (n == null || n < 0) ? 'Invalid' : null;
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final average = _parse(_average.text)!;
    final low = _parse(_low.text) ?? average;
    final high = _parse(_high.text) ?? average;
    if (low > average || high < average) {
      setState(
        () => _rangeError = 'The average must be between lowest and highest',
      );
      return;
    }

    Navigator.pop(
      context,
      PriceSaved(
        PriceItem(
          id:
              widget.existing?.id ??
              'custom_${DateTime.now().microsecondsSinceEpoch}',
          name: _name.text.trim(),
          category: _category,
          average: average,
          low: low,
          high: high,
          note: _note.text.trim(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existing != null;

    return Form(
      key: _formKey,
      child: SheetFrame(
        title: isEditing ? 'Edit item' : 'Add item',
        children: [
          TextFormField(
            controller: _name,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              labelText: 'Name',
              hintText: 'e.g. Sunscreen',
            ),
            validator: _validateName,
          ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final c in PriceCategory.values)
                ChoiceChip(
                  showCheckmark: false,
                  avatar: Icon(c.icon, size: 18),
                  label: Text(c.label),
                  selected: c == _category,
                  onSelected: (_) => setState(() => _category = c),
                ),
            ],
          ),
          TextFormField(
            controller: _average,
            keyboardType: _numberKeyboard,
            decoration: const InputDecoration(
              labelText: 'Average price (EGP)',
              hintText: 'The normal price',
            ),
            validator: _validateAverage,
          ),
          Row(
            spacing: 12,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TextFormField(
                  controller: _low,
                  keyboardType: _numberKeyboard,
                  decoration: const InputDecoration(
                    labelText: 'Lowest (optional)',
                  ),
                  validator: _validateOptional,
                ),
              ),
              Expanded(
                child: TextFormField(
                  controller: _high,
                  keyboardType: _numberKeyboard,
                  decoration: const InputDecoration(
                    labelText: 'Highest (optional)',
                  ),
                  validator: _validateOptional,
                ),
              ),
            ],
          ),
          if (_rangeError != null)
            Text(
              _rangeError!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          TextFormField(
            controller: _note,
            minLines: 1,
            maxLines: 2,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              labelText: 'Note (optional)',
              hintText: 'e.g. Cheaper in supermarkets',
            ),
          ),
          FilledButton(onPressed: _save, child: const Text('Save')),
          if (isEditing)
            TextButton.icon(
              onPressed: () => Navigator.pop(context, const PriceDeleted()),
              icon: const Icon(Icons.delete_outline),
              label: const Text('Delete item'),
            ),
        ],
      ),
    );
  }
}
