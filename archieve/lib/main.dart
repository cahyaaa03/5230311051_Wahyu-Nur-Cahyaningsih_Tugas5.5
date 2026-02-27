import 'package:flutter/material.dart';
import 'splash.dart';

void main() {
  runApp(const ArcieveApp());
}

class ArcieveApp extends StatelessWidget {
  const ArcieveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Arcieve",
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFFF8FB),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFF8FAB),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}