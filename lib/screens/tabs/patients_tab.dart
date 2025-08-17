import 'package:flutter/material.dart';
// Import the new widget we just created
import 'package:vitalink/widgets/patient_list_item.dart';

class PatientsTab extends StatelessWidget {
  const PatientsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Fake data for the patient list
    final patients = [
      {"name": "Carlos Rodriguez", "age": "45", "gender": "Male", "avatar": "https://randomuser.me/api/portraits/men/45.jpg"},
      {"name": "Samantha Lee", "age": "32", "gender": "Female", "avatar": "https://randomuser.me/api/portraits/women/45.jpg"},
      {"name": "David Chen", "age": "68", "gender": "Male", "avatar": "https://randomuser.me/api/portraits/men/68.jpg"},
      {"name": "Fatima Al-Jamil", "age": "29", "gender": "Female", "avatar": "https://randomuser.me/api/portraits/women/29.jpg"},
      {"name": "Michael Brown", "age": "51", "gender": "Male", "avatar": "https://randomuser.me/api/portraits/men/51.jpg"},
      {"name": "Emily White", "age": "24", "gender": "Female", "avatar": "https://randomuser.me/api/portraits/women/24.jpg"},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Patients"),
        elevation: 0,
        backgroundColor: theme.scaffoldBackgroundColor,
      ),
      body: Column(
        children: [
          // --- Search Bar ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search patients by name...",
                hintStyle: TextStyle(color: Colors.grey[500]),
                prefixIcon: Icon(Icons.search, color: Colors.grey[500]),
                filled: true,
                fillColor: theme.cardTheme.color, // Use card color for the search field
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.0), // Make it pill-shaped
                  borderSide: BorderSide.none, // No border
                ),
              ),
            ),
          ),
          // --- Patient List ---
          Expanded(
            // Use Expanded so the ListView takes the remaining available space
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: patients.length,
              itemBuilder: (BuildContext context, int index) {
                final patient = patients[index];
                return PatientListItem(
                  patientName: patient["name"]!,
                  patientAge: patient["age"]!,
                  patientGender: patient["gender"]!,
                  patientAvatarUrl: patient["avatar"]!,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}