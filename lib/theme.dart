import 'package:flutter/material.dart';
import 'package:storiesphere/text_theme.dart';


ThemeData lightMode = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: Color(0xFFD3D0E5),
    primaryColor: Color(0xFFDCD7D4),
    colorScheme: ColorScheme.light(
      primary: Color(0xFF2E2521),
      primaryContainer: Color(0xFF9C8CB9), 
      secondaryContainer: Color(0xFF9992BF), 
      tertiaryContainer: Color(0xFF6C5F8D), 
      surface: Color(0xFFEDDEE5), 
      error: Color(0xFFFA5563),
    ),
    textTheme: STextTheme.lightTextTheme,

  );

ThemeData darkMode = ThemeData(
  brightness: Brightness.dark,
    scaffoldBackgroundColor: Color(0xFFD3D0E5),
    primaryColor: Color(0xFFDCD7D4),
    colorScheme: ColorScheme.light(
      primary: Color(0xFF2E2521),
      primaryContainer: Color(0xFF9C8CB9), 
      secondaryContainer: Color(0xFF9992BF), 
      tertiaryContainer: Color(0xFF6C5F8D), 
      surface: Color(0xFFEDDEE5), 
      error: Color(0xFFFA5563),
    ),
  textTheme: STextTheme.darkTextTheme,
  );

