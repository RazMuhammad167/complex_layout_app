import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  static ThemeData light() {
    final base = ThemeData.light();
    return base.copyWith(
      colorScheme: base.colorScheme.copyWith(
        primary: Colors.deepPurple,
        secondary: Colors.pinkAccent,
        surface: Colors.white,
      ),
      scaffoldBackgroundColor: const Color(0xFFF6F4FF),
      textTheme: base.textTheme.apply(
        bodyColor: Colors.grey[900],
        displayColor: Colors.grey[900],
      ),
      cardColor: Colors.white,
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          elevation: 0,
          backgroundColor: Colors.deepPurple,
        ),
      ),
    );
  }
}
