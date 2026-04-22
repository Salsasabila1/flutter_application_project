import 'package:flutter/material.dart';
import 'screens/home_page.dart';

void main() {
  runApp(const SweetlyApp());
}

class SweetlyApp extends StatelessWidget {
  const SweetlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sweetly',
      theme: ThemeData(
        fontFamily: 'Poppins',
        primaryColor: const Color(0xFF8B0000),
      ),
      home: const HomePage(),
    );
  }
}
