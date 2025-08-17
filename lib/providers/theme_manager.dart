import 'package:flutter/material.dart';
import 'package:vitalink/theme/app_theme.dart';

// An enum to represent our different theme states
enum ThemeState { morning, evening, emergency }

class ThemeManager with ChangeNotifier {
  ThemeData _currentTheme = AppTheme.morningTheme; // Default theme
  ThemeState _themeState = ThemeState.morning;

  ThemeData get currentTheme => _currentTheme;
  ThemeState get themeState => _themeState;

  ThemeManager() {
    // Automatically set the theme based on the time of day when the app starts
    _updateThemeBasedOnTime();
  }

  void _updateThemeBasedOnTime() {
    final hour = DateTime.now().hour;
    // Let's say evening starts at 6 PM (18:00)
    if (hour >= 18 || hour < 6) { // Evening from 6 PM to 6 AM
      _currentTheme = AppTheme.eveningTheme;
      _themeState = ThemeState.evening;
    } else { // Morning from 6 AM to 6 PM
      _currentTheme = AppTheme.morningTheme;
      _themeState = ThemeState.morning;
    }
    notifyListeners(); // Tell the app to update its UI
  }

  void setEmergencyTheme(bool isEmergency) {
    if (isEmergency) {
      _currentTheme = AppTheme.emergencyTheme;
      _themeState = ThemeState.emergency;
    } else {
      // When the emergency is over, go back to the correct time-based theme
      _updateThemeBasedOnTime();
    }
    notifyListeners(); // Tell the app to update its UI
  }
}