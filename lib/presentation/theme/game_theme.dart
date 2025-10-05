import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GameTheme {
  static ThemeData get theme {
    return ThemeData(
      scaffoldBackgroundColor: const Color(0xFF1C1C1C),
      textTheme: GoogleFonts.pressStart2pTextTheme(
        const TextTheme(
          displayLarge: TextStyle(fontSize: 40.0, fontWeight: FontWeight.bold),
          headlineMedium: TextStyle(fontSize: 30.0, fontStyle: FontStyle.italic),
          bodyLarge: TextStyle(fontSize: 14.0, fontFamily: 'Hind'),
        )
      ).apply(
        bodyColor: const Color(0xFF7CFC00),
        displayColor: const Color(0xFF7CFC00),
      ),
      colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.green).copyWith(background: const Color(0xFF1C1C1C))
    );
  }
}
