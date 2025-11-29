import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const BruMasjidApp());
}

class BruMasjidApp extends StatelessWidget {
  const BruMasjidApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BruMasjid',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4CAF50),
        ),
        useMaterial3: true,
      ),
      // 👇 No more routeName errors – just start on HomeScreen
      home: const HomeScreen(),
    );
  }
}
