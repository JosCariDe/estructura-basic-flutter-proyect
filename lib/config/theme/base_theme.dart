import 'package:flutter/material.dart';
import 'common_theme.dart';

ThemeData createTheme({
  required Brightness brightness,
  required Color primaryColor,
  required Color secondaryColor,
  required Color backgroundColor,
  required Color scaffoldBackgroundColor,
  required Color cardColor,
  required Color textColor,
  required Color subtleTextColor,
  required Color onPrimary,
  required Color onSecondary,
  BorderSide? inputBorderSide,
}) {
  return ThemeData(
    brightness: brightness,
    primaryColor: primaryColor,
    scaffoldBackgroundColor: scaffoldBackgroundColor,
    cardColor: cardColor,
    appBarTheme: AppBarTheme(
      color: backgroundColor,
      elevation: 0,
      iconTheme: IconThemeData(color: textColor),
    ),
    textTheme: createTextTheme(textColor, subtleTextColor),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: onPrimary,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: cardColor,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: inputBorderSide ?? BorderSide.none,
      ),
      hintStyle: TextStyle(color: subtleTextColor),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.all(primaryColor),
      trackColor: WidgetStateProperty.all(primaryColor.withValues(alpha: 0.5)),
    ),
    colorScheme: ColorScheme(
      brightness: brightness,
      primary: primaryColor,
      secondary: secondaryColor,
      surface: backgroundColor,
      error: Colors.red, 
      onPrimary: onPrimary,
      onSecondary: onSecondary,
      onSurface: textColor,
      onError: Colors.white,
    ),
  );
}
