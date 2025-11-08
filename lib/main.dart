import 'package:flutter/material.dart';
import 'pages/splash_page.dart';

void main() {
  runApp(const TemanTukangApp());
}

class TemanTukangApp extends StatelessWidget {
  const TemanTukangApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Teman Tukang',
      theme: ThemeData(
        primaryColor: const Color(0xFFFF9800),
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Poppins',
      ),
      home: const SplashPage(),
    );
  }
}