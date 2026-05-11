import 'package:flutter/material.dart';

class AppTheme {
  static const _seed = Color(0xFF8D5CF6);

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: _seed, brightness: Brightness.light),
        scaffoldBackgroundColor: const Color(0xFFF8F6FF),
        cardTheme: const CardTheme(elevation: 0, margin: EdgeInsets.all(12)),
      );

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: _seed, brightness: Brightness.dark),
        scaffoldBackgroundColor: const Color(0xFF11101A),
        cardTheme: const CardTheme(elevation: 0, margin: EdgeInsets.all(12)),
      );
}
