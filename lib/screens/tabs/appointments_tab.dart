import 'package:flutter/material.dart';
// Import the new widget we just created
import 'package:vitalink/widgets/appointment_list_item.dart';

class AppointmentsTab extends StatelessWidget {
  const AppointmentsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Using a Scaffold to get the standard app bar and background color
    return Scaffold(
      appBar: AppBar(
        title: const Text("Upcoming Appointments"),
        elevation: 0,
        backgroundColor: theme.scaffoldBackgroundColor,
      ),
      // ListView.builder is the most efficient way to create scrollable lists
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        // This tells the list how many items to build.
        // We'll use a hardcoded number for now.
        itemCount: 5,
        // This function builds each item in the list
        itemBuilder: (BuildContext context, int index) {
          // Fake data for demonstration
          final patientNames = ["Maria Garcia", "John Smith", "Li Wei", "Aisha Khan", "Chloe Dubois"];
          final times = ["09:30 AM", "10:15 AM", "11:00 AM", "01:30 PM", "02:15 PM"];
          final types = ["Video", "In-Person", "Video", "Video", "In-Person"];
          final avatars = [
            "https://randomuser.me/api/portraits/women/75.jpg",
            "https://randomuser.me/api/portraits/men/32.jpg",
            "https://randomuser.me/api/portraits/men/11.jpg",
            "https://randomuser.me/api/portraits/women/17.jpg",
            "https://randomuser.me/api/portraits/women/8.jpg"
          ];
          
          return AppointmentListItem(
            patientName: patientNames[index],
            appointmentTime: times[index],
            appointmentType: types[index],
            patientAvatarUrl: avatars[index],
          );
        },
      ),
    );
  }
}