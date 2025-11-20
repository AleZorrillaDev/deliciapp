import 'package:flutter/material.dart';

class DeliciaTheme {
  static const Color purple = Color(0xFF8A2BE2);
  static const Color purpleDark = Color(0xFF6A1BB1);
  static const Color cream = Color(0xFFF8F2FF);

  static ThemeData theme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: cream,

    colorScheme: ColorScheme.fromSeed(
      seedColor: purple,
      primary: purple,
      secondary: purpleDark,
      background: cream,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: purple,
      foregroundColor: Colors.white,
      centerTitle: true,
      elevation: 0,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: purple,
        foregroundColor: Colors.white,
        padding: EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: purple),
        borderRadius: BorderRadius.circular(12),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: purpleDark),
        borderRadius: BorderRadius.circular(12),
      ),
    ),
  );
}
