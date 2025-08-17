import 'package:flutter/material.dart';

class PatientListItem extends StatelessWidget {
  final String patientName;
  final String patientAge;
  final String patientGender;
  final String patientAvatarUrl;

  const PatientListItem({
    super.key,
    required this.patientName,
    required this.patientAge,
    required this.patientGender,
    required this.patientAvatarUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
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
                    "Age: $patientAge | Gender: $patientGender",
                    style: TextStyle(color: Colors.grey[400]),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            // Action Icon to view patient details
            IconButton(
              icon: Icon(Icons.arrow_forward_ios_rounded, color: Colors.grey[600]),
              onPressed: () {
                // TODO: Navigate to this patient's detailed record
              },
            ),
          ],
        ),
      ),
    );
  }
}