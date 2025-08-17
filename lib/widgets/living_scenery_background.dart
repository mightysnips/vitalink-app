import 'dart:math';
import 'dart:ui'; // <<<--- THIS IS THE CRITICAL LINE THAT WAS MISSING
import 'package:flutter/material.dart';
import 'package:simple_animations/simple_animations.dart';

// An enum to represent the time of day
enum TimeOfDayState { morning, evening }

class LivingSceneryBackground extends StatelessWidget {
  const LivingSceneryBackground({super.key});

  @override
  Widget build(BuildContext context) {
    // Determine the time of day
    final hour = DateTime.now().hour;
    final timeState = (hour >= 18 || hour < 6) ? TimeOfDayState.evening : TimeOfDayState.morning;

    return Stack(
      children: [
        // Layer 1: The Sky Gradient
        Positioned.fill(
          child: AnimatedContainer(
            duration: const Duration(seconds: 1),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: _getSkyColors(timeState),
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
        ),

        // Layer 2: The smooth stars (only visible at night)
        if (timeState == TimeOfDayState.evening) const TwinklingStars(),

        // Layer 3: The Sun/Moon
        SunOrMoon(timeState: timeState),
        
        // Layer 4: The Mountains at the bottom
        const Align(
          alignment: Alignment.bottomCenter,
          child: Mountains(),
        ),
      ],
    );
  }

  List<Color> _getSkyColors(TimeOfDayState timeState) {
    if (timeState == TimeOfDayState.morning) {
      return [const Color(0xFF87CEEB), const Color(0xFFF0C8A0)]; // Sky Blue to Sunrise Orange
    } else {
      return [const Color(0xFF0D1B2A), const Color(0xFF2A3A4E)]; // Deep Night Blue
    }
  }
}

// --- Helper Widgets ---

class SunOrMoon extends StatelessWidget {
  final TimeOfDayState timeState;
  const SunOrMoon({super.key, required this.timeState});
  @override
  Widget build(BuildContext context) {
    return PlayAnimationBuilder<double>(
      tween: (timeState == TimeOfDayState.morning) ? Tween(begin: 150.0, end: 50.0) : Tween(begin: 50.0, end: 150.0),
      duration: const Duration(seconds: 2),
      curve: Curves.easeInOut,
      builder: (context, value, child) {
        return Positioned(top: value, left: MediaQuery.of(context).size.width * 0.2, child: child!);
      },
      child: Container(
        width: 60, height: 60,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: (timeState == TimeOfDayState.evening) ? const Color(0xFFF5F3CE) : const Color(0xFFFFD700),
          boxShadow: [BoxShadow(color: ((timeState == TimeOfDayState.evening) ? const Color(0xFFF5F3CE) : const Color(0xFFFFD700)).withOpacity(0.5), blurRadius: 20, spreadRadius: 5)],
        ),
      ),
    );
  }
}

class Mountains extends StatelessWidget {
  const Mountains({super.key});
  @override
  Widget build(BuildContext context) {
    return CustomPaint(size: Size(MediaQuery.of(context).size.width, 200), painter: MountainPainter());
  }
}

class MountainPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xFF1D2A3D);
    final path = Path();
    path.moveTo(0, size.height);
    path.lineTo(0, size.height * 0.6);
    path.quadraticBezierTo(size.width * 0.15, size.height * 0.4, size.width * 0.3, size.height * 0.7);
    path.quadraticBezierTo(size.width * 0.5, size.height * 0.9, size.width * 0.7, size.height * 0.6);
    path.quadraticBezierTo(size.width * 0.85, size.height * 0.3, size.width, size.height * 0.5);
    path.lineTo(size.width, size.height);
    path.close();
    canvas.drawPath(path, paint);
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// --- Glassmorphism Container ---
class GlassmorphicContainer extends StatelessWidget {
  final Widget child;
  const GlassmorphicContainer({super.key, required this.child});
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20.0),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0), // This will now work
        child: Container(
          padding: const EdgeInsets.all(24.0),
          decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), borderRadius: BorderRadius.circular(20.0), border: Border.all(color: Colors.white.withOpacity(0.2))),
          child: child,
        ),
      ),
    );
  }
}

// --- The Improved Twinkling Stars ---
class Star {
  final Offset position;
  final double size;
  final Duration delay;
  Star({required this.position, required this.size, required this.delay});
}
class TwinklingStars extends StatefulWidget {
  const TwinklingStars({super.key});
  @override
  State<TwinklingStars> createState() => _TwinklingStarsState();
}
class _TwinklingStarsState extends State<TwinklingStars> {
  late List<Star> _stars;
  @override
  void initState() {
    super.initState();
    _stars = _createStars();
  }
  List<Star> _createStars() {
    final random = Random();
    return List.generate(150, (index) {
      return Star(
        position: Offset(random.nextDouble(), random.nextDouble()),
        size: random.nextDouble() * 2.0 + 0.5,
        delay: Duration(milliseconds: random.nextInt(3000)),
      );
    });
  }
  @override
  Widget build(BuildContext context) {
    return MirrorAnimationBuilder<double>(
      tween: Tween(begin: 0.1, end: 1.0),
      duration: const Duration(seconds: 3),
      curve: Curves.easeInOut,
      builder: (context, value, child) {
        return CustomPaint(
          size: Size.infinite,
          painter: StarPainter(stars: _stars, animationValue: value),
        );
      },
    );
  }
}
class StarPainter extends CustomPainter {
  final List<Star> stars;
  final double animationValue;
  StarPainter({required this.stars, required this.animationValue});
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white;
    for (final star in stars) {
      final opacity = (sin((animationValue * 2 * pi) + star.delay.inMilliseconds) + 1) / 2;
      paint.color = Colors.white.withOpacity(opacity.clamp(0.1, 1.0));
      final starPosition = Offset(star.position.dx * size.width, star.position.dy * size.height * 0.7);
      canvas.drawCircle(starPosition, star.size, paint);
    }
  }
  @override
  bool shouldRepaint(covariant StarPainter oldDelegate) {
    return oldDelegate.animationValue != animationValue;
  }
}