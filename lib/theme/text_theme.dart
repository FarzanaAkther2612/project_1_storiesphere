
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class STextTheme{
  STextTheme._();

  static TextTheme lightTextTheme = TextTheme(
    
    headlineLarge: GoogleFonts.nunitoSans(
      fontSize: 30.0,
      fontWeight: FontWeight.w700,
      color: Colors.black,
    ),
    headlineMedium: GoogleFonts.hind(
      fontSize: 32.0,
      fontWeight: FontWeight.w600,
      color: Colors.black,
    ),
    
    titleLarge: GoogleFonts.nunitoSans(
      fontSize: 28.0,
      fontWeight: FontWeight.w700,
      color: Colors.black,
    ),
    titleMedium: GoogleFonts.nunitoSans(
      fontSize: 18.0,
      fontWeight: FontWeight.w900,
      color: Colors.black,
    ),
    titleSmall: GoogleFonts.albertSans(
      fontSize: 12.0,
      fontWeight: FontWeight.w500,
      color: Colors.black,
    ),
    
    bodyLarge: GoogleFonts.hind(
      fontSize: 20.0,
      fontWeight: FontWeight.normal,
      color: Colors.black,
    ),
    bodyMedium: GoogleFonts.hind(
      fontSize: 24.0,
      fontWeight: FontWeight.w600,
      color: Colors.black
    ),
    bodySmall: GoogleFonts.hind(
      fontSize: 18.0,
      fontWeight: FontWeight.normal,
      color: Colors.black,
    ),
    
    labelMedium: GoogleFonts.albertSans(
      fontSize: 12.0,
      fontWeight: FontWeight.w500,
      color: Colors.black,
    ),
    labelSmall: GoogleFonts.hind(
      fontSize: 16.0,
      fontWeight: FontWeight.normal,
      color: Colors.black,
    ),
  );

  static TextTheme darkTextTheme = TextTheme(

    headlineLarge: GoogleFonts.nunitoSans(
    fontSize: 30.0,
    fontWeight: FontWeight.w700,
    color: Colors.white,
  ),
  headlineMedium: GoogleFonts.hind(
    fontSize: 32.0,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  ),
  
  titleLarge: GoogleFonts.nunitoSans(
    fontSize: 28.0,
    fontWeight: FontWeight.w700,
    color: Colors.white,
  ),
  titleMedium: GoogleFonts.nunitoSans(
    fontSize: 18.0,
    fontWeight: FontWeight.w900,
    color: Colors.white,
  ),
  titleSmall: GoogleFonts.albertSans(
    fontSize: 12.0,
    fontWeight: FontWeight.w500,
    color: Colors.white,
  ),
  
  bodyLarge: GoogleFonts.hind(
    fontSize: 20.0,
    fontWeight: FontWeight.normal,
    color: Colors.white,
  ),
  bodyMedium: GoogleFonts.hind(
    fontSize: 24.0,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  ),
  bodySmall: GoogleFonts.hind(
    fontSize: 18.0,
    fontWeight: FontWeight.normal,
    color: Colors.white,
  ),
  
  labelMedium: GoogleFonts.albertSans(
    fontSize: 12.0,
    fontWeight: FontWeight.w500,
    color: Colors.white,
  ),
  labelSmall: GoogleFonts.hind(
    fontSize: 16.0,
    fontWeight: FontWeight.normal,
    color: Colors.white,
  ),
  );
}
