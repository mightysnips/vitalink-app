import 'package:flutter/material.dart';

class MedicalRecordsTab extends StatelessWidget {
  const MedicalRecordsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Medical Records")),
       body: const Center(
        child: Text('Medical Records Content', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}