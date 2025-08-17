import 'dart:math';
import 'package:flutter/material.dart';
import 'package:simple_animations/simple_animations.dart';
import 'package:vitalink/widgets/custom_heart_logo.dart';
import 'package:vitalink/widgets/living_scenery_background.dart';

class AnimatedSplashScreen extends StatefulWidget {
  // --- NEW: It now accepts the page to navigate to ---
  final Widget destination;
  const AnimatedSplashScreen({super.key, required this.destination});

  @override
  State<AnimatedSplashScreen> createState() => _AnimatedSplashScreenState();
}

class _AnimatedSplashScreenState extends State<AnimatedSplashScreen> {
  // ... (initState and animation logic is unchanged) ...
  late MovieTween tween;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final screenWidth = MediaQuery.of(context).size.width;
      final screenHeight = MediaQuery.of(context).size.height;
      final endPosition = Offset(screenWidth * 0.3, screenHeight * 0.4);
      setState(() {
        tween = MovieTween()
          ..scene(begin: const Duration(milliseconds: 500), duration: const Duration(seconds: 1)).tween(AniProps.textOpacity, Tween(begin: 0.0, end: 1.0))
          ..scene(duration: const Duration(seconds: 1, milliseconds: 500)).tween(AniProps.textOpacity, Tween(begin: 1.0, end: 1.0))
          ..scene(duration: const Duration(milliseconds: 500)).tween(AniProps.textOpacity, Tween(begin: 1.0, end: 0.0))
          ..scene(begin: const Duration(seconds: 3), duration: const Duration(milliseconds: 1200), curve: Curves.easeInOut)
            .tween(AniProps.scale, Tween(begin: 1.0, end: 0.1))
            .tween(AniProps.position, Tween(begin: Offset.zero, end: endPosition));
      });
    });
  }
  
  @override
  Widget build(BuildContext context) {
    if (this.tween == null) { return const Scaffold(body: Center(child: CircularProgressIndicator())); }
    final hour = DateTime.now().hour;
    final bool isDayTime = (hour >= 6 && hour < 18);
    return Scaffold(
      body: PlayAnimationBuilder<Movie>(
        tween: tween,
        duration: tween.duration,
        onCompleted: () {
          Navigator.of(context).pushReplacement(
            PageRouteBuilder(
              // --- NEW: It navigates to the provided destination ---
              pageBuilder: (context, animation, secondaryAnimation) => widget.destination,
              transitionsBuilder: (context, animation, secondaryAnimation, child) {
                return FadeTransition(opacity: animation, child: child);
              },
            ),
          );
        },
        builder: (context, value, child) {
          // ... (The rest of the build method is unchanged) ...
          return Stack(children: [const LivingSceneryBackground(), Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Transform.translate(offset: value.get(AniProps.position), child: Stack(alignment: Alignment.center, children: [if (value.get(AniProps.scale) < 1.0) Opacity(opacity: (1.0 - value.get(AniProps.scale)).clamp(0.0, 1.0), child: isDayTime ? const SunrayEffect(size: 250) : const ParticleTrail(size: 200),), Transform.scale(scale: value.get(AniProps.scale), child: const CustomHeartLogo(size: 200),),],),), const SizedBox(height: 24), Opacity(opacity: value.get(AniProps.textOpacity), child: const Text("Loading Vitals...", style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.w300)),),],),),]);
        },
      ),
    );
  }
}
// ... (SunrayEffect, ParticleTrail, and their painters are unchanged) ...