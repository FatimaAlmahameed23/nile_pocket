import 'package:flutter/material.dart';

enum PriceCategory {
  drinks('Drinks', Icons.local_drink_outlined),
  snacks('Snacks', Icons.cookie_outlined),
  streetFood('Street food', Icons.lunch_dining_outlined),
  restaurants('Restaurants', Icons.restaurant),
  transport('Transport', Icons.directions_bus_outlined),
  other('Other', Icons.more_horiz);

  const PriceCategory(this.label, this.icon);

  final String label;
  final IconData icon;
}
