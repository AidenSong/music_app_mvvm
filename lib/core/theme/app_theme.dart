import 'package:flutter/material.dart';
import 'package:music_app_mvvm/core/theme/app_pallete.dart';

class AppTheme {

  static OutlineInputBorder _border({
    Color borderColor = AppPallete.borderColor,
  }) => OutlineInputBorder(
    borderSide: BorderSide(
      color: borderColor,
      width: 3,
    ),
    borderRadius: BorderRadius.circular(10),
  );

  static final darkThemeMode =  ThemeData.dark().copyWith(
    scaffoldBackgroundColor: AppPallete.backgroundColor,
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: const EdgeInsets.all(27),
      enabledBorder: _border(),
      focusedBorder: _border(borderColor: AppPallete.gradient2),
    ),
  );
}