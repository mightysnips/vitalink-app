import 'package:flutter/material.dart';
import 'package:vitalink/models/patient_model.dart'; // Import our new model
import 'package:vitalink/theme/app_theme.dart';

class PatientOverviewCard extends StatelessWidget {
  final Patient patient;
  const PatientOverviewCard({super.key, required this.patient});

  @override
  Widget build(BuildContext context) {
    // These are the visual properties that will change based on status
    List<BoxShadow>? boxShadow;
    Widget? statusIndicator;
    double opacity = 1.0;

    // This is the core logic for your color-coding system
    switch (patient.status) {
      case PatientStatus.Critical:
        // For Critical, we apply a red glowing shadow to the container
        boxShadow = [
          BoxShadow(
            color: AppTheme.emergencyAccent.withOpacity(0.5),
            blurRadius: 12.0,
            spreadRadius: 2.0,
          )
        ];
        break;
      case PatientStatus.Serious:
        // For Serious, we add an orange tag to the left
        statusIndicator = Align(
          alignment: Alignment.centerLeft,
          child: Container(width: 5, height: 40, color: AppTheme.warmAccent),
        );
        break;
      case PatientStatus.Stable:
        // For Stable, we add a yellow bar at the bottom
        statusIndicator = Align(
          alignment: Alignment.bottomCenter,
          child: Container(height: 4, color: Colors.yellowAccent),
        );
        break;
      case PatientStatus.Discharged:
        // For Discharged, we fade the entire card
        opacity = 0.5;
        break;
      case PatientStatus.Normal:
      default:
        // For Normal, no special effects are applied
        break;
    }

    // We wrap the card in an Opacity widget for the "Discharged" state
    return Opacity(
      opacity: opacity,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: boxShadow, // Apply the red glow here
        ),
        child: Card(
          // The Card handles the main shape and color
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: ClipRRect( // ClipRRect ensures our status indicators respect the rounded corners
            borderRadius: BorderRadius.circular(16),
            child: Stack(
              children: [
                // The main content of the card
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundImage: NetworkImage(patient.avatarUrl),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              patient.name,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              patient.vitalSign,
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[400],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.more_vert_rounded, color: Colors.grey),
                    ],
                  ),
                ),
                // This is where the status indicators (orange tag, yellow bar) are drawn
                if (statusIndicator != null) statusIndicator,
              ],
            ),
          ),
        ),
      ),
    );
  }
}