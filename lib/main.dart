
import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'utilities/constants.dart';
void main() {
  runApp(const MyApp());
}

// ROOT APPLICATION
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Savour',

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: kSeedColor,
        ),
      ),

      home: const MyHomePage(title: 'Savour'),
    );
  }
}

