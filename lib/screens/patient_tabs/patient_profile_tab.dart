import 'package:flutter/material.dart';

class PatientProfileTab extends StatelessWidget {
  const PatientProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Profile")),
       body: const Center(
        child: Text('Patient Profile Content', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}