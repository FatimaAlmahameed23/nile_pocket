import 'package:flutter/material.dart';

class BankNotesScreen extends StatelessWidget {
  const BankNotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Banknotes Screen'),
      ),
      body: const Center(
        child: Text('This is the Banknotes Screen'),
      ),
    );
  }
}
