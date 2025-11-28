import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const ClickCleanApp());
}

class ClickCleanApp extends StatelessWidget {
  const ClickCleanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Click & Clean',
      theme: ThemeData(useMaterial3: true),
      home: const SplashScreen(),
    );
  }
}
