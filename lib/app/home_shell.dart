import 'package:flutter/material.dart';
import 'package:nile_pocket/core/currency/rates_controller.dart';
import 'package:nile_pocket/features/banknotes/banknotes_screen.dart';
import 'package:nile_pocket/features/convert/convert_screen.dart';
import 'package:nile_pocket/features/prices/prices_screen.dart';
import 'package:nile_pocket/features/sos/sos_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;
  final _rates = RatesController();

  late final List<Widget> _screens = [
    ConvertScreen(rates: _rates),
    BanknotesScreen(rates: _rates),
    const SosScreen(),
    PricesScreen(rates: _rates),
  ];

  @override
  void initState() {
    super.initState();
    _rates.load();
  }

  @override
  void dispose() {
    _rates.dispose();
    super.dispose();
  }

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
            icon: Icon(Icons.payments_outlined),
            label: 'Banknotes',
          ),
          NavigationDestination(icon: Icon(Icons.sos), label: 'SOS'),
          NavigationDestination(icon: Icon(Icons.price_check), label: 'Prices'),
        ],
      ),
    );
  }
}
