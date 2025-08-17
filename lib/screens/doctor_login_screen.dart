import 'package:flutter/material.dart';
import 'package:vitalink/widgets/living_scenery_background.dart';
import 'package:vitalink/screens/animated_splash_screen.dart';

class DoctorLoginScreen extends StatefulWidget {
  const DoctorLoginScreen({super.key});
  @override
  State<DoctorLoginScreen> createState() => _DoctorLoginScreenState();
}

class _DoctorLoginScreenState extends State<DoctorLoginScreen> {
  final _doctorIdController = TextEditingController();
  final _passwordController = TextEditingController();
  final _otpController = TextEditingController();

  @override
  void dispose() {
    _doctorIdController.dispose();
    _passwordController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  void _loginDoctor() {
    //Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const DoctorDashboardScreen()));
     Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (context) => const AnimatedSplashScreen()),
  );
}
  
  

  @override
  Widget build(BuildContext context) {
    // --- THE FIX: Wrap the UI in a Stack with the background ---
    return Scaffold(
      body: Stack(
        children: [
          const LivingSceneryBackground(),
          Scaffold(
            backgroundColor: Colors.transparent,
            extendBodyBehindAppBar: true,
            appBar: AppBar(
              title: const Text("Doctor Portal"),
              backgroundColor: Colors.transparent,
              elevation: 0,
            ),
            body: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: GlassmorphicContainer(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text("Welcome, Doctor", textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: Colors.white)),
                      const SizedBox(height: 32),
                      TextField(
                        controller: _doctorIdController,
                        decoration: const InputDecoration(labelText: "Doctor ID"),
                        style: const TextStyle(color: Colors.white),
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        controller: _passwordController,
                        obscureText: true,
                        decoration: const InputDecoration(labelText: "Password"),
                        style: const TextStyle(color: Colors.white),
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        controller: _otpController,
                        decoration: const InputDecoration(labelText: "Enter OTP"),
                        style: const TextStyle(color: Colors.white),
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: _loginDoctor,
                        child: const Text("Login"),
                      ),
                      Align(
                        alignment: Alignment.center,
                        child: TextButton(
                          onPressed: () {},
                          child: Text("Resend OTP", style: TextStyle(color: Colors.white.withOpacity(0.8))),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}