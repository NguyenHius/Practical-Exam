import 'package:flutter/material.dart';

import 'pages/home_page.dart';

void main() {
  runApp(const TascTravelApp());
}

class TascTravelApp extends StatelessWidget {
  const TascTravelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TASC Travel',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF8F8FC),
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7656D8),
          primary: const Color(0xFF7656D8),
        ),
      ),
      home: const HomePage(),
    );
  }
}
