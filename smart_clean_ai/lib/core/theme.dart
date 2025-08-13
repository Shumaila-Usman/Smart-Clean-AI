import 'package:flutter/material.dart';

/// 🌞 Light Theme (your given colors)
final ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  scaffoldBackgroundColor: const Color(0xFFFBFBFB), // rgba(248,248,248,1)
  colorScheme: const ColorScheme.light(
    background: Color(0xFFFBFBFB),
    primary: Color(0xFF02A4FF), // your actual primary
    secondary: Color(0xFFFF4C4C), // your accent
  ),

  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFFFBFBFB),
    titleTextStyle: TextStyle(color: Colors.black),
    iconTheme: IconThemeData(color: Colors.black),
  ),
  textTheme: const TextTheme(
    bodyLarge: TextStyle(
      color: Colors.black, // primary text color (0,0,0,1)
    ),
    bodyMedium: TextStyle(
      color: Color(0xFF2B2B2B), // secondary text color rgba(43,43,43,1)
    ),
    titleLarge: TextStyle(
      color: Colors.black, // for big titles
      fontWeight: FontWeight.bold,
    ),
  ),
);

/// 🌙 Dark Theme (previously defined)
final ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  scaffoldBackgroundColor: const Color(0xFF121212), // rgba(18,18,18,1)
  colorScheme: const ColorScheme.dark(
    background: Color(0xFF121212),
    primary: Color(0xFF02A4FF),
    secondary: Color(0xFFFF4C4C),
  ),

  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF121212),
    titleTextStyle: TextStyle(color: Colors.white),
    iconTheme: IconThemeData(color: Colors.white),
  ),
  textTheme: const TextTheme(
    bodyLarge: TextStyle(
      color: Colors.white, // primary text in dark
    ),
    bodyMedium: TextStyle(
      color: Color(0xFFDBDBDB), // secondary text in dark
    ),
    titleLarge: TextStyle(
      color: Colors.white, // for big titles
      fontWeight: FontWeight.bold,
    ),
  ),
);
