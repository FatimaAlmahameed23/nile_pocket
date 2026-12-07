import 'package:flutter/material.dart';
import 'package:nile_pocket/app/home_shell.dart';
import 'package:nile_pocket/core/theme/app_theme.dart';

class NilePocketApp extends StatelessWidget {
  const NilePocketApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nile Pocket',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: const HomeShell(),
    );
  }
}