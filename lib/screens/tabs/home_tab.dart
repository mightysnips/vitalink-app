import 'package:flutter/material.dart';
import 'package:vitalink/models/patient_model.dart';
import 'package:vitalink/widgets/patient_overview_card.dart';
import 'package:vitalink/widgets/notifications_panel.dart';
import 'package:vitalink/theme/app_theme.dart'; // Import theme for colors

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

// Add TickerProviderStateMixin for the breathing animation
class _HomeTabState extends State<HomeTab> with TickerProviderStateMixin {
  Set<String> _highlightedBodyParts = {};
  late AnimationController _breathingController;
  late Animation<double> _breathingAnimation;

  final List<Patient> patients = [
    const Patient(name: "Kristin Jacobs", avatarUrl: "https://randomuser.me/api/portraits/women/65.jpg", vitalSign: "Abnormal ECG Detected", status: PatientStatus.Critical, affectedBodyParts: ["chest"]),
    const Patient(name: "Oscar Hemandez", avatarUrl: "https://randomuser.me/api/portraits/men/32.jpg", vitalSign: "High Fever: 102.5°F", status: PatientStatus.Serious, affectedBodyParts: ["head"]),
    const Patient(name: "Edward Wong", avatarUrl: "https://randomuser.me/api/portraits/men/11.jpg", vitalSign: "BP: 155/95 mmHg", status: PatientStatus.Stable, affectedBodyParts: ["left-arm"]),
  ];

  @override
  void initState() {
    super.initState();
    _breathingController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _breathingAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _breathingController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _breathingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dashboard"), backgroundColor: Colors.transparent, elevation: 0),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Column 1: Patient List
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Patient Overview", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  Expanded(
                    child: ListView.builder(
                      itemCount: patients.length,
                      itemBuilder: (context, index) {
                        return MouseRegion(
                          onEnter: (_) => setState(() => _highlightedBodyParts = patients[index].affectedBodyParts.toSet()),
                          onExit: (_) => setState(() => _highlightedBodyParts = {}),
                          child: PatientOverviewCard(patient: patients[index]),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            
            // --- COLUMN 2: The Interactive Diagram (Now built directly here) ---
            Expanded(
              flex: 3,
              child: Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: AnimatedBuilder(
                    animation: _breathingAnimation,
                    builder: (context, child) {
                      return Transform.scale(
                        scale: _breathingAnimation.value,
                        child: CustomPaint(
                          painter: AnatomyPainter(highlightedParts: _highlightedBodyParts),
                          size: Size.infinite,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            // Column 3: Notifications
            const Expanded(flex: 2, child: NotificationsPanel()),
          ],
        ),
      ),
    );
  }
}

// ===================================================================
// --- THE CORRECT, PROFESSIONAL PAINTER IS NOW INSIDE THE SAME FILE ---
// ===================================================================
class AnatomyPainter extends CustomPainter {
  final Set<String> highlightedParts;
  AnatomyPainter({required this.highlightedParts});

  @override
  void paint(Canvas canvas, Size size) {
    canvas.translate(size.width / 2, size.height / 2);
    final scale = size.width / 300;

    final highlightColor = AppTheme.emergencyAccent;
    final defaultColor = AppTheme.secondaryGreen;

    final Map<String, Path> bodyParts = {
      'head': Path()..addPolygon([Offset(-25*scale, -170*scale), Offset(25*scale, -170*scale), Offset(50*scale, -150*scale), Offset(50*scale, -120*scale), Offset(25*scale, -100*scale), Offset(-25*scale, -100*scale), Offset(-50*scale, -120*scale), Offset(-50*scale, -150*scale)], true),
      'neck': Path()..addPolygon([Offset(-15*scale, -100*scale), Offset(15*scale, -100*scale), Offset(20*scale, -80*scale), Offset(-20*scale, -80*scale)], true),
      'chest': Path()..addPolygon([Offset(-20*scale, -80*scale), Offset(20*scale, -80*scale), Offset(70*scale, -30*scale), Offset(-70*scale, -30*scale)], true),
      'abdomen': Path()..addPolygon([Offset(-70*scale, -30*scale), Offset(70*scale, -30*scale), Offset(50*scale, 50*scale), Offset(-50*scale, 50*scale)], true),
      'left-arm': Path()..addPolygon([Offset(-70*scale, -25*scale), Offset(-85*scale, -15*scale), Offset(-75*scale, 100*scale), Offset(-60*scale, 100*scale)], true),
      'right-arm': Path()..addPolygon([Offset(70*scale, -25*scale), Offset(85*scale, -15*scale), Offset(75*scale, 100*scale), Offset(60*scale, 100*scale)], true),
      'left-leg': Path()..addPolygon([Offset(-50*scale, 50*scale), Offset(-20*scale, 50*scale), Offset(-10*scale, 180*scale), Offset(-40*scale, 180*scale)], true),
      'right-leg': Path()..addPolygon([Offset(50*scale, 50*scale), Offset(20*scale, 50*scale), Offset(10*scale, 180*scale), Offset(40*scale, 180*scale)], true),
    };

    for (var entry in bodyParts.entries) {
      final partId = entry.key;
      final path = entry.value;
      final isHighlighted = highlightedParts.contains(partId);

      final fillPaint = Paint()..color = isHighlighted ? highlightColor.withOpacity(0.5) : defaultColor.withOpacity(0.1)..style = PaintingStyle.fill;
      final strokePaint = Paint()..color = isHighlighted ? highlightColor : defaultColor..style = PaintingStyle.stroke..strokeWidth = isHighlighted ? 2.5 : 1.5;

      canvas.drawPath(path, fillPaint);
      canvas.drawPath(path, strokePaint);
    }
  }

  @override
  bool shouldRepaint(covariant AnatomyPainter oldDelegate) {
    return oldDelegate.highlightedParts != highlightedParts;
  }
}