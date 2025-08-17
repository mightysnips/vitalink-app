import 'package:flutter/material.dart';

enum PatientStatus { Critical, Serious, Stable, Normal, Discharged }

class Patient {
  final String name;
  final String avatarUrl;
  final String vitalSign;
  final PatientStatus status;
  // --- NEW: Add a list of affected body parts ---
  final List<String> affectedBodyParts; // e.g., ["head", "chest"]

  const Patient({
    required this.name,
    required this.avatarUrl,
    required this.vitalSign,
    required this.status,
    this.affectedBodyParts = const [], // Default to an empty list
  });
}