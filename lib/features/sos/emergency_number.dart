import 'package:flutter/widgets.dart';

class EmergencyNumber {
  const EmergencyNumber({
    required this.name,
    required this.number,
    required this.icon,
    this.note = '',
  });

  final String name;
  final String number;
  final IconData icon;

  /// Short hint under the name, e.g. when to use it.
  final String note;
}
