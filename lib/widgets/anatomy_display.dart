import 'package:flutter/material.dart';

class AnatomyDisplay extends StatelessWidget {
  const AnatomyDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.person_search_rounded, size: 80, color: Colors.blueAccent),
            SizedBox(height: 16),
            Text(
              "Anatomy Graphic",
              style: TextStyle(fontSize: 24, color: Colors.white54),
            ),
          ],
        ),
      ),
    );
  }
}