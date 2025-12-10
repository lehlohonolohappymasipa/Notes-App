import 'package:flutter/material.dart';

ThemeData lightmode = ThemeData(
  colorScheme: ColorScheme.light(
    brightness: Brightness.light,
    primary: Color.fromARGB(255, 234, 228, 233),
    onPrimary: Color.fromARGB(255, 80, 81, 74),
    secondary: Colors.white,
  ),
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.white,
    foregroundColor: Color.fromARGB(255, 80, 81, 74),
  ),
);

ThemeData darkMode = ThemeData(
  colorScheme: ColorScheme.dark(
    brightness: Brightness.dark,
    primary: Color.fromARGB(255, 44, 42, 48), // dark background
    onPrimary: Color.fromARGB(255, 220, 220, 210), // light text/icons
    secondary: Color.fromARGB(255, 30, 30, 30), // darker accent
  ),
  appBarTheme: AppBarTheme(
    backgroundColor: Color.fromARGB(255, 30, 30, 30),
    foregroundColor: Color.fromARGB(255, 220, 220, 210),
  ),
);
