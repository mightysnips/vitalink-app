import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vitalink/providers/theme_manager.dart';
import 'package:vitalink/theme/app_theme.dart'; // Import AppTheme for fallback colors

// Import the tab screens
import 'package:vitalink/screens/tabs/home_tab.dart';
import 'package:vitalink/screens/tabs/appointments_tab.dart';
import 'package:vitalink/screens/tabs/patients_tab.dart';
import 'package:vitalink/screens/tabs/profile_tab.dart';

class DoctorDashboardScreen extends StatefulWidget {
  const DoctorDashboardScreen({super.key});

  @override
  State<DoctorDashboardScreen> createState() => _DoctorDashboardScreenState();
}

class _DoctorDashboardScreenState extends State<DoctorDashboardScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _widgetOptions = <Widget>[
    HomeTab(),
    AppointmentsTab(),
    PatientsTab(),
    ProfileTab(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // We get the theme from the manager to ensure it's correct
    final themeManager = Provider.of<ThemeManager>(context);

    return Scaffold(
      // The body simply shows the selected tab widget
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.dashboard_rounded), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_month_rounded), label: 'Appointments'),
          BottomNavigationBarItem(icon: Icon(Icons.people_alt_rounded), label: 'Patients'),
          BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: 'Profile'),
        ],
        currentIndex: _selectedIndex,
        
        // --- THIS IS THE CORRECTED, NULL-SAFE CODE ---
        // We use the '??' operator to provide a default color if the theme's color is null.
        selectedItemColor: themeManager.currentTheme.bottomNavigationBarTheme.selectedItemColor ?? AppTheme.primaryBlue,
        unselectedItemColor: Colors.grey,
        backgroundColor: themeManager.currentTheme.cardTheme.color ?? const Color(0xFF1D2A3D),
        
        type: BottomNavigationBarType.fixed,
        showUnselectedLabels: true,
        onTap: _onItemTapped,
      ),
    );
  }
}