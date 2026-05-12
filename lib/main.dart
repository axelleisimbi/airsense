import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'package:google_fonts/google_fonts.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const AirSenseApp());
}

class AirSenseApp extends StatelessWidget {
  const AirSenseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AirSense',
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
    );
  }
}