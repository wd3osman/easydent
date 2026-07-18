import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryColor = Color(0xFF0E8C8B);

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorSchemeSeed: primaryColor,
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: const AppBarTheme(centerTitle: true, elevation: 0),
  );
}
