import 'package:flutter/material.dart';

class AppTheme {
  // --- CORE ACCENT COLORS ---
  static const Color primaryBlue = Color(0xFF4A90E2);
  static const Color secondaryGreen = Color(0xFF50E3C2);
  static const Color warmAccent = Color(0xFFF5A623); // Sunset Orange
  static const Color emergencyAccent = Color(0xFFD0021B); // Alert Red

  // --- Base Theme Properties (to avoid repetition) ---
  static final ThemeData _baseDarkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: primaryBlue,
    fontFamily: 'Inter',
    textTheme: const TextTheme(
      displayLarge: TextStyle(fontSize: 32.0, fontWeight: FontWeight.bold, color: Colors.white),
      headlineMedium: TextStyle(fontSize: 24.0, fontWeight: FontWeight.w600, color: Colors.white),
      bodyLarge: TextStyle(fontSize: 16.0, color: Colors.white),
      labelLarge: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w500, color: Colors.white),
    ),
    // This is the "Glassmorphism" style for all text fields
    inputDecorationTheme: InputDecorationTheme(
      labelStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
      prefixIconColor: Colors.white.withOpacity(0.7),
      filled: true,
      fillColor: Colors.white.withOpacity(0.1),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.white.withOpacity(0.8)),
      ),
    ),
    // THIS IS THE FIX: Provide a default, transparent AppBar theme
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
    ),
  );

  // --- 1. MORNING THEME (Professional Dark Blue) ---
  static final ThemeData morningTheme = _baseDarkTheme.copyWith(
    scaffoldBackgroundColor: const Color(0xFF121A26), // Deep, clear navy blue
    cardTheme: CardThemeData(
      color: const Color(0xFF1D2A3D), // Slightly lighter blue-grey for cards
      elevation: 4.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryBlue,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
      ),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(selectedItemColor: primaryBlue),
  );

  // --- 2. EVENING THEME (Natural Sunset/Night Hues) ---
  static final ThemeData eveningTheme = _baseDarkTheme.copyWith(
    scaffoldBackgroundColor: const Color(0xFF1C1B29), // Deep, warm twilight purple
    cardTheme: CardThemeData(
      color: const Color(0xFF2E2A40), // Softer, lighter purple for cards
      elevation: 4.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: warmAccent, // Use the sunset orange for buttons
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
      ),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(selectedItemColor: warmAccent),
  );

  // --- 3. EMERGENCY THEME (Subtle Red Tint) ---
  static final ThemeData emergencyTheme = _baseDarkTheme.copyWith(
    scaffoldBackgroundColor: const Color(0xFF2A191B), // A deep, dark red background
    cardTheme: CardThemeData(
      color: const Color(0xFF4D2A2D), // A slightly lighter red for cards
      elevation: 4.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: emergencyAccent,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
      ),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(selectedItemColor: emergencyAccent),
    appBarTheme: _baseDarkTheme.appBarTheme.copyWith(backgroundColor: emergencyAccent.withOpacity(0.1)),
  );
}