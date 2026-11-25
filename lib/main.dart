import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const Sanaye3iApp());
}

class Sanaye3iApp extends StatelessWidget {
  const Sanaye3iApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sanaye3i',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: const HomeScreen(),
    );
  }
}