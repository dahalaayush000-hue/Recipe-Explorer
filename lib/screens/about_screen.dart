import 'package:flutter/material.dart';

import '../utilities/constants.dart';

// ABOUT PAGE
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About'),
      ),

      body: Container(
        width: double.infinity, // full width so everything is centered
        color: kBackgroundColor,

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // PROFILE PHOTO
            const CircleAvatar(
              radius: 70,
              backgroundImage: AssetImage('assets/images/profile.jpg'), // photo from the assets folder
            ),

            const SizedBox(height: 20),

            // NAME
            const Text(
              'Aayush Dahal',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: kTextColor),
            ),

            const SizedBox(height: 5),

            // STUDENT ID
            const Text(
              'Student ID: 2024991017', 
              style: TextStyle(fontSize: 18, color: kSecondaryTextColor),
            ),

            const SizedBox(height: 30),

            // APP INFO
            const Text(
              'Savour - Recipe Explorer',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: kTextColor),
            ),
            const Text(
              'Mobile App Design final project, 2026-2',
              style: TextStyle(fontSize: 16, color: kSecondaryTextColor),
            ),
            const Text(
              'Recipe data from TheMealDB',
              style: TextStyle(fontSize: 16, color: kSecondaryTextColor),
            ),
          ],
        ),
      ),
    );
  }
}