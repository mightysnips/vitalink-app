import 'package:flutter/material.dart';
import 'package:vitalink/theme/app_theme.dart'; // We'll need our theme colors

class AppointmentListItem extends StatelessWidget {
  final String patientName;
  final String appointmentTime;
  final String appointmentType; // e.g., "Video" or "In-Person"
  final String patientAvatarUrl; // URL for the patient's photo

  const AppointmentListItem({
    super.key,
    required this.patientName,
    required this.appointmentTime,
    required this.appointmentType,
    required this.patientAvatarUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      // The card will use the dark theme we defined
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            // Patient Avatar
            CircleAvatar(
              radius: 30,
              backgroundImage: NetworkImage(patientAvatarUrl),
              backgroundColor: Colors.grey[800],
            ),
            const SizedBox(width: 16),
            // Patient Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    patientName,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Time: $appointmentTime",
                    style: TextStyle(color: Colors.grey[400]),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            // Appointment Type and Action
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // A nice chip for the appointment type
                Chip(
                  label: Text(
                    appointmentType,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                  backgroundColor: appointmentType == "Video" 
                    ? AppTheme.primaryBlue 
                    : AppTheme.secondaryGreen,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                ),
                const SizedBox(height: 4),
                // A button to start the consultation
                Icon(Icons.arrow_forward_ios_rounded, color: Colors.grey[600]),
              ],
            )
          ],
        ),
      ),
    );
  }
}