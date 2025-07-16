import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const blush = Color(0xFFF4E4E0);
const ink = Color(0xFF2C1810);
const rose = Color(0xFFA64B4B);
const cream = Color(0xFFFBF6F2);

ThemeData rowanTheme() {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: const ColorScheme.light(primary: rose, secondary: ink, surface: cream, onPrimary: Colors.white, onSurface: ink),
    scaffoldBackgroundColor: cream,
  );
  return base.copyWith(
    textTheme: GoogleFonts.jostTextTheme(base.textTheme),
    appBarTheme: const AppBarTheme(backgroundColor: cream, foregroundColor: ink, elevation: 0),
  );
}
