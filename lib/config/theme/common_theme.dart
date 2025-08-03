import 'package:flutter/material.dart';

TextTheme createTextTheme(Color textColor, Color subtleTextColor) {
  return TextTheme(
    bodyLarge: TextStyle(color: textColor),
    bodyMedium: TextStyle(color: subtleTextColor),
    titleLarge: TextStyle(color: textColor, fontWeight: FontWeight.bold),
    labelLarge: TextStyle(color: textColor, fontWeight: FontWeight.bold),
  );
}
