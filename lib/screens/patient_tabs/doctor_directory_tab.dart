import 'package:flutter/material.dart';

class DoctorDirectoryTab extends StatelessWidget {
  const DoctorDirectoryTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Find a Doctor")),
      body: const Center(
        child: Text('Doctor Directory Content', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}