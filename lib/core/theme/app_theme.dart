import 'package:flutter/material.dart';

class AppColors {
  static const beige = Color(0xFFF5EBDD);
  static const sand = Color(0xFFE6D3B3);
  static const card = Color(0xFFFFF9EE);
  static const brown = Color(0xFF6B4226);
  static const darkBrown = Color(0xFF3E2415);
  static const brownLight = Color(0xFF8A5A3A);
  static const gold = Color(0xFFC49A4A);
}

ThemeData buildAppTheme() {
  const scheme = ColorScheme.light(
    primary: AppColors.brown,
    onPrimary: AppColors.beige,
    secondary: AppColors.gold,
    onSecondary: AppColors.darkBrown,
    surface: AppColors.beige,
    onSurface: AppColors.darkBrown,
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.beige,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.beige,
      foregroundColor: AppColors.darkBrown,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        color: AppColors.darkBrown,
        fontSize: 20,
        fontWeight: FontWeight.w700,
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.sand,
      indicatorColor: AppColors.brown,
      iconTheme: WidgetStateProperty.resolveWith(
        (states) => IconThemeData(
          color: states.contains(WidgetState.selected)
              ? AppColors.beige
              : AppColors.darkBrown,
        ),
      ),
      labelTextStyle: WidgetStateProperty.all(
        const TextStyle(
          color: AppColors.darkBrown,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    inputDecorationTheme: const InputDecorationTheme(
      labelStyle: TextStyle(color: AppColors.brown),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
        borderSide: BorderSide(color: AppColors.sand, width: 1.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
        borderSide: BorderSide(color: AppColors.brown, width: 2),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.brown,
        foregroundColor: AppColors.beige,
        minimumSize: const Size.fromHeight(48),
      ),
    ),
  );
}
