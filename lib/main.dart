import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const AutoCareApp());
}

class AutoCareApp extends StatelessWidget {
  const AutoCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Auto Care',
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}