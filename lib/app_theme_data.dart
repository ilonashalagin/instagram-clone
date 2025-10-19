import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

TextTheme _googleFontRobotoTheme = GoogleFonts.robotoTextTheme();
OutlinedButtonThemeData _outlinedButtonButtonTheme = OutlinedButtonThemeData(
style:OutlinedButton.styleFrom(
side: BorderSide(
color: Color(0xFF0095F6))));

class AppThemeData{
final ThemeData _lightThemeData = ThemeData(
      colorScheme: ColorScheme.fromSeed(
          seedColor: Color(0xFF0095F6)),
      textTheme: _googleFontRobotoTheme,
      outlinedButtonTheme: _outlinedButtonButtonTheme,
  );

final ThemeData _darkThemeData = ThemeData(
      colorScheme: ColorScheme.fromSeed(
          brightness: Brightness.dark,
          seedColor: Color(0xFF334155)),
      textTheme: _googleFontRobotoTheme,
      outlinedButtonTheme: _outlinedButtonButtonTheme
  );


light() {
  return _lightThemeData;
}

dark() {
  return _darkThemeData;
}}
