import 'package:flutter/material.dart';

class ThemeApp {
  static ThemeData get temaDefecto {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: Color.fromARGB(255, 112, 113, 232),
      scaffoldBackgroundColor: Color.fromARGB(255, 236, 206, 206),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color.fromARGB(255, 237, 158, 214),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: Color.fromARGB(255, 198, 131, 215),
        ),
      ),
      textTheme: const TextTheme(
        titleLarge: TextStyle(color: Colors.black),
        bodyMedium: TextStyle(color: Colors.black),
        bodySmall: TextStyle(color: Colors.black),
      ),
    );
  }
}
