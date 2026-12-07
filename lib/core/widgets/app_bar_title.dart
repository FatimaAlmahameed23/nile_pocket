import 'package:flutter/material.dart';

/// AppBar title with the app logo in front of it.
class AppBarTitle extends StatelessWidget {
  const AppBarTitle(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 10,
      children: [
        Image.asset(
          'assets/icon/logo.png',
          width: 28,
          height: 28,
          excludeFromSemantics: true,
        ),
        Flexible(child: Text(text, overflow: TextOverflow.ellipsis)),
      ],
    );
  }
}
