import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:vitalink/screens/patient_dashboard_screen.dart';
import 'package:vitalink/screens/patient_signup_screen.dart';
import 'package:vitalink/widgets/living_scenery_background.dart'; // Import our new widgets
import 'package:vitalink/screens/animated_splash_screen.dart';

class PatientLoginScreen extends StatefulWidget {
  const PatientLoginScreen({super.key});
  @override
  State<PatientLoginScreen> createState() => _PatientLoginScreenState();
}

class _PatientLoginScreenState extends State<PatientLoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _loginUser() async {
    setState(() { _isLoading = true; });
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(email: _emailController.text.trim(), password: _passwordController.text.trim());
      if (mounted) { Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const PatientDashboardScreen())); }
    } on FirebaseAuthException catch (e) {
      if (mounted) { ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message ?? "Login failed."))); }
    } finally {
      if (mounted) { setState(() { _isLoading = false; }); }
    }
    if (mounted) {
  // Navigate to the splash screen INSTEAD of the dashboard
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (context) => const AnimatedSplashScreen()),
  );
  }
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
              title: const Text("Patient Login"),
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
                      Text( "Welcome Back!", textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: Colors.white)),
                      const SizedBox(height: 32),
                      TextField(
                        controller: _emailController,
                        decoration: const InputDecoration(labelText: "Email Address"),
                        style: const TextStyle(color: Colors.white),
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        controller: _passwordController,
                        obscureText: true,
                        decoration: const InputDecoration(labelText: "Password"),
                        style: const TextStyle(color: Colors.white),
                      ),
                      const SizedBox(height: 24),
                      _isLoading
                          ? const Center(child: CircularProgressIndicator())
                          : ElevatedButton(onPressed: _loginUser, child: const Text("Login")),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(onPressed: () {}, child: Text("Forgot Password?", style: TextStyle(color: Colors.white.withOpacity(0.8)))),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Don't have an account?", style: TextStyle(color: Colors.white.withOpacity(0.8))),
                          TextButton(
                            onPressed: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const PatientSignUpScreen())); },
                            child: const Text("Sign Up"),
                          ),
                        ],
                      )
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