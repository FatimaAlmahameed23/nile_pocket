import 'package:flutter/material.dart';
import 'package:nile_pocket/features/sos/emergency_number.dart';

/// Official Egyptian numbers. Fixed in the app, no storage needed.
const egyptEmergencyNumbers = [
  EmergencyNumber(name: 'Police', number: '122', icon: Icons.local_police),
  EmergencyNumber(name: 'Ambulance', number: '123', icon: Icons.local_hospital),
  EmergencyNumber(
    name: 'Fire',
    number: '180',
    icon: Icons.local_fire_department,
  ),
  EmergencyNumber(
    name: 'Tourist Police',
    number: '126',
    icon: Icons.badge_outlined,
    note: 'Theft, scams or any problem as a tourist',
  ),
  EmergencyNumber(
    name: 'All services',
    number: '112',
    icon: Icons.sos,
    note: 'From mobile phones',
  ),
  EmergencyNumber(name: 'Traffic Police', number: '128', icon: Icons.traffic),
  EmergencyNumber(
    name: 'Electricity emergency',
    number: '121',
    icon: Icons.bolt,
  ),
  EmergencyNumber(
    name: 'Gas emergency',
    number: '129',
    icon: Icons.whatshot_outlined,
  ),
];
