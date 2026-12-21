import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'screens/splash/splash_screen.dart';

void main() {
  runApp(const DelivrApp());
}

class DelivrApp extends StatelessWidget {
  const DelivrApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DELIVR',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
    );
  }
}