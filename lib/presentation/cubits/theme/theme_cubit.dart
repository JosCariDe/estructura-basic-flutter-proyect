import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ThemeCubit extends Cubit<ThemeData> {
  ThemeCubit({
    required bool isDarkMode,
    required ThemeData lightTheme,
    required ThemeData darkTheme,
  }) : _lightTheme = lightTheme,
       _darkTheme = darkTheme,
       super(isDarkMode ? darkTheme : lightTheme);

  final ThemeData _lightTheme;
  final ThemeData _darkTheme;

  void toggleTheme() {
    if (state == _lightTheme) {
      emit(_darkTheme);
    } else {
      emit(_lightTheme);
    }
  }
}
