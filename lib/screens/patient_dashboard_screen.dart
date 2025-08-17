import 'package:flutter/material.dart';
// We will create these files next. Errors are expected.
import 'package:vitalink/screens/patient_tabs/patient_home_tab.dart';
import 'package:vitalink/screens/patient_tabs/doctor_directory_tab.dart';
import 'package:vitalink/screens/patient_tabs/medical_records_tab.dart';
import 'package:vitalink/screens/patient_tabs/patient_profile_tab.dart';

class PatientDashboardScreen extends StatefulWidget {
  const PatientDashboardScreen({super.key});

  @override
  State<PatientDashboardScreen> createState() => _PatientDashboardScreenState();
}

class _PatientDashboardScreenState extends State<PatientDashboardScreen> {
  int _selectedIndex = 0; // Remembers the currently selected tab

  // A list of the widgets to display for each tab
  static const List<Widget> _widgetOptions = <Widget>[
    PatientHomeTab(),
    DoctorDirectoryTab(),
    MedicalRecordsTab(),
    PatientProfileTab(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home_filled),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search_rounded),
            label: 'Find a Doctor',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.folder_copy_rounded),
            label: 'My Records',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Theme.of(context).primaryColor,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        showUnselectedLabels: true,
      ),
    );
  }
}