import 'package:flutter/material.dart';
import 'package:vitalink/theme/app_theme.dart';

class VitalsDisplay extends StatelessWidget {
  const VitalsDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    // URL for a cool, futuristic anatomy graphic
    const String anatomyImageUrl = 'https://firebasestorage.googleapis.com/v0/b/flutter-sandbox-94888.appspot.com/o/anatomy.png?alt=media&token=f031023d-b68e-4a82-94a1-7c9367c9c0f9';

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      clipBehavior: Clip.antiAlias, // Ensures the image respects the rounded corners
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Layer 1: The Anatomy Image
          Image.network(
            anatomyImageUrl,
            fit: BoxFit.cover,
            opacity: const AlwaysStoppedAnimation(0.6), // Make it a bit faded to look futuristic
          ),

          // Layer 2: A subtle vignette effect to darken the edges
          Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.center,
                radius: 1.0,
                colors: [
                  Colors.transparent,
                  Theme.of(context).cardTheme.color!.withOpacity(1.0),
                ],
                stops: const [0.4, 1.0],
              ),
            ),
          ),
          
          // Layer 3: The actual vitals information
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end, // Position it at the bottom
              children: [
                const Text(
                  "Heart Rate",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      "75",
                      style: TextStyle(
                        fontSize: 60,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.secondaryGreen,
                        height: 1.0,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      "bpm",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                        color: AppTheme.secondaryGreen.withOpacity(0.8),
                      ),
                    ),
                  ],
                ),
                 const SizedBox(height: 4),
                Text(
                  "Today - 11:15 AM",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[500],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}