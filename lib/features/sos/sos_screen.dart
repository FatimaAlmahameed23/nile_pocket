import 'package:flutter/material.dart';

class SosScreen extends StatelessWidget {
  const SosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SOS Screen'),
      ),
      body: const Center(
        child: Text('This is the SOS Screen'),
      ),
    );
  }
}
