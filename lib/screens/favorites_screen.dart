import 'package:flutter/material.dart';

import '../utilities/constants.dart';

// Favourites page: category grid comes in the next step
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kBackgroundColor,
        foregroundColor: kTextColor,
        title: const Text(
          'Savour',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        elevation: 0,
      ),
      body: Container(
        color: kBackgroundColor,
        child: const Center(
          child: Text('No favourites yet!'),
        ),
      ),
    );
  }
}