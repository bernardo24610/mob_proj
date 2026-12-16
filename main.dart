import 'package:flutter/material.dart';
import 'screens/cv_form_screen.dart';

void main() {
  runApp(const CvGeneratorApp());
}

class CvGeneratorApp extends StatelessWidget {
  const CvGeneratorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CV Generator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1F3A5F)),
      ),
      home: const CvFormScreen(),
    );
  }
}
