import 'package:flutter/material.dart';

class GlowingLogo extends StatelessWidget {
  const GlowingLogo({super.key});

  @override
  Widget build(BuildContext context) {
    // The glow effect is created by a shadow on a container
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: AppTheme.secondaryGreen.withOpacity(0.4), // Glow color
            blurRadius: 20.0,
            spreadRadius: 5.0,
          ),
        ],
      ),
      child: const Icon(
        Icons.favorite, // The main heart icon
        color: AppTheme.secondaryGreen,
        size: 80,
      ),
    );
  }
}

// Re-add AppTheme colors here for the widget to use them
class AppTheme {
  static const Color secondaryGreen = Color(0xFF50E3C2);
}