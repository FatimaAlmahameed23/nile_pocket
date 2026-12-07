import 'package:flutter/material.dart';
import 'package:nile_pocket/features/convert/convert_screen.dart';
import 'package:nile_pocket/features/banknotes/notes_screen.dart';
import 'package:nile_pocket/features/prices/prices_screen.dart';
import 'package:nile_pocket/features/sos/sos_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  static const _screens = [
    ConvertScreen(),
    BankNotesScreen(),
    SosScreen(),
    PricesScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.currency_exchange),
            label: 'Convert',
          ),
          NavigationDestination(
            icon: Icon(Icons.note_alt_outlined),
            label: 'Banknotes',
          ),
          NavigationDestination(icon: Icon(Icons.sos), label: 'SOS'),
          NavigationDestination(icon: Icon(Icons.price_check), label: 'Prices'),
        ],
      ),
    );
  }
}
