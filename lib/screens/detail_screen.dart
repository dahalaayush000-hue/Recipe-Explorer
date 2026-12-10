import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../utilities/constants.dart';

// DETAIL PAGE
class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.meal});

  final Meal meal;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // APP BAR
      appBar: AppBar(
        backgroundColor: kBackgroundColor,
        foregroundColor: kTextColor,
        title: Text(meal.title),
        elevation: 0,
      ),

      // BODY
      body: Container(
        color: kBackgroundColor,

        child: ListView(
          // ListView so long recipes can scroll
          children: [
            // RECIPE IMAGE
            Image.network(
              meal.imageUrl,
              height: 250,
              width: double.infinity,
              fit: BoxFit.cover,
            ),

            Padding(
              padding: const EdgeInsets.all(20),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  // TITLE
                  Text(
                    meal.title,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: kTextColor,
                    ),
                  ),

                  const SizedBox(height: 5),

                  // CATEGORY AND AREA, e.g. "Dessert • Spanish"
                  Text(
                    '${meal.category} • ${meal.area}',
                    style: const TextStyle(fontSize: 16, color: kSecondaryTextColor),
                  ),

                  const SizedBox(height: 25),

                  // INGREDIENTS
                  const Text(
                    'Ingredients',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  for (final item in meal.ingredients) // New concept: a for loop inside a list of widgets
                    Padding(
                      padding: const EdgeInsets.only(bottom: 5),
                      child: Text(
                        '• $item',
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),

                  const SizedBox(height: 25),

                  // INSTRUCTIONS
                  const Text(
                    'Instructions',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    meal.instructions,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.5,
                    ), // height = line spacing
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
