import 'package:flutter/material.dart';
import 'package:flutter_application_1/config/theme/App_theme.dart';
import 'package:flutter_application_1/presentations/screens/home_screens.dart'; // ← cambia el import

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme(selectedColor: 1).theme(),
      title: 'CounterApp',
      home: const HomeScreen(), // ← cambia aquí
    );
  }
}
