import 'package:flutter/material.dart';
import 'package:storiesphere/theme/text_theme.dart';


ThemeData lightMode = ThemeData(
    scaffoldBackgroundColor: Color(0xFFD3D0E5),
    canvasColor: Color(0xFFD3D0E5),
    colorScheme: ColorScheme.light(
      primary: Color(0xFF9992BF),
      secondary: Color(0xFF9C8CB9),
      tertiary: Color(0xFFEDDEE5),
      primaryContainer: Color(0xFF6C5F8D), 
      secondaryContainer: Color(0xFF4C406E), 
      inversePrimary: Color(0xFFF5F5F5),
      surface: Color(0xFFD3D0E5),
      error: Color(0xFFFA5563),
    ),
    textTheme: STextTheme.lightTextTheme,
  );

