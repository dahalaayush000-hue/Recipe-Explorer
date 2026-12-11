import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../utilities/constants.dart';
import '../services/meal_api.dart';
import '../services/meal_exception.dart';
import '../widgets/error_view.dart';

// DETAIL PAGE
class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key, required this.meal});

  final Meal meal;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  // DATA FOR THE SCREEN
  Meal? fullMeal; // the complete recipe, null until the API answers
  bool isLoading = true; // true at start because loading begins right away
  String? errorMessage; // null means no error

  @override
  void initState() {
    super.initState(); // always first
    loadDetail(); //start loading the full recipe when the screen opens
  }

  //----------- LOAD THE FULL RECIPE BY ID
  Future<void> loadDetail() async {
    setState(() {
      isLoading = true; // show the spinner
      errorMessage = null; // remove old error so Try again starts clean
    });

    try {
      final result = await MealApi().fetchMealDetail(
        widget.meal.id,
      ); // lookup.php?i=id

      setState(() {
        fullMeal = result;
        isLoading = false;
      });
    } on MealException catch (e) {
      setState(() {
        errorMessage = e.message;
        isLoading = false;
      });
    }
  }

  Widget build(BuildContext context) {
    //if there is an error, show the full error screen
    if (errorMessage != null) {
      return ErrorView(message: errorMessage!, onRetry: loadDetail);
    }

    //while loading, show the meal name and a spinner
    if (isLoading) {
      return Scaffold(
        appBar: AppBar(
          backgroundColor: kBackgroundColor,
          foregroundColor: kTextColor,
          title: Text(
            widget.meal.title,
          ), // we already know the name from the list
          elevation: 0,
        ),
        body: Container(
          color: kBackgroundColor,
          child: const Center(child: CircularProgressIndicator()),
        ),
      );
    }

    final meal = fullMeal!; // ! = loading is done, so fullMeal is not null here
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
                    style: const TextStyle(
                      fontSize: 16,
                      color: kSecondaryTextColor,
                    ),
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
