import 'package:flutter/material.dart';
import 'dart:math';

// Convert to a StatefulWidget to handle animation
class CustomHeartLogo extends StatefulWidget {
  final double size;
  const CustomHeartLogo({super.key, this.size = 180.0}); // Increased default size

  @override
  State<CustomHeartLogo> createState() => _CustomHeartLogoState();
}

class _CustomHeartLogoState extends State<CustomHeartLogo>
    with SingleTickerProviderStateMixin { // Add this mixin for animation
      
  late AnimationController _controller;
  late Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();
    // Create an animation controller that runs for 10 seconds
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat(); // Make it loop forever

    // Define the animation to go from 0 to a full circle (2 * pi)
    _rotationAnimation = Tween<double>(begin: 0, end: 2 * pi).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose(); // Clean up the controller when the widget is removed
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _rotationAnimation,
      builder: (context, child) {
        // Use Transform.rotate to apply the rotation
        return Transform(
          // Rotate around the Y-axis to give a 3D feel
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.001) // Apply perspective
            ..rotateY(_rotationAnimation.value),
          alignment: FractionalOffset.center,
          child: child,
        );
      },
      child: Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF50E3C2).withOpacity(0.5),
              blurRadius: 30.0, // Increased blur for a stronger glow
              spreadRadius: 10.0, // Increased spread
            ),
          ],
        ),
        child: CustomPaint(
          painter: HeartPainter(),
          size: Size(widget.size, widget.size),
        ),
      ),
    );
  }
}

// The painter class is the same as before
class HeartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final heartPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF50E3C2), Color(0xFF25A98C)],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    final linePaint = Paint()
      ..color = Colors.white.withOpacity(0.9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.03
      ..strokeCap = StrokeCap.round;

    Path heartPath = Path();
    heartPath.moveTo(size.width * 0.5, size.height * 0.35);
    heartPath.cubicTo(size.width * 0.2, size.height * 0.1, -size.width * 0.25, size.height * 0.6, size.width * 0.5, size.height * 0.9);
    heartPath.moveTo(size.width * 0.5, size.height * 0.35);
    heartPath.cubicTo(size.width * 0.8, size.height * 0.1, size.width * 1.25, size.height * 0.6, size.width * 0.5, size.height * 0.9);
    
    Path linePath = Path();
    linePath.moveTo(size.width * 0.15, size.height * 0.6);
    linePath.lineTo(size.width * 0.3, size.height * 0.6);
    linePath.lineTo(size.width * 0.35, size.height * 0.55);
    linePath.lineTo(size.width * 0.45, size.height * 0.65);
    linePath.lineTo(size.width * 0.55, size.height * 0.45);
    linePath.lineTo(size.width * 0.65, size.height * 0.6);
    linePath.lineTo(size.width * 0.7, size.height * 0.57);
    linePath.lineTo(size.width * 0.85, size.height * 0.6);

    canvas.drawPath(heartPath, heartPaint);
    canvas.drawPath(linePath, linePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}