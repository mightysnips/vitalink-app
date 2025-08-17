import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Import the provider package
import 'package:vitalink/providers/theme_manager.dart'; // Import our new Theme Manager
import 'package:vitalink/screens/welcome_screen.dart';

// Import Firebase and other necessary packages
import 'package:firebase_core/firebase_core.dart';
import 'package:vitalink/firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  // We will now run the app with the ThemeManager provided at the top level
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeManager(),
      child: const VitaLinkApp(),
    ),
  );
}

class VitaLinkApp extends StatelessWidget {
  const VitaLinkApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Use the Consumer widget to listen for changes in the ThemeManager
    return Consumer<ThemeManager>(
      builder: (context, themeManager, child) {
        return MaterialApp(
          title: 'VitaLink',
          // THE THEME IS NOW DYNAMIC! It comes from the ThemeManager.
          theme: themeManager.currentTheme, 
          debugShowCheckedModeBanner: false,
          home: const WelcomeScreen(),
        );
      },
    );
  }
}