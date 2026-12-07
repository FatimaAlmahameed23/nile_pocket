import 'package:flutter/material.dart';
import 'package:nile_pocket/core/theme/app_theme.dart';

/// Shared layout for the add/edit sheets: title, scrollable body,
/// and room for the keyboard.
class SheetFrame extends StatelessWidget {
  const SheetFrame({super.key, required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 14,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: AppColors.darkBrown,
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),
            ...children,
          ],
        ),
      ),
    );
  }
}