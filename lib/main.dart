import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const RoscaApp());
}

class RoscaApp extends StatelessWidget {
  const RoscaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ROSCA Manager',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.green),
      home: const LoginScreen(),
    );
  }
}
