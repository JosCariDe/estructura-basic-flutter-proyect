import 'package:flutter/material.dart';
import 'base_theme.dart';
import 'color_schemes.dart';

class AppTheme {
  static ThemeData get dark {
    return createTheme(
      brightness: Brightness.dark,
      primaryColor: primaryColorDark,
      secondaryColor: secondaryDark,
      backgroundColor: backgroundColorDark,
      scaffoldBackgroundColor: scaffoldBackgroundColorDark,
      cardColor: cardColorDark,
      textColor: textColorDark,
      subtleTextColor: subtleTextColorDark,
      onPrimary: backgroundColorDark,
      onSecondary: backgroundColorDark,
    );
  }

  static ThemeData get light {
    return createTheme(
      brightness: Brightness.light,
      primaryColor: primaryColorLight,
      secondaryColor: secondaryLight,
      backgroundColor: backgroundColorLight,
      scaffoldBackgroundColor: scaffoldBackgroundColorLight,
      cardColor: cardColorLight,
      textColor: textColorLight,
      subtleTextColor: subtleTextColorLight,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      inputBorderSide: BorderSide(color: Colors.grey.shade300),
    );
  }
}
