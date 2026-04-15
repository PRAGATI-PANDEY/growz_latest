import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'screens/splash_screen.dart';

void main() {
  // ProviderScope zaroori hai Riverpod ke liye
  runApp(
    const ProviderScope(
      child: GrowzApp(), // Yahan 'GrowzApp' hona chahiye
    ),
  );
}

class GrowzApp extends StatelessWidget {
  const GrowzApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Growz',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF2575FC), // Aapke theme ke colors
        scaffoldBackgroundColor: Colors.white,
      ),
      // Splash screen se start hoga
      home: const SplashScreen(),
    );
  }
}