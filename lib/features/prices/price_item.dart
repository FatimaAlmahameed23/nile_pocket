import 'package:nile_pocket/features/prices/price_category.dart';

/// One thing to buy. All prices are in EGP.
class PriceItem {
  const PriceItem({
    required this.id,
    required this.name,
    required this.category,
    required this.average,
    required this.low,
    required this.high,
    this.note = '',
  });

  final String id;
  final String name;
  final PriceCategory category;

  /// The normal price: the main number on the card.
  final double average;

  /// Fair range: above [high] you're paying tourist prices.
  final double low;
  final double high;
  final String note;

  bool get hasRange => low < high;

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'category': category.name,
        'average': average,
        'low': low,
        'high': high,
        'note': note,
      };

  factory PriceItem.fromJson(Map<String, dynamic> json) => PriceItem(
        id: json['id'] as String,
        name: json['name'] as String,
        category: PriceCategory.values.asNameMap()[json['category']] ??
            PriceCategory.other,
        average: (json['average'] as num).toDouble(),
        low: (json['low'] as num).toDouble(),
        high: (json['high'] as num).toDouble(),
        note: json['note'] as String? ?? '',
      );
}